---Manage language definitions, local interfaces and optional downloaded tag
---catalogs.

local core = require "core"
local common = require "core.common"
local Languages = require "plugins.slp.protocol.languages"
local Index = require "plugins.slp.index.symbols"
local Tagfile = require "plugins.slp.libraries.tagfile"
local Registry = require "plugins.slp.libraries.registry"
local Storage = require "plugins.slp.index.storage"
local Definitions = require "plugins.slp.protocol.definitions"

---@class slp.libraries
---@field workspace slp.workspace
---@field root string
---@field interface_root string
---@field busy table
---@field catalog table
---@field databases table
local Libraries = {}
Libraries.__index = Libraries

---Load the language catalog and initialize empty per-language library
---sessions.
---@param workspace slp.workspace
---@param root? string
function Libraries.new(workspace, root)
  local self = setmetatable({
    workspace = workspace,
    databases = {},
    busy = {},
    interface_root = USERDIR .. PATHSEP .. "slp" .. PATHSEP .. "libraries",
    root = root or Storage.directory(),
  }, Libraries)
  if not self:reload() then
    self.catalog = Definitions.load()
    if self.catalog then Languages.configure(self.catalog) end
  end
  return self
end

---Close library readers and release cached indexes.
function Libraries:clear()
  for _, db in pairs(self.databases) do
    for _, reader in pairs(db.index.readers) do
      reader:close()
    end
  end
  self.databases = {}
end

---Replace the active definitions only after the new catalog validates.
function Libraries:reload()
  local catalog, err = Definitions.load(self.root)
  if not catalog then
    core.warn("SLP definitions: %s", err)
    return false
  end
  self.catalog = catalog
  Languages.configure(catalog)
  self:clear()
  return true
end

---Open the user's definition file, creating a starter definition when needed.
---@param doc core.doc
function Libraries:edit(doc)
  local language = self:language(doc)
  ---Open the selected library definition for editing.
  ---@param key? string
  local function open(key)
    if not key or key == "" then return end
    local path = Definitions.path(self.root, key)
    if not system.get_file_info(path) then
      local ext = (doc.filename or ""):match("%.([^.]+)$")
      local created, err = Definitions.save(self.root, {
        version = 1,
        language = key,
        extensions = not language and ext and { ext } or {},
        words = { keyword = "", literal = "" },
      })
      if not created then
        core.error("SLP: %s", err)
        return
      end
    end
    core.root_view:open_doc(core.open_doc(path))
  end
  if language then
    open(language)
  else
    core.command_view:enter("Language name", { submit = open })
  end
end

---Return the directory for installed tags of a language.
---@param language string
function Libraries:directory(language)
  return self.root .. PATHSEP .. Storage.language_key(language)
end

---Select the language active at the document's caret.
---@param doc core.doc
function Libraries:language(doc)
  if self.workspace.language_at then return self.workspace:language_at(doc) end
  return Languages.detect(doc)
end

---Return the loaded library database for the active language, if available.
---@param doc core.doc
function Libraries:get(doc) return self.databases[self:language(doc)] end

---Read a tag source into the library index with its origin and precedence.
---@param db table
---@param source string
---@param read function
---@param yield_fn? function
---@param path? string
---@param user? boolean
local function add_source(db, source, read, yield_fn, path, user)
  path = path or source
  local tags = {}
  read(function(name, kind, scope, signature, typeref, category)
    if kind == "header" then
      db.headers[name] = { tag = { kind = kind }, desc = source }
    else
      tags[#tags + 1] = {
        name = name,
        kind = kind,
        scope = scope,
        signature = signature,
        typeref = typeref,
        category = category,
        user = user,
        language = db.language,
        library = source,
        path = path,
        line = #tags + 1,
      }
    end
  end)
  db.index:replace(path, {
    library = true,
    tags = tags,
    languages = { [db.language] = true },
    references = {},
  }, yield_fn)
end

---Yield during a long tag import so the editor can continue processing input.
local function checkpoint() coroutine.yield(0) end

---Large JSON indexes can take several hundred milliseconds to decode. A
---short-lived worker only receives data and returns a normalized tags string.
---@param channel string
---@param language string
---@param source slp.source
---@param data string
local function convert_worker(channel, language, source, data)
  local ok, tags, count = pcall(
    function()
      return require("plugins.slp.libraries.tagfile").generate(
        language,
        source,
        data
      )
    end
  )
  local out = require("thread").get_channel(channel)
  out:push({
    tags = ok and tags or false,
    result = ok and count or tostring(tags),
  })
end

---Wait for the conversion worker to produce a portable tag file.
---@param language string
---@param source slp.source
---@param data string
local function convert(language, source, data)
  if #data < 256 * 1024 then
    return Tagfile.generate(language, source, data, checkpoint)
  end
  local threads = require "thread"
  local name = "slp:" .. core.temp_filename()
  local channel, err = threads.get_channel(name)
  if not channel then return nil, err end
  local worker
  worker, err =
    threads.create("slp-convert", convert_worker, name, language, source, data)
  if not worker then return nil, err end
  local deadline = system.get_time() + 30
  repeat
    coroutine.yield(0.02)
    local result = channel:first()
    if result then
      channel:pop()
      worker:wait()
      return result.tags, result.result
    end
  until system.get_time() > deadline
  return nil, "Timed out generating library tags"
end

---An included package supplies its own file matchers and scanner. Only
---directory identities cross the channel. The worker discovers the files.
---@param db table
---@param entry table
---@param user_root? string
local function interfaces(db, entry, user_root)
  if not entry.rule then return end
  ---Register a library root and its source identity.
  ---@param root string
  ---@param origin string
  local function add(root, origin)
    local info = system.get_file_info(root)
    if not info or info.type ~= "dir" or info.symlink then return end
    local language = entry.spec.language
    db.interfaces[#db.interfaces + 1] = {
      root = root,
      origin = origin,
      language = language,
      package = Languages.package(language),
    }
  end
  add(common.dirname(entry.path) .. PATHSEP .. "libraries", "bundled")
  if user_root then add(user_root .. PATHSEP .. entry.rule, "user") end
end

---Check whether a path belongs to one of the language's interface roots.
---@param language string
---@param path string
function Libraries:is_interface(language, path)
  local db = self.databases[language]
  if db and type(path) == "string" then
    for _, source in ipairs(db.interfaces) do
      if common.path_belongs_to(path, source.root) then return true end
    end
  end
end

---Keep this index separate from project symbols. A downloaded database can
---never produce a bogus source jump, a rename target or a project reference.
---@param language string
---@param previous? table
function Libraries:load(language, previous)
  if not language or self.databases[language] then return end
  local db = {
    language = language,
    installed = {},
    headers = {},
    values = {},
    interfaces = {},
    index = Index.new(),
  }
  -- Value lists can be much larger than their property names. Resolve
  -- the active property through the same bounded reader cache as members.
  setmetatable(db.values, {
    ---Resolve a qualified name through the library's short-name index.
    ---@param key string
    __index = function(_, key)
      local name = key:match("[^.]+$") or key
      for tag in pairs(db.index.names[name] or {}) do
        if
          tag.values
          and (tag.scope and tag.scope .. "." .. name or name) == key
        then
          return tag.values
        end
      end
    end,
  })
  self.databases[language] = db
  if self.catalog then
    self.catalog:visit(language, function(entry)
      interfaces(db, entry, self.interface_root)
      add_source(
        db,
        entry.user and "User definitions" or "Built-ins",
        function(emit) Definitions.words(entry.spec, emit) end,
        nil,
        entry.path,
        entry.user
      )
    end)
  end
  -- Refreshing downloaded catalogs does not invalidate indexed source files.
  if previous then
    for key, reader in pairs(previous.index.readers) do
      db.index:attach(key, reader)
      for _, file in pairs(reader.files) do
        db.index:replace(file.path, file)
      end
    end
  end
  local directory, paths = self:directory(language), {}
  for _, file in ipairs(system.list_dir(directory) or {}) do
    local id = file:match("^([%w_.+~-]+)%.tags$")
    if id then
      db.installed[id] = true
      paths[#paths + 1] = directory .. PATHSEP .. file
    end
  end
  for _, path in
    ipairs((self.workspace.options.libraries or {})[language] or {})
  do
    paths[#paths + 1] = path
  end
  if #paths == 0 then return end
  db.loading = true
  core.add_thread(function()
    for _, path in ipairs(paths) do
      if self.databases[language] ~= db then return end
      local file, err = io.open(path, "rb")
      if file then
        local data = file:read("*a")
        file:close()
        if data then
          add_source(
            db,
            common.basename(path),
            function(emit) Tagfile.read(data, emit, checkpoint) end,
            checkpoint,
            path
          )
        end
      else
        core.warn("SLP library: %s", err)
      end
    end
    db.loading = false
    core.redraw = true
  end)
end

---Publish downloaded tag data through a temporary file in the destination
---directory.
---@param directory string
---@param id string
---@param data string
local function save(directory, id, data)
  if not id:match("^[%w][%w_.+~-]*$") then
    return nil, "Invalid library name"
  end
  if not system.get_file_info(directory) then
    local ok, err = common.mkdirp(directory)
    if not ok then return nil, err end
  end
  local temp = core.temp_filename(".part", directory)
  local file, err = io.open(temp, "wb")
  if not file then return nil, err end
  local written, write_err = file:write(data)
  local closed, close_err = file:close()
  if written and closed then
    local ok
    ok, err = Storage.replace(temp, directory .. PATHSEP .. id .. ".tags")
    if ok then return true end
  end
  os.remove(temp)
  return nil, write_err or close_err or err
end

---Reload a language after a change to its installed sources.
---@param language string
function Libraries:refresh(language)
  local previous = self.databases[language]
  self.databases[language] = nil
  self:load(language, previous)
end

---Refresh sources sequentially and replace each file only after validation.
---Each selected source retains its own versioned catalog identifier.
---@param language string
---@param sources slp.source[]
function Libraries:install(language, sources)
  local count, errors = 0, {}
  ---Advance to the next pending catalog entry.
  ---@param i integer
  local function advance(i)
    local source = sources[i]
    if not source then
      self.busy[language] = nil
      if count > 0 then
        self:refresh(language)
        core.log("SLP · %d library tags saved for %s", count, language)
      end
      if #errors > 0 then core.error("SLP: %s", table.concat(errors, ", ")) end
      core.redraw = true
      return
    end
    self.busy[language] = source.name
    core.redraw = true
    Registry.fetch(source.url, function(data, err)
      core.add_thread(function()
        if data then
          local output, n = convert(language, source, data)
          if output then
            local ok
            ok, err = save(self:directory(language), source.id, output)
            if ok then count = count + n end
          else
            err = n
          end
        end
        if err then errors[#errors + 1] = source.id .. " · " .. err end
        advance(i + 1)
      end)
    end)
  end
  advance(1)
end

---Open a filtered command palette and submit the selected entry.
---@param label string
---@param choices table
---@param submit function
local function picker(label, choices, submit)
  local names, items = {}, {}
  for _, source in ipairs(choices) do
    names[#names + 1] = source.name
    items[source.name] = source
  end
  core.command_view:enter(label, {
    typeahead = false,
    ---Filter installed library names for the picker.
    ---@param text string
    suggest = function(text)
      return text == "" and names or common.fuzzy_match(names, text)
    end,
    ---Restrict selection to a known entry.
    ---@param item? table
    validate = function(_, item) return item and items[item.text] ~= nil end,
    ---Pass the selected catalog record to the caller.
    ---@param item table
    submit = function(_, item) submit(items[item.text]) end,
  })
end

---Catalog requests fetch metadata only. A new source is downloaded only
---after an explicit choice, even when there is exactly one match.
---@param view core.docview
---@param mode? string
function Libraries:request(view, mode)
  local language = self:language(view.doc)
  if not language then
    return core.log("Choose a language for this document first")
  end
  if self.busy[language] then return end
  self:load(language)
  local installed = self.databases[language].installed
  local update = mode == "update"
  if update and not next(installed) then
    return core.log("No downloaded tags for %s", language)
  end
  self.busy[language] = "catalog"
  ---Show the available sources for the requested language.
  ---@param sources table
  local function present(sources)
    self.busy[language] = nil
    if update then
      local selected = {}
      for _, source in ipairs(sources) do
        if installed[source.id] then selected[#selected + 1] = source end
      end
      if #selected == 0 then
        return core.warn("No matching sources for installed %s tags", language)
      end
      return self:install(language, selected)
    end
    if core.active_view ~= view or self:language(view.doc) ~= language then
      return
    end
    if #sources == 0 then
      return core.log("No tag sources found for %s", language)
    end
    local labels = {}
    for _, source in ipairs(sources) do
      labels[source.name] = (labels[source.name] or 0) + 1
    end
    for _, source in ipairs(sources) do
      if labels[source.name] > 1 then
        source.name = source.name .. " · " .. source.id
      end
      if installed[source.id] then
        source.name = source.name .. " · Installed"
      end
    end
    picker(
      "Get tags for " .. language,
      sources,
      function(source) self:install(language, { source }) end
    )
  end
  -- Both catalogs can load independently. Updating a Geany or custom
  -- source does not require the DevDocs catalog.
  local devdocs, wiki = not update, not update
  for id in pairs(installed) do
    if id:match("^wiki%-") then
      wiki = true
    elseif not id:match("^custom%-") and not id:match("^geany%-") then
      devdocs = true
    end
  end
  local sources, extra
  ---Continue after the requested catalogs finish loading.
  local function ready()
    if not sources or not extra then return end
    for _, source in ipairs(extra) do
      sources[#sources + 1] = source
    end
    present(sources)
  end
  ---Receive a catalog or report its download error.
  ---@param docs? table
  ---@param err? string
  local function catalog(docs, err)
    if err then core.warn("SLP: %s", err) end
    sources = Registry.choices(language, docs, self.workspace.options.registry)
    ready()
  end
  if devdocs then
    Registry.catalog(catalog)
  else
    catalog()
  end
  if wiki then
    Registry.fetch("https://wiki.geany.org/tags/start", function(html, reason)
      if reason then core.warn("SLP: %s", reason) end
      extra = Registry.geany(language, html or "")
      ready()
    end)
  else
    extra = {}
    ready()
  end
end

---Let the user choose an installed tag source to remove.
---@param view core.docview
function Libraries:remove(view)
  local db = self:get(view.doc)
  if not db or not next(db.installed) then
    return core.log("No downloaded SLP libraries here")
  end
  local language, choices = db.language, {}
  if self.busy[language] then return end
  for id in pairs(db.installed) do
    choices[#choices + 1] = { name = id .. ".tags" }
  end
  picker("Remove library for " .. language, choices, function(item)
    local ok, err = os.remove(self:directory(language) .. PATHSEP .. item.name)
    if not ok then return core.error("SLP: %s", err) end
    self:refresh(language)
    core.log("Removed %s from %s libraries", item.name, language)
  end)
end

return Libraries
