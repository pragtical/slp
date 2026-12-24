---Coordinate language sessions, live overlays and worker publication in the
---editor.

local core = require "core"
local config = require "core.config"
local common = require "core.common"
local DocView = require "core.docview"
local thread = require "thread"
local Languages = require "plugins.slp.protocol.languages"
local Executables = require "plugins.slp.completion.executables"
local External = require "plugins.slp.libraries.external"
local Scanner = require "plugins.slp.scanners.scanner"
local Incremental = require "plugins.slp.scanners.incremental"
local Embedding = require "plugins.slp.scanners.embedding"
local Index = require "plugins.slp.index.symbols"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Database = require "plugins.slp.index.database"
local Reader = require "plugins.slp.index.reader"
local Libraries = require "plugins.slp.libraries.catalog"

---@class slp.workspace
---@field options table
---@field index slp.index Active language's live and persisted symbols
---@field libraries slp.libraries
---@field language? string
---@field sessions table<string,table> State retained separately for each active language
---@field open table Document snapshots by editor document
---@field maps table
---@field roots string[]
---@field worker? table
---@field error? string
local Workspace = {}
Workspace.__index = Workspace

---Run a scan in its own Lua state and report failure on the job channel.
---@param id string
---@param options table
local function scan_worker(id, options)
  -- Native tokenization reads core.co_max_time on lines over 200 characters.
  -- Workers have their own Lua state and don't load the editor.
  _G.core = { co_max_time = 0.02 }
  local threads = require "thread"
  local out, stop = threads.get_channel(id), threads.get_channel(id .. ".stop")
  local ok, result = pcall(function()
    local project = require "plugins.slp.index.project"
    if options.directory then return project.nearby(options, stop) end
    return project.scan(options, out, stop)
  end)
  if not ok then
    out:push({ error = tostring(result) })
  elseif options.directory then
    out:push({ done = true, matches = result })
  else
    out:push({ stats = result })
  end
end

---Delete selected databases off the editor thread and report the outcome.
---@param id string
---@param cache string
---@param root? string
local function delete_worker(id, cache, root)
  local out = require("thread").get_channel(id)
  local ok, result = pcall(
    function() return require("plugins.slp.index.database").delete(cache, root) end
  )
  out:push(
    ok and result or { removed = 0, failed = 1, message = tostring(result) }
  )
end

---Snapshot open project roots for the next workspace generation.
local function roots()
  local paths = {}
  for i, project in ipairs(core.projects) do
    paths[i] = project.path
  end
  return paths
end

---Assemble the live file record consumed by index and navigation queries.
---@param language string
---@param path string|core.doc
---@param tags slp.tag[]
---@param references slp.tag[]
---@param imports table[]
---@param locals? slp.tag[]
---@param checkpoint function
local function file_for(
  language,
  path,
  tags,
  references,
  imports,
  locals,
  checkpoint
)
  for _, group in ipairs { tags, references, locals } do
    for i, tag in ipairs(group) do
      tag.path, tag.language = path, language
      if i % 512 == 0 then checkpoint() end
    end
  end
  return {
    path = path,
    tags = tags,
    references = references,
    imports = imports,
    locals = locals,
    language = language,
    languages = { [language] = true },
    buffer = locals ~= nil,
  }
end

---Initialize the library catalog and prepare sessions for the open projects.
---@param options table
---@return slp.workspace
function Workspace.new(options)
  local self = setmetatable({ options = options }, Workspace)
  self.libraries = Libraries.new(self)
  self:rebuild()
  return self
end

---Discard temporary databases after their readers and writer have finished.
---@param session table
local function remove_scratch(session)
  for _, path in ipairs(session.scratch or {}) do
    Database.discard_temporary(path)
  end
end

---Cancel obsolete work and reset per-project state while keeping installed
---buffers private.
---@param force? boolean
function Workspace:rebuild(force)
  self.paths = nil
  if force then self.commands = nil end
  if self.worker then
    self.worker.stop:push(true)
    self.worker.cancelled = true
  end
  for _, session in pairs(self.sessions or {}) do
    for _, reader in pairs(session.index.readers) do
      reader:close()
    end
    if not self.worker or self.worker.session ~= session then
      remove_scratch(session)
    end
  end
  -- A library opened for navigation stays private across index refreshes.
  local installed = {}
  for _, doc in ipairs(core.docs) do
    local path = doc.abs_filename
    if self.installed and self.installed[path] then
      installed[path] = self.installed[path]
      for _, project in ipairs(core.projects) do
        if project:path_belongs_to(path) then installed[path] = nil end
      end
    end
  end
  self.installed = installed
  self.sessions, self.open, self.roots, self.force = {}, {}, roots(), force
  -- Do not immediately recreate a database that the user just removed.
  -- A reopened project gets a new project object, even at the same path.
  local paused = self.paused or {}
  self.paused, self.index_roots = {}, {}
  local included = {}
  for _, project in ipairs(core.projects) do
    if not force and paused[project.path] == project then
      self.paused[project.path] = project
    else
      -- Use the same spelling as the database identity and open buffers.
      -- A nested root with duplicate separators must not publish a second
      -- copy of the same symbol or bypass the live overlay.
      local root = common.normalize_path(project.path)
      if not included[root] then
        included[root] = true
        self.index_roots[#self.index_roots + 1] = root
      end
    end
  end
  if force or next(self.index_roots) then self.pause_interfaces = nil end
  self.index, self.language, self.error, self.scan = Index.new(), nil, nil, nil
  self.buffers = {}
  self.maps = setmetatable({}, { __mode = "k" })
  self.rebuilding, self.rebuild_request = nil, nil
  self.save = self.options.project_index
  self.libraries:clear()
  core.redraw = true
end

---Queue a database deletion and stop active indexing before removing files.
---@param root? string
function Workspace:delete_databases(root)
  if self.deletion then return end
  for _, project in ipairs(core.projects) do
    if not root or project.path == root then
      self.paused[project.path] = project
    end
  end
  if not root then self.pause_interfaces = true end
  self.deletion = { root = root, cache = self.libraries.root }
  self:rebuild()
end

---Advance the deletion request and report its result to the editor.
---@param self slp.workspace
local function deleting(self)
  local job = self.deletion
  -- A cancelled scanner can still be blocked publishing its last batch.
  -- Drain it through receive() before starting the removal worker.
  if self.worker then
    self:receive()
    return
  end
  if not job.worker then
    local id = core.temp_filename(".delete")
    job.out = thread.get_channel(id)
    local err
    job.worker, err =
      thread.create("slp-delete", delete_worker, id, job.cache, job.root)
    if not job.worker then
      self.deletion, self.paused, self.pause_interfaces = nil, nil, nil
      self:rebuild()
      core.warn("SLP could not start deletion. %s", err)
    end
    return
  end
  local result = job.out:first()
  if not result then return end
  job.out:pop()
  job.worker:wait()
  self.deletion = nil
  if result.failed > 0 then
    if job.root then
      self.paused[job.root] = nil
      self:rebuild()
    end
    core.warn(
      "SLP · Deleted %d databases · %d failed · %s",
      result.removed,
      result.failed,
      result.message
    )
  elseif result.removed == 0 then
    core.log("SLP found no saved symbol databases to delete")
  else
    core.log(
      "SLP · Deleted %d symbol database%s",
      result.removed,
      result.removed == 1 and "" or "s"
    )
  end
  core.redraw = true
end

---Find or create the independent index for a language.
---@param self slp.workspace
---@param language string
local function session_for(self, language)
  local session = self.sessions[language]
  if not session then
    session = {
      language = language,
      index = Index.new(),
      disk = {},
      pending = not self.pause_interfaces and Languages.has_rules(language),
      force = self.force,
    }
    self.sessions[language] = session
    for _, state in pairs(self.open) do
      local file = state.files and state.files[language]
      if file and not file.private then
        session.index:replace(state.path, file)
      end
    end
  end
  return session
end

---Switch the workspace's active index to a language session.
---@param self slp.workspace
---@param language string
local function activate(self, language)
  if not language and not self.language then return end
  self.language = language
  if not language then
    self.index, self.scan = Index.new(), nil
    return
  end
  local session = session_for(self, language)
  self.libraries:load(language)
  self.index, self.scan =
    session.index, (session.pending or session.scanning) and session or nil
end

---Cache line state separately from the debounced symbol scan. A newly
---typed delimiter must affect the very next completion.
---@param doc core.doc
---@param host? string
function Workspace:regions(doc, host)
  if doc.slp_source or not Languages.has_rules(host) then return end
  local spec = Languages.rules(host).embeddings
  if not spec or self.libraries:is_interface(host, doc.abs_filename) then
    return
  end
  local path, id = doc.abs_filename or doc.filename, doc:get_change_id()
  local map = self.maps[doc]
  if map and (map.host ~= host or map.path ~= path) then map = nil end
  if not map or map.id ~= id then
    local state = self.open[doc]
    local saved = state and state.snapshot
    local previous = saved and saved.map
    if previous and (previous.host ~= host or previous.path ~= path) then
      previous = nil
    end
    if previous and previous.id == id then
      self.maps[doc] = previous
      return previous
    end
    map = Embedding.new(
      host,
      doc.lines,
      path,
      previous and previous.rows or map and map.rows
    )
    if map and previous then
      map:resume(Incremental.prefix(saved, doc.lines))
    end
    if map then map.id = id end
    self.maps[doc] = map
  end
  return map
end

---Identify the host or embedded language at the requested position.
---@param doc core.doc
---@param line? integer
---@param col? integer
function Workspace:language_at(doc, line, col)
  local host = Languages.detect(doc)
  local map = self:regions(doc, host)
  if not map then return host end
  if not line then
    line, col = doc:get_selection()
  end
  -- Cold views can open at a restored selection far down the file.
  -- Share this partial pass with the asynchronous document scan.
  local budget
  if line > map.through + 256 then
    local deadline = system.get_time() + 0.002
    ---Stop region discovery when the interactive time budget expires.
    budget = function() return system.get_time() < deadline end
  end
  local language, region = map:at(line, col, budget)
  -- A partial pass has no answer yet. Activating the fallback here can
  -- queue a full project scan of the wrong language ahead of the real one.
  if map.through < line then return end
  return Languages.has_rules(language) and language or map.base, map, region
end

---Activate the session for the document and caret, returning the region map
---when available.
---@param doc core.doc
---@param line? integer
---@param col? integer
function Workspace:activate(doc, line, col)
  local language, map, region = self:language_at(doc, line, col)
  local supplement = map and map.layers[1].host_library
  if supplement and supplement[language] then
    session_for(self, map.host)
    self.libraries:load(map.host)
    map.supplement = self.libraries.databases[map.host].index
  elseif map then
    map.supplement = nil
  end
  activate(self, language)
  local commands = Languages.rules_for(language).commands
  if commands and commands.path then Executables.prepare(self) end
  local state = self.open[doc]
  local file = state and state.files and state.files[language]
  if file and file.private then self.index = file.private end
  return map, region
end

---A read-only view for queries. Forward selections and source identity to
---the real document and give each language its own tokenizer cache.
---@param doc core.doc
---@param line? integer
---@param col? integer
---@return core.doc source Real document or its language projection
---@return slp.index index Index for the language at this position
function Workspace:context(doc, line, col)
  local map, region = self:activate(doc, line, col)
  if not map then return doc, self.index end
  local language, state = self.language, self.open[doc]
  if map.current ~= language or map.region ~= region then
    map.lines = map:window(language, region)
    map.current, map.region = language, region
  end
  return setmetatable({
    lines = map.lines,
    slp_source = doc,
    slp_supplement = map.supplement,
    slp_language = language,
    slp_region = region and region.kind,
    slp_rows = not region and state and state.rows[language] or false,
  }, { __index = doc }),
    self.index
end

---Find the current live or stored file record for a document.
---@param doc core.doc
---@return slp.file?
function Workspace:document_file(doc)
  local state = self.open[doc]
  return state and state.document or self.index.files[doc.abs_filename or doc]
end

---Queue a fresh scan for the active language without invalidating other
---sessions.
---@param doc? core.doc|false
---@param line? integer
---@param col? integer
function Workspace:rebuild_index(doc, line, col)
  self.rebuild_request = nil
  local language = self.language
  if doc then
    if not line then
      line, col = doc:get_selection()
    end
    language = self:language_at(doc, line, col)
    local map = self.maps[doc]
    -- On a cold open the region scan may still be far from the caret.
    -- Keep the requested position even if the user changes tabs.
    if not language and map and map.through < line then
      self.rebuild_request = { doc = doc, map = map, line = line, col = col }
      return
    end
  end
  if not Languages.has_rules(language) then
    core.log("Open a document with SLP rules to rebuild its index")
    return
  end
  self:rebuild(true)
  activate(self, language)
  -- Keep the requested scan visible if the user switches to another language.
  self.rebuilding = self.scan
  -- A normal log message would cover the live status bar item.
  core.log_quiet("SLP · Rebuilding %s", language)
end

---A shared header may have a body in another language. Request the other
---project index only for this lookup. Its worker, cache and unsaved buffers
---stay independent of the active document's language.
---@param doc core.doc
function Workspace:implementation_indexes(doc)
  local indexes = { self.index }
  local pending = {}
  if self.scan then pending[self.language] = true end
  local path = doc.abs_filename
  if path then
    for _, language in
      ipairs(Languages.rules_for(self.language).compatible or {})
    do
      if Languages.matches(language, path) then
        local session = session_for(self, language)
        indexes[#indexes + 1] = session.index
        if session.pending or session.scanning then pending[language] = true end
      end
    end
  end
  return indexes, next(pending) and pending
end

---Search nearby sources while the full project index is still being built.
---@param doc core.doc
---@param name string
---@param pending? table
---@param cancelled function
function Workspace:nearby(doc, name, pending, cancelled)
  local path = doc.abs_filename
  if not path then return end
  local root
  for _, base in ipairs(self.roots) do
    if common.path_belongs_to(path, base) and (not root or #base > #root) then
      root = base
    end
  end
  if not root then return end
  local packages = {}
  for language in pairs(pending) do
    packages[language] = Languages.package(language)
  end
  local id = core.temp_filename(".nearby")
  local out, stop = thread.get_channel(id), thread.get_channel(id .. ".stop")
  local worker = thread.create("slp-nearby", scan_worker, id, {
    root = root,
    directory = common.dirname(path) .. PATHSEP,
    document = path,
    packages = packages,
    name = name,
    ignore = core.get_ignore_file_rules(),
    limit = math.floor(config.file_size_limit * 1e6),
  })
  if not worker then return end
  local result, stopped
  repeat
    coroutine.yield(0.01)
    if not stopped and cancelled() then
      stop:push(true)
      stopped = true
    end
    result = out:first()
  until result
  out:pop()
  worker:wait()
  if stopped or not result.matches then return end
  local extra = Index.new()
  local names = {}
  for _, tag in ipairs(result.matches) do
    -- Existing records, especially dirty buffers, always take precedence.
    if not self.sessions[tag.language].index.files[tag.path] then
      names[tag] = true
    end
  end
  extra.names[name] = names
  return extra
end

---Summarize indexing counts for a session.
---@param session? table
function Workspace:stats(session)
  local s = session or self.sessions[self.language]
  if s and s.scanning and self.worker and self.worker.session == s then
    return self.worker.progress
  end
  return s and s.stats or { files = 0, skipped = 0, cached = 0 }
end

---Describe the current indexing phase for the progress display.
---@param session? table
function Workspace:phase(session)
  local scan = session or self.scan
  if not scan then return "Ready" end
  if not scan.scanning then return "Queued" end
  if scan.total then
    return string.format("%s · %d/%d", scan.phase, scan.processed, scan.total)
  end
  return scan.phase
end

---Record a scan error and clear the affected job state.
---@param session table
---@param message string
function Workspace:scan_failed(session, message)
  self.error = message
  if self.rebuilding == session then
    self.rebuilding = nil
    core.warn("SLP · %s rebuild failed · %s", session.language, message)
  end
  core.redraw = true
end

---Start the next worker with an immutable snapshot of the requested inputs.
---@param language string
---@param session table
function Workspace:start(language, session)
  local id = core.temp_filename(".slp")
  local job = {
    language = language,
    session = session,
    progress = { files = 0, cached = 0, skipped = 0, failed = 0 },
    out = thread.get_channel(id),
    stop = thread.get_channel(id .. ".stop"),
  }
  if session.stats then job.changes = session.changes end
  -- A fresh session has nothing to prune. For a save, account for the
  -- old entries now so the final update only visits the changed paths.
  if job.changes or next(session.disk) then job.seen = {} end
  if job.changes then
    job.unchanged = session.stats.files
    for path in pairs(job.changes) do
      if session.disk[path] then job.unchanged = job.unchanged - 1 end
    end
  end
  session.pending, session.scanning, session.changes = nil, true, nil
  session.interfaces_ready = job.changes ~= nil
  session.phase, session.processed, session.total = "Checking files", nil, nil
  local ignore = core.get_ignore_file_rules()
  if not session.scratch then
    session.scratch = {}
    for i in ipairs(self.index_roots) do
      session.scratch[i] = core.temp_filename(".slp.db")
    end
  end
  self.libraries:load(language)
  local catalog = self.libraries.databases[language]
  local interfaces = catalog.interfaces
  local search = External.options(self.options, language, catalog, job.changes)
  if search then
    job.external = {}
    search.probed = session.probed
    local live = {}
    for path, specs in pairs(session.imports or {}) do
      for _, root in ipairs(self.index_roots) do
        if common.path_belongs_to(path, root) then
          local list = live[root] or {}
          for _, spec in ipairs(specs) do
            list[#list + 1] = spec
          end
          live[root] = list
        end
      end
    end
    search.live = next(live) and live
  end
  -- A context may borrow a catalog without starting a project scan for
  -- that language or mixing its declarations into ordinary completion.
  local context = Languages.rules_for(language).context_library
  if context and context ~= language then
    self.libraries:load(context)
    interfaces = common.merge(interfaces)
    job.catalogs = {}
    for _, source in ipairs(self.libraries.databases[context].interfaces) do
      interfaces[#interfaces + 1] = source
      job.catalogs[source.root] = context
    end
  end
  job.worker, self.error = thread.create("slp", scan_worker, id, {
    package = Languages.package(language),
    interfaces = next(interfaces) and interfaces,
    cache = self.libraries.root,
    roots = next(self.index_roots) and self.index_roots,
    language = language,
    ignore = next(ignore) and ignore,
    changes = job.changes and next(job.changes) and job.changes,
    imports_only = job.changes and not next(job.changes),
    search = search,
    limit = math.floor(config.file_size_limit * 1e6),
    save = self.save,
    force = session.force,
    scratch = next(session.scratch) and session.scratch,
  })
  if not job.worker then
    session.scanning = nil
    self:scan_failed(session, self.error or "Could not start the index worker")
    return
  end
  session.force, self.worker = nil, job
end

---Publish worker messages in time slices and preserve newer live edits.
function Workspace:receive()
  local job = self.worker
  local result = job.batch or job.out:first()
  -- Coalesce short phases without delaying the next batch of files.
  while result and result.phase do
    job.out:pop()
    if result.interfaces_ready then job.session.interfaces_ready = true end
    job.session.phase = result.phase
    job.session.processed, job.session.total = result.processed, result.total
    core.redraw = true
    result = job.out:first()
  end
  if not result then return end
  local s, lang = job.session, job.language
  if result.batch then
    if job.cancelled then
      if not job.batch then job.out:pop() end
      job.batch = nil
      return
    end
    local interface = result.interface
    local index, catalog = s.index, job.language
    if result.external then
      index = self.libraries.databases[lang].index
      lang = External.key(lang)
    elseif interface then
      catalog = job.catalogs and job.catalogs[result.root] or lang
      index = self.libraries.databases[catalog].index
      lang = interface.language
    else
      job.progress.files, job.progress.cached = result.files, result.cached
    end
    local key = result.root
    local reader = index.readers[key]
    if not reader then
      local err
      reader, err =
        Reader.open(result.root, lang, result.temporary, self.libraries.root)
      if not reader then
        job.out:pop()
        job.error = err
        return
      end
      index:attach(key, reader)
    end
    -- Open the reader while the writer is waiting on supply().
    if not job.batch then job.out:pop() end
    local deadline = system.get_time() + 0.002
    for i = job.next_entry or 1, #result.batch do
      local entry = result.batch[i]
      local path = entry.path
      local file = reader:file(path, entry.id, entry.count)
      if result.external then
        file.language = job.language
        file.languages = { [job.language] = true }
        file.external = true
        file.import_name = entry.spec
        file.import_aliases = entry.aliases
        self.installed[path] = entry.archive or true
        file.interface, file.library = entry.name, "Installed library"
        job.external[path] = true
      elseif interface then
        Interfaces.describe(file, result.root, interface, catalog)
      else
        if job.seen then job.seen[path] = true end
        s.disk[path] = file
      end
      local current = index.files[path]
      local state = not interface and not result.external and self.buffers[path]
      local unchanged = entry.cached
        and current
        and current.reader == reader
        and current.id == file.id
        and current.interface == file.interface
        and current.import_name == file.import_name
        and (
          not result.external or current.import_aliases == file.import_aliases
        )
      if
        not unchanged
        and not (current and current.buffer)
        and not (state and state.files and state.project[lang])
      then
        index:replace(path, file)
      end
      if
        i % 16 == 0
        and i < #result.batch
        and system.get_time() >= deadline
      then
        job.batch, job.next_entry = result, i + 1
        core.redraw = true
        return
      end
    end
    job.batch, job.next_entry = nil, nil
    core.redraw = true
  else
    job.out:pop()
    -- The final message follows the last database close. Pragtical owns
    -- the thread until it finishes freeing the worker's Lua state.
    self.worker, s.scanning = nil, nil
    if job.cancelled then
      remove_scratch(s)
      return
    end
    if result.error or job.error then
      self:scan_failed(s, result.error or job.error)
      return
    end
    if job.changes then
      result.stats.files = job.unchanged + result.stats.files
      result.stats.cached = s.stats.cached
      -- Incremental work leaves the interface index untouched. A follow-up
      -- triggered by an unsaved import only updates installed sources.
      result.stats.interfaces = s.stats.interfaces
      if not next(job.changes) then
        result.stats.skipped = s.stats.skipped
        result.stats.failed = s.stats.failed
      end
    end
    s.stats = result.stats
    if job.external then
      local catalog = self.libraries.databases[lang].index
      for path in pairs(s.external or {}) do
        if not job.external[path] then catalog:replace(path, nil) end
      end
      s.external = job.external
      local external = s.stats.external
      s.index.package_modules = external and external.modules
      s.index.forward_cache = nil
      if external then
        if external.probed ~= nil then s.probed = external.probed end
        if external.message then
          core.warn("SLP import search: %s", external.message)
        end
      end
    end
    if job.seen then
      for path in pairs(job.changes or s.disk) do
        if not job.seen[path] then
          s.disk[path] = nil
          if s.index.files[path] and not s.index.files[path].buffer then
            s.index:replace(path, nil)
          end
        end
      end
    end
    -- A dirty buffer can finish scanning while the worker reads disk.
    -- Keep the rebuild visible until its queued imports have settled.
    if self.rebuilding == s and not s.pending then
      self.rebuilding = nil
      core.log(
        "SLP · Rebuilt %s · %d files · %d symbols · %d skipped · %d failed",
        lang,
        s.stats.files,
        s.index.count,
        s.stats.skipped,
        s.stats.failed
      )
    end
    if s.stats.interfaces and s.stats.interfaces.message then
      core.warn("SLP libraries: %s", s.stats.interfaces.message)
    end
    if s.stats.message then core.warn("SLP: %s", s.stats.message) end
    if s.stats.cache_error then
      core.warn(
        "SLP is using a temporary %s index. %s",
        lang,
        s.stats.cache_error
      )
    end
    core.redraw = true
  end
end

---Collect the host language and project guests that can contribute file
---records.
---@param host string
local function project_languages(host)
  local result = { [host] = true }
  for _, language in ipairs(Languages.settings(host).embeds or {}) do
    result[language] = true
  end
  return result
end

---Scan one buffer version and construct its per-language projections.
---@param self slp.workspace
---@param doc core.doc
---@param state table
---@param checkpoint? function
local function scan_document(self, doc, state, checkpoint)
  local map = self:regions(doc, state.language)
  -- A save or undo can restore the exact version already in the live index.
  local live = state.files and state.files[state.language]
  if
    live
    and live.change_id == state.id
    and state.snapshot
    and map == state.snapshot.map
  then
    return state.files, state.language, nil, state.snapshot, true
  end
  local edit = Incremental.scan(state, doc.lines, map, checkpoint)
  if edit then
    local file, stable = Incremental.commit(state, doc.lines, map, edit)
    local files = {}
    for language, part in pairs(state.files) do
      files[language] = part
    end
    files[state.language] = file
    return files, state.language, nil, state.snapshot, stable
  end
  -- A cancelled full pass must not overwrite the last restart states.
  local caches = state.snapshot and {} or state.rows
  local boundaries = #doc.lines > 1024 and {} or nil
  local snapshot
  if map then
    map:ensure(#doc.lines, checkpoint)
    -- Completion can use the region map while the first symbol scan runs.
    -- Keep the previous version on later passes until all parts are ready.
    snapshot = Incremental.snapshot(doc.lines, map, boundaries, checkpoint)
    if not state.files then state.snapshot = snapshot end
  end
  local files = {}
  for language in pairs(map and map.active or { [state.language] = true }) do
    if Languages.has_rules(language) then
      local rows = caches[language] or {}
      caches[language] = rows
      local lines = map and map:project(language, checkpoint) or doc.lines
      if
        caches ~= state.rows
        and state.rows[language]
        and #lines <= Scanner.cache_limit
      then
        for i, row in ipairs(state.rows[language]) do
          rows[i] = row
        end
      end
      local tags, refs, locals, imports, commands =
        Scanner.scan(language, lines, rows, checkpoint, {
          path = state.path,
          boundaries = language == state.language and boundaries or nil,
        })
      if map then map:append(language, tags) end
      local file =
        file_for(language, state.path, tags, refs, imports, locals, checkpoint)
      file.commands = commands
      file.change_id = state.id
      if not state.project[language] then
        file.private = Index.new()
        file.private:replace(state.path, file)
      end
      files[language] = file
    end
  end
  -- A host may contribute names without any source in the target language.
  -- Skip projecting and tokenizing an entirely blank document in that case.
  if map then
    for language in pairs(map.offers) do
      if state.project[language] and not files[language] then
        local tags = {}
        map:append(language, tags)
        local file = file_for(
          language,
          state.path,
          tags,
          {},
          {},
          {},
          checkpoint
        )
        file.change_id = state.id
        files[language] = file
      end
    end
  end
  if not map then
    snapshot = Incremental.snapshot(doc.lines, nil, boundaries, checkpoint)
  end
  state.rows = caches
  return files, map and map.base or state.language, map and map.blocks, snapshot
end

-- The tree works directly with the language parts. Merge a flat list
-- only when requested, e.g. by the document references picker.
local document_mt = {}

---Resolve a lazily requested field on a combined document record.
---@param key string|integer
function document_mt:__index(key)
  if key == "tags" or key == "references" or key == "locals" then
    local entries = {}
    for _, file in pairs(self.parts) do
      for _, tag in ipairs(file[key]) do
        entries[#entries + 1] = tag
      end
    end
    table.sort(entries, function(a, b)
      if a.line ~= b.line then return a.line < b.line end
      return (a.col or 1) < (b.col or 1)
    end)
    self[key] = entries
    return entries
  end
end

---Combine host and guest records for a single document outline.
---@param files table
---@param base string
---@param blocks table
local function combined(files, base, blocks)
  local first = next(files)
  if first and not blocks and not next(files, first) then
    return files[first]
  end
  return setmetatable(
    { parts = files, base = base, blocks = blocks },
    document_mt
  )
end

---A change to a complete import can discover a dependency before the next
---save. Pass only its spelling to the worker, never the live source text.
---@param file slp.file
local function import_names(file)
  local names = {}
  for _, ref in ipairs(file and file.imports or {}) do
    names[#names + 1] = ref.spec
    if #names >= 256 then break end
  end
  return names
end

---Refresh installed dependencies when a buffer changes its import set.
---@param self slp.workspace
---@param session table
---@param path string|core.doc
---@param file? slp.file
---@param old? slp.file
local function live_imports(self, session, path, file, old)
  if
    type(path) ~= "string"
    or not next(self.index_roots)
    or not External.enabled(self.options, session.language)
  then
    return
  end
  local previous = session.imports and session.imports[path]
  local current = import_names(file)
  if not previous and #current == 0 then return end
  if file and not previous and old then previous = import_names(old) end
  if
    previous and table.concat(previous, "\0") == table.concat(current, "\0")
  then
    return
  end
  session.imports = session.imports or {}
  session.imports[path] = next(current) and current
  session.pending, session.changes = true, session.changes or {}
end

---Publish only complete scans of the current buffer version.
---@param doc core.doc
---@param state table
function Workspace:buffer(doc, state)
  state.due = nil
  ---Discard a scan if the document or its selected language changed.
  local function current()
    return self.open[doc] == state
      and state.id == doc:get_change_id()
      and state.path == (doc.abs_filename or doc)
      and Languages.detect(doc) == state.language
  end
  core.add_thread(function()
    if not current() then return end
    local deadline = system.get_time() + 0.002
    ---Yield within the scan budget and recheck the document identity.
    local function checkpoint()
      if system.get_time() >= deadline then
        coroutine.yield(0)
        if not current() then error("cancelled", 0) end
        deadline = system.get_time() + 0.002
      end
    end
    local ok, files, base, blocks, snapshot, stable =
      pcall(scan_document, self, doc, state, checkpoint)
    if not current() then return end
    if not ok then
      self.error = tostring(files)
      return
    end
    local previous = state.files
    state.files, state.snapshot = files, snapshot
    if stable and state.document.parts then
      state.document.tags, state.document.references, state.document.locals =
        nil, nil, nil
    elseif not stable then
      state.document = combined(files, base, blocks)
    end
    doc.slp_rows = state.rows[state.language]
    for language in pairs(state.project) do
      local session = self.sessions[language]
      if session then
        if session.index.files[state.path] ~= files[language] then
          session.index:replace(state.path, files[language])
        end
        live_imports(
          self,
          session,
          state.path,
          state.dirty and files[language],
          previous and previous[language]
        )
      end
    end
    for language in pairs(state.rows) do
      if not files[language] then state.rows[language] = nil end
    end
    core.redraw = true
  end)
end

---Check whether any active session needs this document.
---@param self slp.workspace
---@param doc core.doc
---@param host? string
local function needed(self, doc, host)
  if self.sessions[host] or self.maps[doc] then return true end
  for _, language in ipairs(Languages.settings(host).embeds or {}) do
    if self.sessions[language] then return true end
  end
  return false
end

---Both editor saves and accepted disk edits invalidate these projections.
---@param path string|core.doc
---@param host? string
function Workspace:saved(path, host)
  if not next(self.index_roots) then return end
  for language in pairs(project_languages(host)) do
    local session = self.sessions[language]
    if session then
      session.pending = true
      session.changes = session.changes or {}
      session.changes[path] = true
    end
  end
end

---Track edits, saves and closed buffers, restoring disk records when an
---overlay ends.
function Workspace:documents()
  local active, now = {}, system.get_time()
  for _, doc in ipairs(core.docs) do
    local lang = not doc.binary and Languages.detect(doc)
    if
      needed(self, doc, lang)
      and Languages.has_rules(lang)
      and not self.libraries:is_interface(lang, doc.abs_filename)
    then
      local path, id, dirty =
        doc.abs_filename or doc, doc:get_change_id(), doc:is_dirty()
      local state = self.open[doc]
      if
        type(path) == "string"
        and state
        and (state.path ~= path or state.saved ~= doc.clean_change_id)
      then
        self:saved(path, lang)
      end
      if state and (state.path ~= path or state.language ~= lang) then
        state = nil
      end
      if
        not state
        or state.id ~= id
        or state.dirty ~= dirty
        or state.saved ~= doc.clean_change_id
      then
        state = {
          path = path,
          language = lang,
          id = id,
          dirty = dirty,
          saved = doc.clean_change_id,
          rows = state and state.rows or {},
          files = state and state.files,
          snapshot = state and state.snapshot,
          project = state and state.project
            or self.installed[path] and {}
            or project_languages(lang),
          document = state and state.document,
          due = now + (state and dirty and self.options.update_delay or 0),
        }
      end
      active[doc], self.buffers[path] = state, state
      if state.due and state.due <= now then self:buffer(doc, state) end
    end
  end
  for doc, old in pairs(self.open) do
    local new = active[doc]
    if not new or new.language ~= old.language or new.path ~= old.path then
      for language in pairs(old.project) do
        local session = self.sessions[language]
        if session then
          session.index:replace(old.path, session.disk[old.path])
          live_imports(self, session, old.path)
        end
      end
      if self.buffers[old.path] == old then self.buffers[old.path] = nil end
      doc.slp_rows = nil
    end
  end
  self.open = active
end

---Advance document tracking and worker scheduling by one editor tick.
function Workspace:step()
  local changed = self.save ~= self.options.project_index
    or #core.projects ~= #self.roots
  for i, project in ipairs(core.projects) do
    if project.path ~= self.roots[i] then
      changed = true
      break
    end
  end
  if changed then self:rebuild() end
  if self.deletion then return deleting(self) end
  local request = self.rebuild_request
  if request then
    local doc, map = request.doc, request.map
    if
      self.maps[doc] == map
      and map.id == doc:get_change_id()
      and map.path == (doc.abs_filename or doc.filename)
      and map.host == Languages.detect(doc)
      and #core.get_views_referencing_doc(doc) > 0
    then
      self:rebuild_index(doc, request.line, request.col)
    else
      self.rebuild_request = nil
    end
  end
  local view = core.active_view
  if view and view:is(DocView) and not view.doc.binary then
    self:activate(view.doc)
  end
  self:documents()
  if self.worker then self:receive() end
  local session = self.sessions[self.language]
  if not self.worker then
    if self.rebuilding and self.rebuilding.pending then
      self:start(self.rebuilding.language, self.rebuilding)
    elseif session and session.pending then
      self:start(self.language, session)
    else
      for lang, s in pairs(self.sessions) do
        if s.pending then
          self:start(lang, s)
          break
        end
      end
    end
  end
  self.scan = session and (session.pending or session.scanning) and session
    or nil
end

---Run the workspace coroutine, yielding between updates and publication
---batches.
function Workspace:run()
  while true do
    self:step()
    coroutine.yield(self.worker and (self.worker.batch and 0 or 0.005) or 0.05)
  end
end

return Workspace
