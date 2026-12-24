---One read-only connection per active project/language. Only IDs from the
---worker's directory walk are visible. An open buffer masks its disk ID.

local db = require "db"
local json = require "core.json"
local Database = require "plugins.slp.index.database"
local Access = require "plugins.slp.analysis.access"
local Languages = require "plugins.slp.protocol.languages"

---@class slp.reader
---@field conn db.connection
---@field language string
---@field languages table<string,boolean>
---@field files table
---@field cache table
---@field weight integer
local Reader = {}
Reader.__index = Reader
Reader.max_cached_rows = 256

local flags = {
  indexed = true,
  exported = true,
  default_export = true,
  module_type = true,
  implicit = true,
  segment = true,
  is_default = true,
  forward = true,
}

---Decode serialized fields and restore the in-memory representation of a row.
---@param row table
local function unpack_row(row)
  for key, value in pairs(row) do
    if value == db.NULL then
      row[key] = nil
    elseif flags[key] then
      row[key] = value == 1
    end
  end
  return row
end

---Open a read-only view of the selected language in one database.
---@param root? string
---@param language string
---@param temporary? string Alternative database path
---@param cache? string
---@return slp.reader? connection
---@return string? error
function Reader.open(root, language, temporary, cache)
  local conn, err = Database.connect(root, false, temporary, cache)
  if not conn then return nil, err end
  return setmetatable({
    conn = conn,
    language = language,
    languages = { [language] = true },
    files = {},
    cache = {},
    weight = 0,
  }, Reader)
end

---Release the read connection and any cached statements.
function Reader:close()
  if self.conn then self.conn:close() end
  self.conn, self.files, self.cache = nil, {}, {}
end

---Cache repeated scope and import lookups. Charge misses too, so typing
---arbitrary names cannot accumulate an unbounded negative cache.
---@param key string|number
---@param value table
---@param size integer
function Reader:remember(key, value, size)
  if size > self.max_cached_rows then return end
  if self.weight + size + 1 > 2048 then
    self.cache, self.weight = {}, 0
  end
  self.cache[key] = value
  self.weight = self.weight + size + 1
end

---Control whether queries can return a file's saved records.
---@param file slp.file
---@param visible boolean
function Reader:expose(file, visible)
  self.files[file.id] = visible and file or nil
  -- File IDs usually cluster by language. These inclusive bounds are only
  -- a prefilter. Visibility still depends on the exact published file ID.
  if visible then
    self.first = math.min(self.first or file.id, file.id)
    self.last = math.max(self.last or file.id, file.id)
  end
  if self.weight > 0 then
    self.cache, self.weight = {}, 0
  end
end

local file_mt, tag_mt = {}, {}

---Create a lightweight file handle without fetching its symbol list.
---@param path string
---@param id integer
---@param count integer
function Reader:file(path, id, count)
  return setmetatable({
    reader = self,
    id = id,
    path = path,
    count = count,
    language = self.language,
    languages = self.languages,
  }, file_mt)
end

---Turn a stored row into a tag linked to its source file.
---@param reader slp.reader
---@param row table
---@param file slp.file
local function tag_for(reader, row, file)
  if not file then return end
  unpack_row(row)
  row.path, row.language = file.path, file.language
  if row.extra then row.extra = json.decode(row.extra) end
  if file.library then
    if file.external then
      row.external = true
      row.provider = file.library
    elseif row.extra then
      local extra = row.extra
      row.provider, row.static, row.requires =
        extra.provider, extra.static, extra.requires
      row.parameters, row.keywords, row.values =
        extra.parameters, extra.keywords, extra.values
      row.examples, row.keys = extra.examples, extra.keys
      row.options, row.subcommands = extra.options, extra.subcommands
      row.outline_scope = extra.outline_scope
      row.constructible = extra.constructible
      if row.values then
        row.values.examples = extra.examples
        row.values.descriptions = extra.value_docs
      end
      row.extra = (extra.annotation or extra.optional)
          and { annotation = extra.annotation, optional = extra.optional }
        or nil
    end
    row.library, row.interface, row.user =
      file.library, file.interface, file.user
    row.annotated = file.annotated
  end
  if row.has_params then
    row.reader = reader
    setmetatable(row, tag_mt)
  end
  return row
end

---Load deferred symbol details on first field access.
---@param key string
function tag_mt:__index(key)
  if key ~= "parameters" then return end
  local reader = rawget(self, "reader")
  if not reader or not reader.conn then return end
  local params = {}
  for row in
    assert(
      reader.conn:query(
        [[SELECT p.name,p.typeref,p.documentation FROM parameters p JOIN symbols s ON s.id=p.symbol
      WHERE p.symbol=? AND s.file_id=? ORDER BY p.position]],
        { self.id, self.file_id }
      )
    )
  do
    params[#params + 1] = unpack_row(row)
  end
  self.parameters = params
  return params
end

local lists = {
  tags = "SELECT * FROM symbols WHERE file_id=? ORDER BY id",
  references = "SELECT * FROM refs WHERE file_id=? ORDER BY rowid",
  imports = "SELECT * FROM imports WHERE file_id=? ORDER BY rowid",
  locals = "SELECT * FROM locals WHERE file_id=? ORDER BY rowid",
  modules = "SELECT * FROM symbols WHERE file_id=? AND kind='module' AND type_name IS NOT NULL",
  namespaces = "SELECT * FROM symbols WHERE file_id=? AND kind='namespace' ORDER BY line,col",
}

---Load a file's requested records only when a consumer reads that field.
---@param key string
function file_mt:__index(key)
  local r = self.reader
  if not r.conn then return end
  if key == "stamp" then
    return r.conn:query_single(
      "SELECT stamp FROM files WHERE id=?",
      { self.id }
    )
  end
  if lists[key] then
    local id = key .. self.id
    if r.cache[id] then return r.cache[id] end
    local result = {}
    for row in assert(r.conn:query(lists[key], { self.id })) do
      if key == "imports" then
        unpack_row(row)
        row.default, row.is_default = row.is_default, nil
      else
        tag_for(r, row, self)
      end
      result[#result + 1] = row
    end
    r:remember(id, result, #result)
    return result
  end
  if
    key == "export_scope"
    or key == "default_export"
    or key == "export_aliases"
  then
    local id = "exports" .. self.id
    local info = r.cache[id]
    if not info then
      local scope, err = r.conn:query_single(
        [[
        SELECT CASE WHEN module_type=1 THEN name ELSE scope END FROM symbols
        WHERE file_id=? AND (module_type=1 OR (exported=1 AND scope IS NOT NULL))
        ORDER BY id DESC LIMIT 1]],
        { self.id }
      )
      if err then error(err) end
      info = { export_scope = scope }
      local n = 0
      for row in
        assert(
          r.conn:query(
            [[SELECT name,default_export,export_as FROM symbols
        WHERE file_id=? AND (default_export=1 OR export_as IS NOT NULL) ORDER BY id]],
            { self.id }
          )
        )
      do
        unpack_row(row)
        if row.default_export then info.default_export = row.name end
        if row.export_as then
          info.export_aliases = info.export_aliases or {}
          for alias in row.export_as:gmatch("[^,]+") do
            info.export_aliases[alias] = row.name
            n = n + 1
          end
        end
      end
      r:remember(id, info, n)
    end
    return info[key]
  end
end

local conditions = {
  folded = "name=? COLLATE NOCASE",
  names = "name=? COLLATE NOCASE AND name=?1",
  members = "owner=? COLLATE NOCASE AND owner=?1",
  types = "type_name=?",
  bases = "name=? COLLATE NOCASE AND name=?1 AND inherits IS NOT NULL",
  derived = "id IN (SELECT symbol FROM inheritance WHERE base=?)",
  namespaces = "qualified=?",
  roots = "qualified IS NOT NULL AND instr(qualified,'.')=0",
}

---Fetch matching rows for a supported lookup field.
---@param reader slp.reader
---@param field string
---@param key string
---@param columns string
local function lookup(reader, field, key, columns)
  local sql = "SELECT "
    .. columns
    .. " FROM symbols WHERE "
    .. conditions[field]
    .. " AND indexed IS NOT 1 AND file_id BETWEEN ? AND ?"
  if field == "folded" then sql = sql .. " LIMIT 128" end
  local args = field == "roots" and {} or { key }
  args[#args + 1] = reader.first or 0
  args[#args + 1] = reader.last or 0
  return assert(reader.conn:query(sql, args))
end

---Test existence without materializing all symbols of a large class.
---@param field string
---@param key string
function Reader:has(field, key)
  local cached = self.cache[field .. ":" .. key]
  if cached then return next(cached) ~= nil end
  local rows = lookup(self, field, key, "file_id")
  for row in rows do
    if self.files[row.file_id] then
      rows:close()
      return true
    end
  end
  return false
end

---Build a set of matching tags for the index's lookup tables.
---@param field string
---@param key string
function Reader:bucket(field, key)
  local id = field .. ":" .. key
  if self.cache[id] then return self.cache[id] end
  local result, count = {}, 0
  local namespace = field == "namespaces"
  local columns = namespace and "id, file_id" or "*"
  local rows = lookup(self, field, key, columns)
  for row in rows do
    local file = self.files[row.file_id]
    if file then
      -- Namespace membership needs one visible declaration. Skip masked
      -- files using only the covering index. Navigation uses the separate
      -- name index and still sees all declarations.
      if namespace then
        local detail = self.conn:query_single(
          "SELECT * FROM symbols WHERE id=?",
          { row.id },
          true
        )
        if detail then
          result[tag_for(self, detail, file)], count = true, 1
        end
        rows:close()
        break
      end
      result[tag_for(self, row, file)], count = true, count + 1
    end
  end
  self:remember(id, result, count)
  return result
end

---Collect names declared by type annotations.
---@param text string
---@param offer function
function Reader:annotation_names(text, offer)
  local sql = [[SELECT * FROM symbols WHERE type_name >= ? AND type_name < ?
    ORDER BY type_name LIMIT 128]]
  for row in assert(self.conn:query(sql, { text, text .. "\255" })) do
    local tag = tag_for(self, row, self.files[row.file_id])
    if tag then offer(tag.type_name, tag) end
  end
end

---Visit command names matching the requested prefix.
---@param prefix string
---@param visit function
function Reader:command_names(prefix, visit)
  local sql = [[SELECT name,file_id,line FROM command_examples
    WHERE name >= ? AND name < ? AND file_id BETWEEN ? AND ? LIMIT 96]]
  for row in
    assert(
      self.conn:query(
        sql,
        { prefix, prefix .. "\255", self.first or 0, self.last or 0 }
      )
    )
  do
    local file = self.files[row.file_id]
    if file then visit(row.name, file.path, row.line) end
  end
end

---Retrieve recorded invocations that can inform command completion.
---@param name string
---@param visit function
function Reader:command_examples(name, visit)
  local sql = [[SELECT * FROM command_examples
    WHERE name=? AND file_id BETWEEN ? AND ? LIMIT 128]]
  for row in
    assert(self.conn:query(sql, { name, self.first or 0, self.last or 0 }))
  do
    local file = self.files[row.file_id]
    if file then visit(row.parent, row.spelling, file.path, row.line) end
  end
end

---Hover can run before the live buffer is ready. Resolve one import
---without fetching every call site in the saved file.
---@param file slp.file
---@param line integer
---@param name string
function Reader:reference_at(file, line, name)
  local row, err = self.conn:query_single(
    [[SELECT * FROM refs WHERE file_id=? AND line=? AND name=?
      AND (kind IS NULL OR kind <> 'call') LIMIT 1]],
    { file.id, line, name },
    true
  )
  if err then error(err) end
  if row then return tag_for(self, row, file) end
end

---Append visible references to the result for this spelling.
---@param name string
---@param result table
function Reader:references(name, result)
  for row in
    assert(self.conn:query("SELECT * FROM refs WHERE name=?", { name }))
  do
    local tag = tag_for(self, row, self.files[row.file_id])
    if tag then result[#result + 1] = tag end
  end
end

---Page by file ID so an interactive search can yield without holding a
---read transaction. Only the worker's visible files supply source paths.
---@param name string
---@param visit function
---@param checkpoint? function
---@param calls_only? boolean
function Reader:occurrences(name, visit, checkpoint, calls_only)
  local last = 0
  local sql = [[SELECT o.file_id, o.positions, f.stamp FROM occurrences o
    JOIN files f ON f.id=o.file_id WHERE o.name=? AND o.file_id>?
    AND f.language=? ORDER BY o.file_id LIMIT 32]]
  if calls_only then
    -- Skip unrelated reads, writes and declarations before loading a
    -- file's references. A named import may be called only via its alias.
    sql = [[SELECT o.file_id, f.stamp FROM occurrences o
      JOIN files f ON f.id=o.file_id WHERE o.name=? AND o.file_id>?
      AND f.language=? AND (
        EXISTS (SELECT 1 FROM refs r INDEXED BY file_refs
          WHERE r.file_id=o.file_id AND r.name=o.name AND r.kind='call')
        OR EXISTS (SELECT 1 FROM imports i WHERE i.file_id=o.file_id
          AND i.name=o.name AND i.alias IS NOT NULL)
      ) ORDER BY o.file_id LIMIT 32]]
  end
  while self.conn do
    local page = {}
    for row in assert(self.conn:query(sql, { name, last, self.language })) do
      last = row.file_id
      page[#page + 1] = row
    end
    for _, row in ipairs(page) do
      local file = self.files[row.file_id]
      if file then visit(file, row.positions, row.stamp) end
    end
    if #page < 32 then return end
    if checkpoint then checkpoint() end
  end
end

---Escape literal wildcard characters for a SQL prefix search.
---@param text string
local function prefix_pattern(text) return text:gsub("[!%%_]", "!%0") .. "%" end

---Allow room for duplicate spellings beyond the 100 displayed items.
---@param automatic? boolean
local function prefix_limit(automatic) return automatic and 144 or 512 end

---Filter in SQLite before bringing a module or class into Lua. Completion
---only needs a sample. An exact navigation request keeps every overload.
---@param file slp.file
---@param scope? string
---@param partial string
---@param only? string
---@param offer function
---@param kinds? table
---@param automatic? boolean
function Reader:members(file, scope, partial, only, offer, kinds, automatic)
  local sql, args
  if file then
    sql, args = "file_id=?", { file.id }
  elseif not scope then
    sql = "scope IS NULL"
    args = {}
  else
    sql, args = conditions.members, { scope }
  end
  if only or partial then
    local match = only and "name=?" or "name LIKE ? ESCAPE '!'"
    if file then match = "(" .. match .. " OR export_as IS NOT NULL)" end
    sql = sql .. " AND " .. match
    args[#args + 1] = only or prefix_pattern(partial)
  end
  local source = "symbols s"
  if not file and not scope then
    if not kinds or #kinds == 0 then return end
    -- Start at the requested kinds, not a list of every file in the
    -- language. This also avoids decoding rejected roots in the editor.
    if partial and partial ~= "" then
      source = source .. " INDEXED BY completion_names"
    end
    source = source .. " CROSS JOIN files f ON f.id=s.file_id"
    sql = sql
      .. " AND kind IN (?"
      .. (",?"):rep(#kinds - 1)
      .. ") AND f.language=?"
    for _, kind in ipairs(kinds) do
      args[#args + 1] = kind
    end
    args[#args + 1] = self.language
    sql = sql .. " AND s.file_id BETWEEN ? AND ?"
    args[#args + 1] = self.first or 0
    args[#args + 1] = self.last or 0
    if partial then sql = sql .. " LIMIT " .. prefix_limit(automatic) end
  end
  local rows = assert(
    self.conn:query(
      "SELECT s.* FROM " .. source .. " WHERE indexed IS NOT 1 AND " .. sql,
      args
    )
  )
  local n = 0
  for row in rows do
    local tag = tag_for(self, row, self.files[row.file_id])
    if tag and offer(tag) and partial then
      n = n + 1
      if n == 512 then
        rows:close()
        break
      end
    end
  end
end

---Restrict every step after the first to the files containing the parent.
---Structural group names can be hidden from ordinary symbol searches.
---@param files table
---@param parents table
---@param kind string
---@param text string
---@param exact? boolean
---@param accept function
---@param automatic? boolean
function Reader:contributions(
  files,
  parents,
  kind,
  text,
  exact,
  accept,
  automatic
)
  local args = { kind }
  local where = "s.kind=? AND s.extra IS NOT NULL"
  if exact then
    where = where .. " AND s.name=? COLLATE NOCASE AND s.name=?"
    args[2], args[3] = text, text
  else
    where = where .. " AND s.name LIKE ? ESCAPE '!'"
    args[2] = prefix_pattern(text)
  end
  local sql = "SELECT s.* FROM symbols s"
  if parents then
    sql = sql .. " INDEXED BY file_symbols"
    local count = 0
    for path in pairs(parents) do
      local file = files[path]
      if file and file.reader == self then
        args[#args + 1] = file.id
        count = count + 1
      end
    end
    if count == 0 then return end
    where = where .. " AND s.file_id IN (?" .. (",?"):rep(count - 1) .. ")"
  else
    -- Empty prefixes use the kind and file range directly. Otherwise
    -- narrow by spelling before testing the occurrence data.
    local source = text == "" and "completion_files" or "completion_names"
    sql = sql
      .. " INDEXED BY "
      .. source
      .. " CROSS JOIN files f ON f.id=s.file_id"
    where = where .. " AND s.file_id BETWEEN ? AND ?"
    args[#args + 1] = self.first or 0
    args[#args + 1] = self.last or 0
    where = where .. " AND f.language=?"
    args[#args + 1] = self.language
  end
  -- Each occurrence list can contain many nodes. Sample fewer parent
  -- files and descendants while typing. Explicit requests use a wider page.
  local limit = automatic and (exact and 32 or prefix_limit(automatic))
    or (exact and 128 or 2048)
  for row in
    assert(
      self.conn:query(sql .. " WHERE " .. where .. " LIMIT " .. limit, args)
    )
  do
    local tag = tag_for(self, row, self.files[row.file_id])
    if tag and tag.extra and tag.extra.occurrences then accept(tag) end
  end
end

---Sample each namespace once, independently of the type result limit.
---A single namespace may be declared in hundreds of project files.
---@param namespace? string
---@param partial string
---@param offer function
function Reader:namespace_children(namespace, partial, offer)
  -- Read distinct paths from the covering namespace index before loading
  -- a representative. A masked file must not hide another declaration.
  local prefix = namespace and namespace .. "." or ""
  local sql = [[SELECT DISTINCT qualified FROM symbols
    WHERE indexed IS NOT 1 AND qualified IS NOT NULL AND instr(qualified,'.')=0]]
  local args = {}
  if namespace then
    sql = [[SELECT DISTINCT qualified FROM symbols
      WHERE indexed IS NOT 1 AND qualified IS NOT NULL AND qualified>=? AND qualified<?
      AND instr(substr(qualified, length(?)+1), '.')=0]]
    -- The byte after the path separator sorts after every child name.
    args = { prefix, namespace .. "/", prefix }
  end
  if partial ~= "" then
    sql = sql .. " AND qualified LIKE ? ESCAPE '!'"
    args[#args + 1] = prefix_pattern(prefix .. partial)
  end
  local rows = assert(self.conn:query(sql, args))
  local count = 0
  for row in rows do
    local tag = next(self:bucket("namespaces", row.qualified))
    if tag then
      offer("name", tag.name, tag)
      count = count + 1
      if count == 512 then
        rows:close()
        break
      end
    end
  end
end

---The NOCASE indexes support SQLite's default LIKE prefix optimization.
---Return candidates in one pass instead of one query per possible name.
---@param partial string
---@param preferred? table
---@param offer function
---@param kind? string
---@param kinds? table
---@param namespace? string
---@param automatic? boolean
---@param exclude_variables? boolean
function Reader:complete(
  partial,
  preferred,
  offer,
  kind,
  kinds,
  namespace,
  automatic,
  exclude_variables
)
  local pattern = prefix_pattern(partial)
  local params = { pattern }
  if kind and not kinds then params[2] = kind end
  for _, k in ipairs(kinds or {}) do
    params[#params + 1] = k
  end
  for _, column in ipairs((kind or kinds) and { "name" } or { "name", "owner" }) do
    local where = "s."
      .. column
      .. " IS NOT NULL AND s."
      .. column
      .. " LIKE ? ESCAPE '!' AND s.indexed IS NOT 1"
    -- Apply the kind before LIMIT so other kinds cannot fill a whole page.
    if kinds then
      where = where .. " AND s.kind IN (?" .. (",?"):rep(#kinds - 1) .. ")"
    elseif kind then
      where = where .. " AND s.kind=?"
    elseif exclude_variables and column == "name" then
      -- A page of assignments must not hide a callable with the same name.
      where = where .. " AND s.kind <> 'variable'"
    end
    local order = " ORDER BY s." .. column .. " COLLATE NOCASE"
    if partial == "" and (kind or kinds) then order = "" end
    local source = "symbols s"
    if column == "name" and partial ~= "" then
      source = source .. " INDEXED BY completion_names"
    elseif column == "owner" and partial ~= "" then
      source = source .. " INDEXED BY completion_owners"
    end
    local sql = "SELECT s.* FROM "
      .. source
      .. " CROSS JOIN files f ON f.id=s.file_id WHERE "
      .. where
      .. " AND f.language=? AND s.file_id BETWEEN ? AND ?"
      .. order
      .. " LIMIT "
      .. prefix_limit(automatic)
    ---Forward a matching stored row to the current lookup.
    ---@param row table
    local function emit(row)
      local key = row[column]
      local tag = tag_for(self, row, self.files[row.file_id])
      if tag then offer(column, key, tag) end
    end
    local args = { table.unpack(params) }
    args[#args + 1] = self.language
    args[#args + 1] = self.first or 0
    args[#args + 1] = self.last or 0
    local count = 0
    for row in assert(self.conn:query(sql, args)) do
      count = count + 1
      emit(row)
    end
    -- A large dependency tree can fill the first page before any names
    -- from the caller's namespace. Query the owner index for these too.
    if namespace and column == "name" and count == prefix_limit(automatic) then
      args = { table.unpack(params) }
      args[#args + 1] = namespace:match("[^.]+$")
      args[#args + 1] = namespace
      local local_sql = "SELECT s.* FROM symbols s INDEXED BY members WHERE s.owner IS NOT NULL AND "
        .. where
        .. " AND s.owner=? COLLATE NOCASE AND s.scope=? LIMIT 512"
      for row in assert(self.conn:query(local_sql, args)) do
        emit(row)
      end
    end
    -- A page that didn't hit the limit already contains every preferred
    -- file. Don't walk thousands of imported declarations again per key.
    local targets_count = count == prefix_limit(automatic) and #preferred or 0
    for first = 1, targets_count, 256 do
      local args = { table.unpack(params) }
      local count = math.min(#preferred - first + 1, 256)
      for i = first, first + count - 1 do
        args[#args + 1] = preferred[i]
      end
      local targets = "s.file_id IN (?" .. (",?"):rep(count - 1) .. ")"
      local local_sql = "SELECT s.* FROM symbols s INDEXED BY file_symbols WHERE "
        .. where
        .. " AND "
        .. targets
        .. " LIMIT 512"
      for row in assert(self.conn:query(local_sql, args)) do
        emit(row)
      end
    end
  end
end

---Never yield with a live SQLite cursor. A prompt can be cancelled or the
---whole project replaced while the search coroutine is asleep.
---@param query string
---@param offer function
---@param checkpoint? function
function Reader:search(query, offer, checkpoint)
  local file_id, last, emitted = 0, 0, 0
  -- Only languages with different static and instance spellings need
  -- declaration text to classify a member during a workspace search.
  local display = Languages.rules_for(self.language).display
  local classify = display and (display.static or display.instance)
  while self.conn do
    local n = 0
    -- Continue inside the previous file, then start at the first symbol of
    -- each subsequent file. Both ranges use rowid after the indexed key.
    for row in
      assert(
        self.conn:query(
          [[
      SELECT s.id,s.file_id,s.name,s.scope,s.line,s.col,s.kind,s.signature,
        s.scope_kind,s.operator,
        CASE WHEN ?4 AND s.scope IS NOT NULL THEN s.declaration END AS declaration
      FROM files f CROSS JOIN symbols s ON s.file_id=f.id
      WHERE f.language=?1 AND f.id>=?2 AND s.id>CASE WHEN f.id=?2 THEN ?3 ELSE 0 END
      AND s.indexed IS NOT 1 ORDER BY f.id,s.id LIMIT 512]],
          { self.language, file_id, last, classify and 1 or 0 }
        )
      )
    do
      file_id, last, n = row.file_id, row.id, n + 1
      local file = self.files[row.file_id]
      if file then
        local tag
        local value = query == "" and 0 or system.fuzzy_match(row.name, query)
        if not value and row.scope ~= db.NULL then
          tag = tag_for(self, row, file)
          value = system.fuzzy_match(Access.qualified(tag), query)
        end
        if value then
          offer(tag or tag_for(self, row, file), value)
          emitted = emitted + 1
        end
      end
    end
    if n < 512 or query == "" and emitted >= 200 then break end
    if checkpoint and not checkpoint() then return false end
  end
  return true
end

return Reader
