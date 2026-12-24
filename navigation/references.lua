---The inverted index supplies candidates. Bind each token at its own source
---position, since neither the spelling nor the receiver text is an identity.

local core = require "core"
local Context = require "plugins.slp.analysis.context"
local Counterpart = require "plugins.slp.navigation.counterpart"
local Embedding = require "plugins.slp.scanners.embedding"
local Imports = require "plugins.slp.analysis.imports"
local Languages = require "plugins.slp.protocol.languages"
local Locals = require "plugins.slp.analysis.locals"
local Project = require "plugins.slp.index.project"
local Scanner = require "plugins.slp.scanners.scanner"

local References = {}

---Find the open document for an absolute source path.
---@param path string|core.doc
function References.document(path)
  for _, doc in ipairs(core.docs) do
    if doc == path or doc.abs_filename == path then return doc end
  end
end

---Verify that an indexed source still has the expected version.
---@param path string|core.doc
---@param stamp? string
function References.current(path, stamp)
  local info = system.get_file_info(path)
  return info
    and info.type == "file"
    and not info.symlink
    and Project.stamp(info) == stamp
end

---Read and decode a disk snapshot only while its change stamp matches.
---@param path string|core.doc
---@param stamp? string
local function disk_lines(path, stamp)
  if not References.current(path, stamp) then return end
  local f = io.open(path, "rb")
  if not f then return end
  local text = f:read("*a")
  f:close()
  if text then text = Project.decode(text, true) end
  if not text then return end
  return Scanner.lines(text:gsub("^\239\187\191", ""):gsub("\r\n", "\n"))
end

---Build a consistent lookup context for a live or saved source file.
---@param workspace slp.workspace
---@param index slp.index
---@param file slp.file
---@param stamp? string
---@param checkpoint? function
function References.source(workspace, index, file, stamp, checkpoint)
  local path, language = file.path, file.language
  local raw = References.document(path)
  local lines, host, id, rows
  if raw then
    id = raw:get_change_id()
    if not file.buffer or file.change_id ~= id then return end
    local state = workspace.open[raw]
    lines, host = raw.lines, Languages.detect(raw)
    rows = state and state.rows[language]
  elseif stamp then
    lines, host = disk_lines(path, stamp), Languages.host(language, path)
  end
  if not lines then return end
  -- Saved coordinates already came from the worker's language projection.
  -- Reconstruct a guest view only where context crosses language boundaries.
  local map
  if raw then
    map = workspace:regions(raw, host)
  elseif host and host ~= language then
    map = Embedding.new(host, lines, path)
  end
  local projected = lines
  if map then projected = map:project(language, checkpoint) end
  if not projected then return end
  -- Give disk queries the same lexical context as live queries. Keep the
  -- lazy reader's rows pinned only for this file, never in the live index.
  local snapshot = setmetatable({
    path = path,
    language = language,
    buffer = true,
    change_id = false,
  }, {
    ---Cache fields from the indexed file on first access.
    ---@param self table
    ---@param field string
    __index = function(self, field)
      local value = file[field]
      self[field] = value
      return value
    end,
  })
  return {
    index = index,
    file = file,
    rules = Languages.rules_for(language),
    doc = {
      abs_filename = path,
      lines = projected,
      slp_rows = rows,
      slp_file = snapshot,
      slp_source = raw,
      slp_language = language,
    },
    original = lines,
    result = {
      path = path,
      host = host,
      doc = raw,
      id = id,
      stamp = stamp,
      lines = {},
    },
  }
end

---Compare the declaration identities used by reference search and rename.
---@param a slp.tag
---@param b slp.tag
function References.same(a, b)
  if not a or not b or a.name ~= b.name or a.scope ~= b.scope then
    return false
  end
  if a.kind == "namespace" and b.kind == "namespace" then return true end
  if a.path == b.path then
    if a.line == b.line and a.col == b.col then return true end
    local group = a.extra and a.extra.reference_group
    if
      group
      and b.extra
      and group == b.extra.reference_group
      and a.kind == b.kind
    then
      return true
    end
    if
      a.kind == "variable"
      and b.kind == "variable"
      and not a.last
      and not b.last
    then
      return true
    end
  end
  if a.path ~= b.path and (a.access == "local" or b.access == "local") then
    return false
  end
  if a.kind == "prototype" or b.kind == "prototype" then
    return Counterpart.compatible(a, b)
  end
  local family = Languages.type_family(a)
  return family
    and family == Languages.type_family(b)
    and (not a.last or not b.last)
end

---Find the lexical binding for a name at the given source position.
---@param locals slp.tag[]
---@param line integer
---@param col integer
---@param name? string
function References.binding(locals, line, col, name)
  local current
  for _, tag in ipairs(locals) do
    if
      (not name or tag.name == name)
      and Locals.in_scope(tag, line, col)
      and (not current or not tag.write)
    then
      current = tag
    end
  end
  return current
end

---Parameters and local declarations are available even during a cold walk.
---@param file slp.file
---@param doc core.doc
---@param name string
---@param line integer
---@param col integer
function References.lexical(file, doc, name, line, col)
  local left = doc.lines[line]:sub(1, col - 1)
  if Languages.is_sigil(file.language, left:sub(-1)) then
    left = left:sub(1, -2)
  elseif Languages.rules_for(file.language).sigil_variables then
    return false
  end
  if Languages.accessor(file.language, left) then return false end
  for _, tag in ipairs(file.locals) do
    if tag.name == name and Locals.in_scope(tag, line, col) then return true end
  end
  return false
end

---Reject declarations that cannot be referenced through the current receiver
---or import.
---@param index slp.index
---@param tag slp.tag
---@param query slp.query
---@param receiver? string
---@param binding? slp.binding|false
local function eligible(index, tag, query, receiver, binding)
  if
    tag.library
    or tag.interface
    or tag.access == "local" and tag.path ~= query.path
  then
    return false
  end
  if receiver then return true end
  if tag.kind == "namespace" then
    return index.visible_namespace(tag, false, query, binding)
  end
  if binding then
    return binding.paths[tag.path]
      or binding.qualified
        == (tag.scope and tag.scope .. "." .. tag.name or tag.name)
  end
  if query.target then return query.target[tag.path] end
  if tag.path ~= query.path and not query.preferred[tag.path] then
    local required = Languages.rules_for(query.language).reference_imports
    if required == true or required and required[tag.kind] then return false end
  end
  if tag.scope then
    return tag.scope == query.namespace
      or tag.scope == query.scope
      or query.opened[tag.scope]
      or query.preferred[tag.path] and tag.exported
  end
  return true
end

---Collect declarations of a spelling from the selected source.
---@param src table
---@param name? string
local function declarations(src, name)
  local tags, locals = {}, {}
  for _, tag in ipairs(src.doc.slp_file.tags) do
    if (not name or tag.name == name) and tag.col then
      local row = tags[tag.line] or {}
      row[tag.col] = tag
      tags[tag.line] = row
    end
  end
  for _, tag in ipairs(src.doc.slp_file.locals) do
    if not name or tag.name == name then
      local group = locals[tag.name] or {}
      group[#group + 1] = tag
      locals[tag.name] = group
    end
  end
  src.declarations, src.locals = tags, locals
end

---Some grammars have a separator reserved for namespaces. Such a segment
---can be resolved by its full path even when a class shares the name.
---@param src table
---@param spelling string
---@param rooted boolean
---@param line integer
---@param col integer
---@param target? slp.tag
local function namespace(src, spelling, rooted, line, col, target)
  local file, index = src.doc.slp_file, src.index
  local imports, current, opened
  if not rooted then
    current = Imports.namespace(file, line, col)
    if #file.imports > 0 then
      local bindings, _, _, scopes = Imports.collect(index, file, line, {}, col)
      local alias = bindings[spelling]
      if alias and alias.name and alias.name ~= spelling then
        return {
          kind = "alias",
          path = file.path,
          name = spelling,
          line = alias.line,
        },
          true
      end
      imports, opened = bindings, scopes
    end
  end
  local _, full =
    index:resolve_type(spelling, imports, current, opened, src.rules.qualify)
  if not full then return end
  if target then
    if
      target.kind == "namespace"
      and full
        == (target.scope and target.scope .. "." .. target.name or target.name)
    then
      return target
    end
    return
  end
  local tag = next(index.namespaces[full] or {})
  return tag
end

---Resolve an occurrence to its declaration, respecting the alias policy.
---@param src table
---@param name string
---@param line integer
---@param col integer
---@param target? slp.tag
---@param follow_alias? boolean
function References.resolve(src, name, line, col, target, follow_alias)
  local doc, file, index = src.doc, src.doc.slp_file, src.index
  if src.rules.reference_namespace then
    local spelling, rooted =
      src.rules.reference_namespace(doc.lines[line], col, name)
    if spelling then
      return namespace(src, spelling, rooted, line, col, target)
    end
  end
  if not src.declarations then
    if follow_alias then
      declarations(src)
    else
      declarations(src, name)
    end
  end
  local left = doc.lines[line]:sub(math.max(1, col - 512), col - 1)
  local sigil = Languages.is_sigil(file.language, left:sub(-1))
  if sigil then left = left:sub(1, -2) end
  local member = Languages.accessor(file.language, left)
  local row = src.declarations[line]
  local declaration = row and row[col]
  if declaration and declaration.name ~= name then return end
  if declaration then return declaration, declaration.access == "local" end
  if not member and (sigil or not src.rules.sigil_variables) then
    local tag = src.locals[name]
      and References.binding(src.locals[name], line, col)
    if tag and tag.line == line and tag.col == col and not tag.write then
      return tag, true
    end
    local filter = src.rules.reference_filter
    if filter and filter(doc.lines, line, col, name) == false then return end
    if tag then return tag, true end
  end
  local query = Context.at(index, doc, line, col)
  local alias = not member and query.imports[name]
  if
    not follow_alias
    and alias
    and alias.name
    and alias.name ~= name
    and not sigil
  then
    return { kind = "alias", path = file.path, name = name, line = alias.line },
      true
  end
  local receiver = Context.receiver(index, doc, line, col, nil, query)
  if query.invalid_access or member and not receiver then return end
  if
    not receiver
    and sigil
    and src.rules.sigil_variables
    and src.rules.sigil_variables.local_only
    and query.owner
  then
    return
  end
  local imported = not receiver and query.imports[name]
  local match, rank
  for _, tag in ipairs(index:definitions(name, file.path, receiver, query)) do
    if
      tag.name == (follow_alias and imported and imported.name or name)
      and eligible(index, tag, query, receiver, imported)
      and (
        receiver
        or not src.rules.sigil_variables
        or sigil == (tag.kind == "variable")
      )
    then
      local score = tag.path == file.path and 2
        or query.preferred[tag.path] and 1
        or 0
      if not rank or score > rank then
        match, rank = tag, score
      elseif score == rank and not References.same(tag, match) then
        match = nil
      end
    end
  end
  return match, match and match.access == "local"
end

---Check a proposed identifier against the language's naming rules.
---@param rules table
---@param name string
function References.valid(rules, name)
  if name == "" or name:find("[%c%s]") or #name > 512 then return false end
  return Scanner.identifier(rules, { lines = { name .. "\n" } }, 1, 1) == name
end

---Verify the indexed positions in one file and collect confirmed uses.
---@param result table
---@param src table
---@param positions? string
---@param checkpoint function
local function search_file(result, src, positions, checkpoint)
  local name, target, output = result.name, result.target, src.result
  local calls
  if result.mode == "tagged" then
    calls = {}
    for _, ref in ipairs(src.file.references) do
      if ref.kind == "call" and ref.name == name then
        calls[ref.line .. ":" .. ref.col] = true
      end
    end
  end
  ---Test the binding at one occurrence before recording a result.
  ---@param line integer
  ---@param col integer
  local function visit(line, col)
    checkpoint()
    if calls and not calls[line .. ":" .. col] then return end
    local text = src.original[line]
    if not text or text:sub(col, col + #name - 1) ~= name then return end
    local tag, private = References.resolve(src, name, line, col, target)
    if not References.same(target, tag) then return end
    if result.replacement and private then
      for _, other in ipairs(src.doc.slp_file.locals) do
        if
          other.name == result.replacement
          and (
            Locals.in_scope(other, line, col)
            or target.col and Locals.in_scope(target, other.line, other.col)
          )
        then
          result.conflict = true
        end
      end
    end
    local row = output.lines[#output.lines]
    if not row or row.line ~= line then
      row = { text = text:gsub("\n$", ""), line = line, positions = {} }
      output.lines[#output.lines + 1] = row
    end
    row.positions[#row.positions + 1] = { col1 = col, col2 = col + #name - 1 }
    result.count = result.count + 1
  end
  if positions then
    for line, col in positions:gmatch("(%d+):(%d+)") do
      visit(tonumber(line), tonumber(col))
    end
  else
    Scanner.occurrences(src.rules, src.doc, name, visit, checkpoint)
  end
  if #output.lines > 0 then
    result.files[#result.files + 1] = output
    result.by_path[output.path] = output
  end
end

---Allow a synchronous search to proceed when no cancellation callback was
---supplied.
local function proceed() return true end

---Find references after identifying the binding at the requested position.
---@param workspace slp.workspace
---@param doc core.doc
---@param line integer
---@param col integer
---@param mode? string
---@param replacement? string
---@param checkpoint? function
---@param indexes? table
function References.find(
  workspace,
  doc,
  line,
  col,
  mode,
  replacement,
  checkpoint,
  indexes
)
  checkpoint = checkpoint or proceed
  indexes = indexes or { workspace.index }
  local index = indexes[1]
  local file = index.files[doc.abs_filename or doc]
  if not file then return nil, "The document is still being indexed" end
  local projected = workspace:context(doc, line, col)
  local rules = Languages.rules_for(file.language)
  local name, first = Scanner.identifier(rules, projected, line, col)
  if not name then return nil, "Place the cursor on a code identifier" end
  local origin = References.source(workspace, index, file, nil, checkpoint)
  if not origin then return nil, "The document is still being indexed" end
  local hierarchy = mode == "hierarchy"
  local target, private =
    References.resolve(origin, name, line, first, nil, hierarchy)
  if
    not target
    or not hierarchy and target.name ~= name
    or target.library
    or target.interface
  then
    return nil,
      "SLP could not identify a unique project declaration for " .. name
  end
  if hierarchy then
    if not target.signature then
      return nil, "Place the cursor on a project function or method"
    end
    return { target = target, indexes = indexes, roots = workspace.roots }
  end
  local result = {
    name = name,
    target = target,
    mode = mode,
    replacement = replacement,
    roots = workspace.roots,
    count = 0,
    skipped = 0,
    files = {},
    by_path = {},
  }
  search_file(result, origin, nil, checkpoint)
  if not private then
    for _, other in ipairs(indexes) do
      ---Verify candidate positions against their source snapshot.
      ---@param candidate slp.file
      ---@param positions? string
      ---@param stamp? string
      local function consider(candidate, positions, stamp)
        checkpoint()
        if candidate.path == file.path or result.by_path[candidate.path] then
          return
        end
        local src =
          References.source(workspace, other, candidate, stamp, checkpoint)
        if src then
          search_file(result, src, positions, checkpoint)
        else
          result.skipped = result.skipped + 1
        end
      end
      local live = {}
      for _, candidate in pairs((other.live or other).files) do
        if candidate.buffer then live[#live + 1] = candidate end
      end
      for _, candidate in ipairs(live) do
        consider(candidate)
      end
      for _, reader in pairs(other.readers) do
        reader:occurrences(name, consider, checkpoint)
      end
    end
  end
  if result.conflict then
    return nil, "A local named " .. replacement .. " is already in scope"
  end
  return result
end

return References
