---Project walks run only in the worker. Never open paths taken from a cache.

local common = require "core.common"
local encoding = require "encoding"
local utf8 = require "utf8extra"
local Scanner = require "plugins.slp.scanners.scanner"
local Embedding = require "plugins.slp.scanners.embedding"
local Database = require "plugins.slp.index.database"
local Languages = require "plugins.slp.protocol.languages"
local External = require "plugins.slp.libraries.external"

local Interfaces = require "plugins.slp.libraries.interfaces"

local Project = {}

---Build a change stamp from the source metadata.
---@param info table
function Project.stamp(info)
  return string.format("%d:%.17g", info.size, info.modified)
end
local stamp = Project.stamp

---LuaJIT reserves the requested byte count even at EOF. The editor's
---configured limit may be much larger than a single Lua string can hold.
---@param f file*
---@param size? integer
---@param checkpoint fun():boolean
local function contents(f, size, checkpoint)
  local parts, remaining = {}, size
  repeat
    if not checkpoint() then return end
    local chunk, err = f:read(math.min(65536, remaining + 1))
    if not chunk then
      if err then error(err, 0) end
      if remaining ~= 0 then return end
      break
    end
    remaining = remaining - #chunk
    if remaining < 0 then return end -- Grew since the directory walk.
    parts[#parts + 1] = chunk
  until remaining == 0
  if #parts == 1 then return parts[1] end
  return table.concat(parts)
end

---The worker can index recoverable text. Reference edits require an exact
---conversion so every stored byte column maps to the original source.
---@param data string
---@param strict? boolean
function Project.decode(data, strict)
  if utf8.isvalid(data) and not data:find("\0", 1, true) then return data end
  local charset, bom = encoding.detect_string(data)
  if charset and charset ~= "UTF-8" then
    local text = encoding.convert("UTF-8", charset, data, {
      handle_from_bom = true,
      strict = strict or false,
    })
    if text and not text:find("\0", 1, true) then return text, charset, bom end
  end
  if not strict and not data:find("\0", 1, true) then
    return utf8.clean(data)
  end
end

---Read and scan a single project file, interface or installed source.
---@param path string
---@param language string
---@param size? integer
---@param checkpoint? function
---@param name? string
---@param interface? table
---@param external? table
local function read(path, language, size, checkpoint, name, interface, external)
  local data
  if external and external.archive then
    data = require("plugins.slp.libraries.archive").read(
      external.archive,
      checkpoint
    )
  else
    local f = io.open(path, "rb")
    if not f then return end
    local ok, value = pcall(contents, f, size, checkpoint)
    f:close()
    if not ok then error(value, 0) end
    data = value
  end
  if not data then return end
  data = Project.decode(data)
  if not data then return end
  if name and not data:find(name, 1, true) then return end
  data = data:gsub("^\239\187\191", ""):gsub("\r\n", "\n")
  local lines = Scanner.lines(data)
  local symbols, references, locals, imports, occurrences, commands
  if external then
    symbols, references, locals, imports =
      Scanner.scan(language, lines, nil, checkpoint, { path = path })
    local search = Languages.rules_for(language).import_search
    if search and search.exports then
      symbols = search.exports(symbols, lines, path)
    end
    references, locals = {}, {}
  elseif interface then
    symbols, references, locals, imports =
      Interfaces.scan(language, path, lines, checkpoint, interface.origin)
  else
    local host = Languages.host(language, path)
    local map = host and Embedding.new(host, lines, path)
    if map then
      lines = map:extract(language, checkpoint)
    elseif host ~= language then
      lines = nil
    end
    if lines then
      if not name then occurrences = {} end
      symbols, references, locals, imports, commands =
        Scanner.scan(language, lines, nil, checkpoint, {
          path = path,
          occurrences = occurrences,
        })
    else
      symbols, references, locals, imports = {}, {}, {}, {}
    end
    if map then map:append(language, symbols) end
  end
  -- Keep local types and spans on disk, without duplicating their source text.
  for _, tag in ipairs(locals) do
    tag.declaration = nil
  end
  return {
    absent = not lines and #symbols == 0,
    symbols = symbols,
    references = references,
    occurrences = occurrences,
    commands = commands,
    locals = locals,
    imports = imports,
  }
end

---Check whether a file belongs to the requested language or one of its hosts.
---@param options table
---@param path string
local function eligible(options, path)
  if not options.interface then
    return Languages.host(options.language, path)
  end
  return Languages.matches(options.language, path)
    or Interfaces.annotated(path, options.language, options.interface.origin)
end

---Traverse eligible project paths while honoring exclusions and cancellation.
---@param root string
---@param options table
---@param visit function
---@param checkpoint fun():boolean
---@param dirs_to_visit? table
local function walk(root, options, visit, checkpoint, dirs_to_visit)
  local dirs = { "" }
  while #dirs > 0 and checkpoint() do
    local relative = table.remove(dirs)
    local dir = root .. PATHSEP .. relative
    for _, name in ipairs(system.list_dir(dir) or {}) do
      if not checkpoint() then return end
      local rel, path = relative .. name, dir .. name
      local info = system.get_file_info(path)
      if
        info
        and not info.symlink
        and not (options.excluded and options.excluded[path])
        and name ~= ".pragtical"
        and path ~= options.cache
        and not common.match_ignore_rule(rel, info, options.ignore)
      then
        if info.type == "dir" then
          local child = path .. PATHSEP
          if
            (not dirs_to_visit or dirs_to_visit[path])
            and (
              not options.directory
              or options.directory:sub(1, #child) == child
            )
          then
            dirs[#dirs + 1] = rel .. PATHSEP
          end
        elseif
          info.type == "file"
          and (not options.interface or relative ~= "")
          and (not options.directory or dir == options.directory)
          and eligible(options, path)
          and (not options.changes or options.changes[path])
        then
          visit(path, rel:gsub("\\", "/"), info)
        end
      end
    end
  end
end

---While the full index is cold, look for a declaration's body in its own
---directory. Use the same ignore rules, symlink checks and scanner as a
---regular scan. Only matching tags cross the channel.
---@param options table
---@param stop thread.Channel
function Project.nearby(options, stop)
  local results = {}
  ---Stop the walk if the indexing job has been cancelled.
  local function checkpoint() return not stop:first() end
  options.ignore = options.ignore or {}
  for language, package in pairs(options.packages) do
    Languages.worker(language, package)
    local families = Languages.rules_for(language).forward_types
    options.language = language
    walk(options.root, options, function(path, _, info)
      if path == options.document or info.size >= options.limit then return end
      local ok, record =
        pcall(read, path, language, info.size, checkpoint, options.name)
      if not ok or not record then return end
      for _, tag in ipairs(record.symbols) do
        if
          tag.name == options.name
          and (tag.signature or tag.last and families and families[tag.kind])
        then
          tag.language, tag.path = language, path
          results[#results + 1] = tag
        end
      end
    end, checkpoint)
  end
  return results
end

---A save in one project must not open a writer in every other root.
---@param root string
---@param paths table
local function changed_files(root, paths)
  if not paths then return end
  local changes, dirs = {}, {}
  for path in pairs(paths) do
    if common.path_belongs_to(path, root) then
      local rel = path:sub(#root + 2)
      changes[rel:gsub("\\", "/")] = true
      local parent = common.dirname(path)
      while parent and parent ~= root and not dirs[parent] do
        dirs[parent] = true
        parent = common.dirname(parent)
      end
    end
  end
  return changes, dirs
end

---Publish only committed file identities. No project symbol lists cross the
---channel, including on the first scan. Each batch is independently reusable.
---@param store slp.database
---@param root string
---@param temporary? string
---@param options table
---@param out thread.Channel
---@param stats table
---@param checkpoint fun():boolean
---@param changes? table
---@param dirs? table
local function scan_root(
  store,
  root,
  temporary,
  options,
  out,
  stats,
  checkpoint,
  changes,
  dirs
)
  out:push({ phase = "Checking index" })
  local manifest = store:manifest(changes)
  local batch, size = {}, 0
  ---Publish the pending batch of file identities.
  local function flush()
    if not checkpoint() then return end
    store:commit()
    if #batch > 0 then
      out:supply({
        root = root,
        temporary = temporary,
        interface = options.interface,
        batch = batch,
        files = stats.files,
        cached = stats.cached,
      })
      batch, size = {}, 0
    end
  end
  ---Queue one indexed file for publication.
  ---@param path string
  ---@param id integer
  ---@param count integer
  local function accept(path, id, count)
    local search = options.resolver
    if search then
      if options.interface then
        local file = { path = path }
        Interfaces.describe(file, root, options.interface, search.language)
        local origin = options.interface.origin
        if file.import_name then search:provide(file.import_name, origin) end
        for _, alias in ipairs(file.import_aliases or {}) do
          search:provide(alias, origin)
        end
        if not file.annotated then search:provide(file.interface, origin) end
      else
        search:provide(path:sub(#root + 2), root)
      end
    end
    stats.files = stats.files + 1
    batch[#batch + 1] = { path = path, id = id, count = count }
    if #batch >= 256 or size >= 8192 then flush() end
  end
  local pending, total = {}, 0
  local reuse = not options.force and not changes
  out:push({
    phase = reuse and next(manifest) and "Loading index" or "Checking files",
  })
  walk(root, options, function(path, key, info)
    local old = manifest[key]
    if info.size >= options.limit then
      stats.skipped = stats.skipped + 1
    elseif
      old
      and reuse
      and old.revision == store.revision
      and (old.stamp == stamp(info) or old.stamp == "absent:" .. stamp(info))
    then
      if old.stamp == stamp(info) then
        stats.cached = stats.cached + 1
        accept(path, old.id, old.count)
      end
      manifest[key] = nil
    else
      pending[key] = { path = path, size = info.size, stamp = stamp(info) }
      total = total + 1
      manifest[key] = nil
    end
  end, checkpoint, dirs)
  if not checkpoint() then return end
  flush()
  local removed = 0
  for key in pairs(manifest) do
    if not checkpoint() then return end
    store:remove(key)
    removed = removed + 1
    if removed % 256 == 0 then store:commit() end
  end
  store:commit()
  -- Report work within this root even before the first batch is committed.
  local phase = options.interface and "Parsing libraries" or "Parsing files"
  local processed, report_at = 0, 0
  for key, entry in pairs(pending) do
    if not checkpoint() then return end
    local now = system.get_time()
    if processed == 0 or now >= report_at then
      out:push({ phase = phase, processed = processed, total = total })
      report_at = now + 0.1
    end
    local path = entry.path
    local ok, record = pcall(
      read,
      path,
      options.language,
      entry.size,
      checkpoint,
      nil,
      options.interface
    )
    local after = system.get_file_info(path)
    if not checkpoint() then return end
    if ok and record and after and stamp(after) == entry.stamp then
      -- Interfaces supply declarations and imports, never project references.
      if options.interface then
        record.references, record.locals = {}, {}
      end
      -- Remember a host without this guest, but don't publish it as
      -- an importable module or read it again on every warm start.
      record.stamp = (record.absent and "absent:" or "") .. entry.stamp
      local id = store:add(key, record, checkpoint)
      size = size + #record.symbols + #record.references + #record.locals
      if not record.absent then accept(path, id, #record.symbols) end
    else
      store:remove(key)
      if ok then
        stats.skipped = stats.skipped + 1
      else
        stats.failed = stats.failed + 1
        stats.message = options.language
          .. " · "
          .. key
          .. " · "
          .. tostring(record)
      end
    end
    processed = processed + 1
  end
  if store.dirty then out:push({ phase = "Saving index" }) end
  flush()
end

---Refresh the interface indexes requested by this job.
---@param source table
---@param options table
---@param out thread.Channel
---@param stats table
---@param checkpoint? function
local function scan_interfaces(source, options, out, stats, checkpoint)
  local language = source.language
  Languages.worker(language, source.package)
  local settings = {
    language = language,
    resolver = options.resolver,
    interface = { language = language, origin = source.origin },
    limit = options.limit,
    force = options.force,
    ignore = {},
  }
  local path = Database.interface_path(options.cache, source.origin, true)
  if not path then error("Cannot create the interface database") end
  local store = assert(
    Database.open(
      source.root,
      language,
      Languages.rules(language).revision,
      path
    )
  )
  local success, reason =
    pcall(scan_root, store, source.root, path, settings, out, stats, checkpoint)
  store:close()
  if not success then error(reason, 0) end
end

---Visit dependencies breadth first. Even a very large SDK contributes only
---imported files, with a fixed work budget per project and language.
---@param root string
---@param temporary? string
---@param options table
---@param store slp.database
---@param out thread.Channel
---@param stats table
---@param checkpoint fun():boolean
local function scan_imports(
  root,
  temporary,
  options,
  store,
  out,
  stats,
  checkpoint
)
  local resolver = options.resolver
  local queue, queued, visited, batch = {}, {}, {}, {}
  local updated = {}
  ---Queue dependencies relative to the source that imported them.
  ---@param spec string
  ---@param parent? table
  local function enqueue(spec, parent)
    if not spec or #spec > 512 then return end
    local key = parent and common.dirname(parent.path) .. "\0" .. spec or spec
    if not queued[key] then
      if #queue >= 4096 then
        stats.limited = true
        return
      end
      queued[key] = true
      queue[#queue + 1] = { spec = spec, parent = parent }
    end
  end
  local live = options.search.live
  for _, spec in ipairs(live and live[root] or {}) do
    enqueue(spec)
  end
  for row in store:import_specs() do
    if not checkpoint() then return end
    enqueue(row.spec)
  end
  store.language = External.key(options.language)
  local old = store:manifest()
  ---Commit installed source rows before exposing their file IDs.
  local function publish()
    if not checkpoint() then return end
    store:commit()
    if #batch > 0 then
      out:supply({
        root = root,
        temporary = temporary,
        external = true,
        batch = batch,
      })
      batch = {}
    end
  end
  ---Scan a resolved dependency and enqueue its imports.
  ---@param entry table
  local function scan(entry)
    local path, info = entry.path, entry.info
    local key = path:gsub("\\", "/")
    local cached, id, count = old[key]
    local signature = stamp(info)
    if entry.archive then signature = signature .. ":" .. entry.archive.crc end
    if
      not options.force
      and cached
      and cached.revision == store.revision
      and cached.stamp == signature
    then
      id, count = cached.id, cached.count
      stats.cached = stats.cached + 1
      for row in store:import_specs(id) do
        enqueue(row.spec, entry)
      end
    else
      cached = nil
      local ok, record = pcall(
        read,
        path,
        options.language,
        info.size,
        checkpoint,
        nil,
        nil,
        entry
      )
      if not checkpoint() then return end
      local after =
        system.get_file_info(entry.archive and entry.archive.path or path)
      if
        not ok
        or not record
        or not after
        or after.symlink
        or info.modified ~= after.modified
        or not entry.archive and info.size ~= after.size
      then
        stats.skipped = stats.skipped + 1
        return
      end
      record.stamp = signature
      id, count = store:add(key, record, checkpoint), #record.symbols
      for _, ref in ipairs(record.imports) do
        enqueue(ref.spec, entry)
      end
    end
    old[key] = nil
    stats.files = stats.files + 1
    batch[#batch + 1] = {
      path = path,
      name = entry.name,
      archive = entry.archive,
      spec = entry.spec,
      cached = cached ~= nil,
      id = id,
      count = count,
    }
    visited[path] = batch[#batch]
    if #batch >= 32 or stats.files == 1 then publish() end
  end
  if #queue > 0 then out:push({ phase = "Resolving imports" }) end
  local bytes, files = 0, 0
  for _, request in ipairs(queue) do
    if not checkpoint() then return end
    local first, group = resolver:resolve(request.spec, request.parent, root)
    for _, entry in ipairs(group or { first }) do
      if not checkpoint() then return end
      local previous = visited[entry.path]
      if entry.project then
        stats.modules = stats.modules or {}
        local paths = stats.modules[request.spec] or {}
        paths[entry.path] = true
        stats.modules[request.spec] = paths
      elseif previous then
        -- Several imports can select one file, e.g. two members of a class.
        -- Reuse the scanned record while retaining every public spelling.
        if previous.spec and previous.spec ~= request.spec then
          local aliases = updated[entry.path] or {}
          aliases[request.spec] = true
          updated[entry.path] = aliases
        end
      else
        visited[entry.path] = {}
        local size = entry.info.size
        if size < options.limit and size + bytes <= 16 * 1024 * 1024 then
          bytes, files = bytes + size, files + 1
          entry.spec = request.spec
          scan(entry)
        else
          stats.skipped = stats.skipped + 1
          if size + bytes > 16 * 1024 * 1024 then stats.limited = true end
        end
        if files >= 1024 then
          stats.limited = true
          break
        end
      end
    end
    if files >= 1024 then break end
  end
  if next(updated) then publish() end
  for path, names in pairs(updated) do
    if not checkpoint() then return end
    local entry = visited[path]
    entry.aliases = {}
    for name in pairs(names) do
      entry.aliases[#entry.aliases + 1] = name
    end
    table.sort(entry.aliases)
    batch[#batch + 1] = entry
    if #batch >= 32 then publish() end
  end
  for key in pairs(old) do
    if not checkpoint() then return end
    store:remove(key)
  end
  publish()
end

---Run the project and dependency passes and publish results through the worker
---channel.
---@param options table
---@param out thread.Channel
---@param stop thread.Channel
function Project.scan(options, out, stop)
  local stats = { files = 0, cached = 0, skipped = 0, failed = 0 }
  if options.imports_only then options.changes = {} end
  ---Stop traversal when the editor closes the job.
  local function checkpoint() return not stop:first() end
  local language = options.language
  if options.search and options.roots then
    Languages.worker(language, options.package)
    options.resolver = External.new(options, checkpoint)
  end
  for _, source in ipairs(options.interfaces or {}) do
    if not checkpoint() then return stats end
    if not options.changes then
      local info = stats.interfaces
        or { files = 0, cached = 0, skipped = 0, failed = 0 }
      stats.interfaces = info
      local ok, err =
        pcall(scan_interfaces, source, options, out, info, checkpoint)
      if not ok then info.message = source.root .. " · " .. tostring(err) end
    end
    options.excluded = options.excluded or {}
    options.excluded[source.root] = true
  end
  if options.interfaces and not options.changes then
    -- An open reader may still be missing declarations from later batches.
    out:push({ phase = "Checking files", interfaces_ready = true })
  end
  Languages.worker(language, options.package)
  local revision = Languages.rules(language).revision
  options.ignore = options.ignore or {}
  local stores = {}
  for i, root in ipairs(options.roots or {}) do
    if not checkpoint() then break end
    local changes, dirs = changed_files(root, options.changes)
    local temporary = not options.save and options.scratch[i] or nil
    if not changes or next(changes) then
      local store, message =
        Database.open(root, language, revision, temporary, options.cache)
      if not store and not temporary then
        stats.cache_error, temporary = message, options.scratch[i]
        store, message =
          Database.open(root, language, revision, temporary, options.cache)
      end
      if not store then error(tostring(message) .. " · " .. root, 0) end
      local ok, err = pcall(
        scan_root,
        store,
        root,
        temporary,
        options,
        out,
        stats,
        checkpoint,
        changes,
        dirs
      )
      store:close()
      if not ok then error(tostring(err) .. " · " .. root, 0) end
    end
    if options.resolver then
      stores[#stores + 1] = { root = root, temporary = temporary }
    end
  end
  if options.resolver then
    local external = { files = 0, cached = 0, skipped = 0 }
    stats.external = external
    if options.changes then
      for _, item in ipairs(stores) do
        local conn =
          Database.connect(item.root, false, item.temporary, options.cache)
        if conn then
          for row in
            assert(
              conn:query(
                "SELECT path FROM files WHERE language=?",
                { language }
              )
            )
          do
            if not checkpoint() then break end
            options.resolver:provide(row.path, item.root)
          end
          conn:close()
        end
      end
    end
    for _, item in ipairs(stores) do
      if not checkpoint() then break end
      local store, message = Database.open(
        item.root,
        language,
        revision,
        item.temporary,
        options.cache
      )
      if store then
        local ok, err = pcall(
          scan_imports,
          item.root,
          item.temporary,
          options,
          store,
          out,
          external,
          checkpoint
        )
        store:close()
        if not ok then external.message = tostring(err) end
      else
        external.message = message
      end
    end
    external.probed = options.resolver.probed
    external.limited = external.limited or options.resolver.limited
    external.message = external.message or options.resolver.warning
  end
  return stats
end

return Project
