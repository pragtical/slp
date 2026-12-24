---SQLite writes belong to the scanner worker. A connection never crosses a
---Lua state boundary. Paths in this database are keys, never input to io.open.

local db = require "db"
local common = require "core.common"
local sha256 = require "plugins.slp.tools.sha256"
local json = require "core.json"
local Languages = require "plugins.slp.protocol.languages"
local Storage = require "plugins.slp.index.storage"

---@class slp.database
---@field conn db.connection
---@field language string
---@field revision integer
---@field statements table<string,db.statement> Prepared statements owned by the writer
---@field dirty boolean
local Database = {}
Database.__index = Database
local application = 0x534c5044 -- SLPD
local version = 1

local schema = [[
CREATE TABLE files (
  id INTEGER PRIMARY KEY AUTOINCREMENT, language TEXT NOT NULL,
  path TEXT NOT NULL, stamp TEXT NOT NULL, revision INTEGER NOT NULL,
  count INTEGER NOT NULL, UNIQUE(language, path)
);
CREATE INDEX language_files ON files(language);
CREATE TABLE symbols (
  id INTEGER PRIMARY KEY, file_id INTEGER NOT NULL REFERENCES files ON DELETE CASCADE,
  name TEXT NOT NULL, kind TEXT NOT NULL, line INTEGER NOT NULL, col INTEGER NOT NULL,
  scope TEXT, owner TEXT, qualified TEXT, scope_kind TEXT, typeref TEXT, type_name TEXT,
  signature TEXT, declaration TEXT, documentation TEXT, access TEXT, inherits TEXT,
  last INTEGER, stop INTEGER, alias TEXT, receiver TEXT, container TEXT, operator TEXT,
  export_as TEXT, exported INTEGER, default_export INTEGER, module_type INTEGER,
  implicit INTEGER, segment INTEGER, depth INTEGER, indexed INTEGER, has_params INTEGER, extra TEXT
);
CREATE INDEX file_symbols ON symbols(file_id);
CREATE INDEX members ON symbols(owner COLLATE NOCASE, name COLLATE NOCASE) WHERE owner IS NOT NULL;
CREATE INDEX annotations ON symbols(type_name) WHERE type_name IS NOT NULL;
CREATE TABLE parameters (
  symbol INTEGER NOT NULL REFERENCES symbols ON DELETE CASCADE, position INTEGER NOT NULL,
  name TEXT NOT NULL, typeref TEXT, documentation TEXT, PRIMARY KEY(symbol,position)
) WITHOUT ROWID;
CREATE TABLE inheritance (
  symbol INTEGER NOT NULL REFERENCES symbols ON DELETE CASCADE,
  base TEXT NOT NULL, PRIMARY KEY(symbol,base)
) WITHOUT ROWID;
CREATE INDEX derived ON inheritance(base);
CREATE TABLE refs (
  file_id INTEGER NOT NULL REFERENCES files ON DELETE CASCADE, name TEXT NOT NULL,
  kind TEXT, line INTEGER, col INTEGER, roles TEXT, receiver TEXT, scope TEXT
);
CREATE INDEX file_refs ON refs(file_id);
CREATE INDEX ref_names ON refs(name);
CREATE TABLE imports (
  file_id INTEGER NOT NULL REFERENCES files ON DELETE CASCADE, spec TEXT NOT NULL,
  line INTEGER, name TEXT, alias TEXT, is_default INTEGER, forward INTEGER, last INTEGER, stop INTEGER
);
CREATE INDEX file_imports ON imports(file_id);
CREATE TABLE locals (
  file_id INTEGER NOT NULL REFERENCES files ON DELETE CASCADE,
  name TEXT, kind TEXT, line INTEGER, col INTEGER, last INTEGER, stop INTEGER,
  scope TEXT, typeref TEXT, alias TEXT, documentation TEXT
);
CREATE INDEX file_locals ON locals(file_id);
]]

local suffixes = { "", "-wal", "-shm", "-journal" }

---Allow absent paths or existing entries of the expected kind without
---following symlinks.
---@param path string
---@param expected string
local function safe(path, expected)
  local info = system.get_file_info(path)
  return not info or (not info.symlink and info.type == expected)
end

---Resolve the cache directory one component at a time, creating it on request.
---@param cache? string
---@param create? boolean
---@param parts table
local function directory(cache, create, parts)
  local dir = cache or Storage.directory()
  if not safe(dir, "dir") then return end
  if create and not system.get_file_info(dir) and not common.mkdirp(dir) then
    return
  end
  for _, part in ipairs(parts) do
    dir = dir .. PATHSEP .. part
    if not safe(dir, "dir") then return end
    if create and not system.get_file_info(dir) and not system.mkdir(dir) then
      return
    end
  end
  return dir
end

---Reject unsafe database destinations before opening a connection.
---@param dir string
---@param filename string
local function checked_path(dir, filename)
  if not dir then return end
  local path = dir .. PATHSEP .. filename
  for _, suffix in ipairs(suffixes) do
    if not safe(path .. suffix, "file") then return end
  end
  return path
end

---Keep the readable part short and safe on all filesystems. Hash the
---entire normalized path, including the parent directories and volume.
---@param root string
local function filename(root)
  local name = common.basename(root):gsub("[^%w_-]", "_"):sub(1, 40)
  return name .. "-" .. sha256(root):sub(1, 32) .. ".db"
end

---Return the database path keyed by a normalized project root.
---@param root string
---@param create? boolean
---@param cache? string
function Database.path(root, create, cache)
  return checked_path(
    directory(cache, create, { "symbols" }),
    filename(common.normalize_path(root))
  )
end

---Locate the separate database for a library interface root.
---@param cache? string
---@param origin string
---@param create? boolean
function Database.interface_path(cache, origin, create)
  assert(origin == "bundled" or origin == "user", "invalid library origin")
  return checked_path(
    directory(cache, create, { "interfaces", origin }),
    "symbols.db"
  )
end

---Session files have unique names generated by the editor.
---@param path string
function Database.discard_temporary(path)
  for _, suffix in ipairs(suffixes) do
    os.remove(path .. suffix)
  end
end

---Check the database identity before accepting its contents.
---@param conn db.connection
---@param app integer|number
local function identify(conn, app)
  assert(
    app == application and conn:query_single("PRAGMA user_version") == version,
    "unrecognized SLP database"
  )
end

---Only examine files at generated cache paths. A stored root is data to
---compare with the filename, never a path to open or delete.
---@param path string
---@param project? boolean
---@param root string
local function remove_database(path, project, root)
  assert(path, "invalid symbol database path")
  if not system.get_file_info(path) then return 0 end
  local conn = assert(db.open(path, "rw"))
  local ok, err = pcall(function()
    assert(conn:exec("PRAGMA trusted_schema=OFF"))
    identify(conn, conn:query_single("PRAGMA application_id"))
    if project then
      local owner = assert(conn:query_single("SELECT root FROM project"))
      assert(
        type(owner) == "string"
          and filename(owner) == common.basename(path)
          and (not root or owner == root),
        "project identity mismatch"
      )
    end
    -- SQLite requires exclusive access to leave WAL mode. Let SQLite
    -- checkpoint and remove its own sidecars, or leave a busy database alone.
    local mode, reason = conn:query_single("PRAGMA journal_mode=DELETE")
    assert(mode == "delete", reason or "database in use")
    assert(conn:exec("BEGIN EXCLUSIVE; COMMIT"))
  end)
  assert(conn:close())
  if not ok then error(err, 0) end
  assert(os.remove(path))
  return 1
end

---Run on a worker after the plugin has released its readers and writer.
---A missing root requests every project and both generated interface indexes.
---@param cache? string
---@param root? string
function Database.delete(cache, root)
  cache = cache or Storage.directory()
  local removed, failed, first = 0, 0
  ---Delete the checked database and its associated SQLite files.
  ---@param path string
  ---@param project? boolean
  local function remove(path, project)
    local ok, count = pcall(remove_database, path, project, root)
    if ok then
      removed = removed + count
    else
      failed = failed + 1
      first = first or ((path or cache) .. " · " .. tostring(count))
    end
  end
  if root then
    root = common.normalize_path(root)
    remove(Database.path(root, false, cache), true)
  else
    local dir = assert(
      directory(cache, false, { "symbols" }),
      "invalid symbols directory"
    )
    if system.get_file_info(dir) then
      for _, name in ipairs(assert(system.list_dir(dir))) do
        local hash = name:match("^[%w_-]+%-(%x+)%.db$")
        if hash and #hash == 32 then remove(checked_path(dir, name), true) end
      end
    end
    for _, origin in ipairs { "bundled", "user" } do
      remove(Database.interface_path(cache, origin))
    end
  end
  return { removed = removed, failed = failed, message = first }
end

---Open and verify a connection with the requested read or write permissions.
---@param root? string
---@param write boolean
---@param temporary? string
---@param cache? string
function Database.connect(root, write, temporary, cache)
  local path = temporary or Database.path(root, write, cache)
  if not path then return nil, "invalid or unwritable database path" end
  local conn, err = db.open(path, write and "rwc" or "ro")
  if not conn then return nil, err end
  local ok, message = pcall(function()
    assert(conn:busy_timeout(write and 1000 or 15))
    assert(
      conn:exec(
        "PRAGMA trusted_schema=OFF; PRAGMA foreign_keys=ON; PRAGMA cache_size=-1024"
      )
    )
    local app = assert(conn:query_single("PRAGMA application_id"))
    local fresh = write
      and app == 0
      and conn:query_single("SELECT count(*) FROM sqlite_master") == 0
    if not fresh then
      identify(conn, app)
      if not temporary then
        assert(
          conn:query_single("SELECT root FROM project")
            == common.normalize_path(root),
          "SLP database belongs to another project"
        )
      end
    end
    if write then
      assert(conn:exec("PRAGMA journal_mode=WAL; PRAGMA synchronous=NORMAL"))
      if fresh then
        assert(
          conn:exec(
            "BEGIN IMMEDIATE;"
              .. schema
              .. "PRAGMA application_id="
              .. application
              .. ";PRAGMA user_version="
              .. version
              .. ";"
          )
        )
        if not temporary then
          assert(conn:exec("CREATE TABLE project (root TEXT NOT NULL)"))
          assert(
            conn:exec(
              "INSERT INTO project VALUES (?)",
              { common.normalize_path(root) }
            )
          )
        end
        assert(conn:exec("COMMIT"))
      end
      -- The worker owns the query indexes. A kind-constrained prefix can
      -- skip variables, members and unrelated declarations even at "".
      assert(conn:exec([[
        CREATE TABLE IF NOT EXISTS command_examples (
          name TEXT NOT NULL, file_id INTEGER NOT NULL REFERENCES files ON DELETE CASCADE,
          parent TEXT NOT NULL, spelling TEXT NOT NULL, line INTEGER NOT NULL,
          PRIMARY KEY(name,file_id,parent,spelling)
        ) WITHOUT ROWID;
        CREATE INDEX IF NOT EXISTS command_files ON command_examples(file_id);
        CREATE TABLE IF NOT EXISTS occurrences (
          name TEXT NOT NULL, file_id INTEGER NOT NULL REFERENCES files ON DELETE CASCADE,
          positions TEXT NOT NULL, PRIMARY KEY(name,file_id)
        ) WITHOUT ROWID;
        CREATE INDEX IF NOT EXISTS file_occurrences ON occurrences(file_id);
        CREATE INDEX IF NOT EXISTS completion_names
        ON symbols(name COLLATE NOCASE, file_id, kind, indexed);
        CREATE INDEX IF NOT EXISTS completion_owners
        ON symbols(owner COLLATE NOCASE, file_id) WHERE owner IS NOT NULL AND indexed IS NOT 1;
        CREATE INDEX IF NOT EXISTS completion_files
        ON symbols(kind, file_id, indexed);
        CREATE INDEX IF NOT EXISTS namespace_files
        ON symbols(qualified, file_id) WHERE qualified IS NOT NULL AND indexed IS NOT 1
      ]]))
    else
      assert(conn:exec("PRAGMA query_only=ON"))
    end
  end)
  if not ok then
    conn:close()
    return nil, message
  end
  return conn
end

---Create a writer scoped to one language and scanner revision.
---@param root? string
---@param language string
---@param revision? integer
---@param temporary? string Alternative database path
---@param cache? string
---@return slp.database? connection
---@return string? error
function Database.open(root, language, revision, temporary, cache)
  local conn, err = Database.connect(root, true, temporary, cache)
  if not conn then return nil, err end
  return setmetatable({
    conn = conn,
    language = language,
    revision = revision or 0,
    statements = {},
    dirty = false,
  }, Database)
end

---Start a write transaction for the next publication batch.
function Database:begin()
  if not self.dirty then
    assert(self.conn:exec("BEGIN IMMEDIATE"))
    self.dirty = true
  end
end

---Make the completed batch visible to readers.
function Database:commit()
  if self.dirty then
    assert(self.conn:exec("COMMIT"))
    self.dirty = false
  end
end

---Release statements and roll back any unfinished transaction before closing.
function Database:close()
  for _, stmt in pairs(self.statements) do
    stmt:close()
  end
  if self.dirty then self.conn:exec("ROLLBACK") end
  self.conn:close()
end

---Execute a bound statement or raise its SQLite error.
---@param sql string
---@param args? table
function Database:execute(sql, args)
  local stmt = self.statements[sql]
  if not stmt then
    stmt = assert(self.conn:prepare(sql))
    self.statements[sql] = stmt
  end
  assert(stmt:execute(args))
end

---Only a manifest is needed to validate a warm project. A save looks up
---just the affected paths and leaves all other records alone.
---@param changes? table
function Database:manifest(changes)
  local rows = {}
  local sql = "SELECT id,path,stamp,revision,count FROM files WHERE language=?"
  if changes then
    for key in pairs(changes) do
      local row, err = self.conn:query_single(
        sql .. " AND path=?",
        { self.language, key },
        true
      )
      if err then error(err) end
      rows[key] = row
    end
  else
    for row in assert(self.conn:query(sql, { self.language })) do
      rows[row.path] = row
    end
  end
  return rows
end

---Delete a file and its dependent rows from the active language index.
---@param key string
function Database:remove(key)
  self:begin()
  self:execute(
    "DELETE FROM files WHERE language=? AND path=?",
    { self.language, key }
  )
end

---Only return import spellings to the resolver. Stored paths may exclude a
---project match from a search, but never authorize reading a source file.
---@param file_id? integer
function Database:import_specs(file_id)
  if file_id then
    return assert(
      self.conn:query("SELECT spec FROM imports WHERE file_id=?", { file_id })
    )
  end
  return assert(self.conn:query(
    [[
    SELECT DISTINCT i.spec FROM files f JOIN imports i ON i.file_id=f.id
    WHERE f.language=? ORDER BY i.spec
  ]],
    { self.language }
  ))
end

---Prepare a reusable row writer for a fixed set of columns.
---@param table_name string
---@param columns string
local function insert(table_name, columns)
  local keys = {}
  for key in columns:gmatch("[%w_]+") do
    keys[#keys + 1] = key
  end
  local sql = "INSERT INTO "
    .. table_name
    .. "("
    .. columns
    .. ") VALUES (?"
    .. (",?"):rep(#keys - 1)
    .. ")"
  ---@param self slp.database
  ---@param parent integer|db.int64|string
  ---@param record table
  ---@param extra? table
  return function(self, parent, record, extra)
    local params = { parent }
    for i = 2, #keys do
      local key = keys[i]
      local value = record[key]
      if key == "extra" then value = json.encode(value) end
      if value == nil and extra then value = extra[key] end
      if value == nil then value = db.NULL end
      params[i] = value
    end
    self:execute(sql, params)
  end
end

local columns = [[file_id,name,kind,line,col,scope,owner,qualified,scope_kind,
  typeref,type_name,signature,declaration,documentation,access,inherits,last,stop,alias,receiver,
  container,operator,export_as,exported,default_export,module_type,implicit,segment,depth,indexed,has_params]]
local add_symbol = insert("symbols", columns)
local add_custom = insert("symbols", columns .. ",extra")
local add_param =
  insert("parameters", "symbol,position,name,typeref,documentation")
local add_local = insert(
  "locals",
  "file_id,name,kind,line,col,last,stop,scope,typeref,alias,documentation"
)
local add_ref =
  insert("refs", "file_id,name,kind,line,col,roles,receiver,scope")
local add_import =
  insert("imports", "file_id,spec,line,name,alias,is_default,forward,last,stop")

---Store one file with its symbols, imports and references, returning its row
---ID.
---@param key string File key relative to the indexed root
---@param record table Scan result for the worker to persist
---@param checkpoint? fun():boolean Return false to cancel the write
---@return integer|db.int64|string file_id Row ID for publication after commit
function Database:add(key, record, checkpoint)
  self:remove(key)
  self:execute(
    "INSERT INTO files(language,path,stamp,revision,count) VALUES (?,?,?,?,?)",
    { self.language, key, record.stamp, self.revision, #record.symbols }
  )
  local file = self.conn:last_insert_rowid()
  ---Link a declaration to one of its base types.
  ---@param id integer|db.int64|string
  ---@param name string
  local function inherit(id, name)
    if name then
      self:execute(
        "INSERT OR IGNORE INTO inheritance VALUES (?,?)",
        { id, name }
      )
    end
  end
  for i, tag in ipairs(record.symbols) do
    if i % 512 == 0 and checkpoint and not checkpoint() then
      error("cancelled")
    end
    local write = tag.extra and next(tag.extra) and add_custom or add_symbol
    write(self, file, tag, {
      owner = Languages.short_type(tag.scope, self.language),
      qualified = tag.kind == "namespace"
          and (tag.scope and tag.scope .. "." .. tag.name or tag.name)
        or nil,
      has_params = tag.parameters and true,
    })
    if tag.parameters or tag.inherits then
      local id = self.conn:last_insert_rowid()
      for n, param in ipairs(tag.parameters or {}) do
        add_param(self, id, param, { position = n })
      end
      if tag.inherits then
        for base in Languages.bases(tag.inherits) do
          local name = Languages.short_type(base, self.language)
          inherit(id, name)
          for _, ref in ipairs(record.imports) do
            if ref.line > tag.line then break end
            if ref.alias == name then inherit(id, ref.name) end
          end
        end
      end
    end
  end
  for _, ref in ipairs(record.imports) do
    add_import(self, file, ref, { is_default = ref.default })
  end
  for i, tag in ipairs(record.locals) do
    if i % 512 == 0 and checkpoint and not checkpoint() then
      error("cancelled")
    end
    add_local(self, file, tag)
  end
  for i, ref in ipairs(record.references) do
    if i % 512 == 0 and checkpoint and not checkpoint() then
      error("cancelled")
    end
    add_ref(self, file, ref)
  end
  for name, examples in pairs(record.commands or {}) do
    for _, item in ipairs(examples) do
      self:execute(
        "INSERT INTO command_examples VALUES(?,?,?,?,?)",
        { name, file, item.parent, item.spelling, item.line }
      )
    end
  end
  -- Store one posting per spelling per file. Keep the much smaller call
  -- list separate so the document picker never loads all identifier uses.
  local written = 0
  for name, positions in pairs(record.occurrences or {}) do
    self:execute(
      "INSERT INTO occurrences(name,file_id,positions) VALUES(?,?,?)",
      { name, file, table.concat(positions, ",") }
    )
    written = written + 1
    if written % 512 == 0 and checkpoint and not checkpoint() then
      error("cancelled")
    end
  end
  return file
end

return Database
