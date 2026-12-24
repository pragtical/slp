---Import search runs on the indexing worker. A spelling supplied by a source
---file can select a relative file, never a search root or a program.

local common = require "core.common"
local Languages = require "plugins.slp.protocol.languages"
local Search = require "plugins.slp.libraries.importsearch"

---Bounded access to a directory on the import worker. Paths passed to
---these functions are relative to that directory.
---@class slp.location
---@field add fun(path:string, map?:function, pattern?:string, suffix?:string)
---@field archive fun(path:string, accept:function, strip?:function|string)
---@field dirs fun(path?:string):string[]
---@field files fun(pattern:string):string[]
---@field relative fun(path:string):string?
---@field read fun(path:string):string?

---Context supplied to a package's dependency discovery callback.
---@class slp.package_root : slp.location
---@field at fun(path:string):slp.location?
---@field cache fun(path:string, map?:function, pattern?:string, suffix?:string)
---@field home? string
---@field getenv fun(name:string):string?
---@field platform string

---@class slp.external
---@field options table
---@field language string
---@field rule table
---@field checkpoint? function
---@field projects table
---@field roots? table
---@field checks integer
---@field directories table
---@field known table
---@field probed? table|boolean
---@field limited? boolean
---@field warning? string
---@field packages table
local External = {}
External.__index = External

---Return the separate database key used for this language's installed files.
---@param language string
function External.key(language) return language .. "/imports" end

---Collect the language's configured environment search paths.
---@param language string
local function environment(language)
  local package = Languages.settings(language).rule
  if package then return os.getenv("SLP_" .. package:upper() .. "_PATH") end
end

---Check whether installed import lookup is enabled for this language.
---@param options table
---@param language string
function External.enabled(options, language)
  if options.external_imports == false then return end
  local rule = Languages.rules_for(language).import_search
  local paths = (options.import_paths or {})[language]
  local tool = (options.import_tools or {})[language]
  return type(paths) == "table" and paths[1] ~= nil
    or environment(language)
    or rule
      and (rule.roots or rule.packages or type(tool) == "string" and rule.probe)
end

---Prepare serializable search settings and known providers for the worker.
---@param options table
---@param language string
---@param catalog table
---@param incremental? boolean
function External.options(options, language, catalog, incremental)
  if not External.enabled(options, language) then return end
  local paths, tool = {}, (options.import_tools or {})[language]
  local configured = (options.import_paths or {})[language]
  if type(configured) == "table" then
    for _, path in ipairs(configured) do
      if type(path) == "string" then paths[#paths + 1] = path end
    end
  end
  local provided = {}
  for name in pairs(catalog.headers) do
    provided[name] = "bundled"
  end
  -- Full passes collect these names while scanning the interfaces.
  if incremental then
    for _, file in pairs(catalog.index.files) do
      if file.interface and not file.external then
        ---Remember which source already provides this import.
        ---@param name string
        local function remember(name)
          if name and provided[name] ~= "user" then
            provided[name] = file.user and "user" or "bundled"
          end
        end
        if not file.annotated then remember(file.interface) end
        remember(file.import_name)
        for _, alias in ipairs(file.import_aliases or {}) do
          remember(alias)
        end
      end
    end
  end
  return {
    paths = next(paths) and paths,
    tool = type(tool) == "string" and tool or nil,
    provided = next(provided) and provided,
    platform = PLATFORM,
  }
end

---Recognize an absolute path for the supported host conventions.
---@param path string
local function absolute(path)
  if type(path) ~= "string" or path:find("%c") then return end
  if PATHSEP == "\\" then
    path = path:gsub("/", "\\")
    if not path:match("^%a:\\") then return end
  end
  if not common.is_absolute_path(path) then return end
  local ok, normalized = pcall(common.normalize_path, path)
  if ok and normalized:sub(-1) ~= PATHSEP then return normalized end
end

---A probe is opt-in. Use only a configured absolute executable and fixed
---arguments from the installed rules. Never pass a project path or import.
---@param spec table
---@param tool string
---@param projects table
---@param checkpoint function
---@param platform string
local function probe(spec, tool, projects, checkpoint, platform)
  local path = absolute(tool)
  if not path then return nil, "Import tool needs an absolute path" end
  local real = system.absolute_path(path)
  if not real then return nil, "Import tool unavailable" end
  for _, root in ipairs(projects) do
    local base = system.absolute_path(root) or root
    if
      common.path_belongs_to(path, root) or common.path_belongs_to(real, base)
    then
      return nil, "Import tool cannot be inside the project"
    end
  end
  local process = require "process"
  local args = { path }
  for _, value in ipairs(spec.args) do
    args[#args + 1] = value
  end
  local child, err = process.start(args, {
    cwd = common.dirname(path),
    stdin = process.REDIRECT_DISCARD,
    stderr = process.REDIRECT_STDOUT,
    env = common.merge({ LC_ALL = "C" }, spec.env or {}),
  })
  if not child then return nil, err end
  local deadline = system.get_time() + 3
  local chunks, size = {}, 0
  while checkpoint() and system.get_time() < deadline and size < 131072 do
    local data = child:read_stdout(8192)
    if data and #data > 0 then
      chunks[#chunks + 1] = data
      size = size + #data
    elseif not child:running() then
      if child:returncode() ~= 0 then return nil, "Import probe failed" end
      return spec.parse(table.concat(chunks), platform)
    else
      system.sleep(0.005)
    end
  end
  if child:running() then child:kill() end
  return nil, "Import probe exceeded its time or output limit"
end

---Create a resolver with per-job caches and a cancellation checkpoint.
---@param options table
---@param checkpoint? function
function External.new(options, checkpoint)
  local search = options.search
  local self = setmetatable({
    language = options.language,
    options = search,
    projects = options.roots,
    rule = Languages.rules(options.language).import_search or {},
    checkpoint = checkpoint,
    known = {},
    packages = {},
    directories = {},
    checks = 0,
  }, External)
  for name, origin in pairs(search.provided or {}) do
    self:provide(name, origin)
  end
  return self
end

---Index a known path by its final component for suffix lookup.
---@param self slp.external
---@param path string
---@param origin? string
local function provide(self, path, origin)
  path = path:gsub("\\", "/")
  local leaf = path:match("[^/]+$")
  if not leaf then return end
  local bucket = self.known[leaf] or {}
  bucket["/" .. path] = origin or true
  self.known[leaf] = bucket
end

---Register a source and its directory alias unless the package prefers an
---installed copy.
---@param path string
---@param origin? string
function External:provide(path, origin)
  local prefer = self.rule.prefer_installed
  if origin == "bundled" and (prefer == true or prefer and prefer(path)) then
    return
  end
  provide(self, path, origin)
  if self.rule.member then
    local folder, name = path:gsub("\\", "/"):match("^(.+)/([^/]+)$")
    if folder and self.rule.member(name) then provide(self, folder) end
  end
end

---Check whether a known source already satisfies the requested suffix.
---@param self slp.external
---@param candidate string
local function supplied(self, candidate)
  local suffix = "/" .. candidate
  for path in pairs(self.known[candidate:match("[^/]+$")] or {}) do
    if path:sub(-#suffix) == suffix then return true end
  end
end

---Only enumerate immediate subdirectories. Keep exact roots ahead of
---guesses and cache negative component lookups for repeated prefixes.
---@param self slp.external
---@param dir string
local function children(self, dir)
  if self.checks > 65536 or not self.checkpoint() then return {} end
  if not self.children then self.children = {} end
  if self.children[dir] then return self.children[dir] end
  local folders = {}
  local entries = system.list_dir(dir) or {}
  table.sort(entries)
  for i, entry in ipairs(entries) do
    if not self.checkpoint() then break end
    self.checks = self.checks + 1
    if #folders >= 1024 or i > 4096 or self.checks > 65536 then
      self.limited = true
      break
    end
    if entry:sub(1, 1) ~= "." then
      local path = dir .. PATHSEP .. entry
      local info = system.get_file_info(path)
      if info and info.type == "dir" and not info.symlink then
        folders[#folders + 1] = path
      end
    end
  end
  self.children[dir] = folders
  return folders
end

---Collect search roots in precedence order and reuse them for subsequent
---imports.
---@param self slp.external
local function roots(self)
  local options, rule = self.options, self.rule
  local paths, seen = {}, {}
  ---Add a distinct absolute search root within the configured bound.
  ---@param value string
  local function add(value)
    local path = absolute(value)
    if not path or seen[path] then return end
    if #paths >= 64 then
      self.limited = true
      return
    end
    seen[path] = true
    path = system.absolute_path(path)
    if not path then return end
    local info = system.get_file_info(path)
    if info and info.type == "dir" and not info.symlink then
      paths[#paths + 1] = path
    end
  end
  for _, path in ipairs(options.paths or {}) do
    add(path)
  end
  if options.tool and rule.probe then
    local found = options.probed
    if found == nil then
      local ok, result, err = pcall(
        probe,
        rule.probe,
        options.tool,
        self.projects,
        self.checkpoint,
        options.platform
      )
      if not ok or not result then
        self.warning = tostring(ok and err or result)
      end
      found = ok and type(result) == "table" and next(result) and result
        or false
      self.probed = found
    end
    for _, path in ipairs(found or {}) do
      add(path)
    end
  end
  Search.paths(environment(self.language), options.platform, add)
  ---Only trusted package rules can select a versioned root. Source text
  ---never supplies the parent directory, the filter or the suffix.
  ---@param value string
  ---@param pattern string
  ---@param suffix string
  local function variants(value, pattern, suffix)
    local dir = absolute(value)
    if not dir then return end
    local dirs = children(self, dir)
    for i = #dirs, 1, -1 do
      local leaf = common.basename(dirs[i])
      if leaf:match(pattern) then add(dirs[i] .. (suffix or "")) end
    end
  end
  if rule.roots then rule.roots(add, options.platform, os.getenv, variants) end
  self.roots = paths
  return paths
end

---Validate a relative lookup name before reading source or package metadata.
---@param name string
---@param metadata? boolean
local function valid(name, metadata)
  if
    type(name) ~= "string"
    or #name == 0
    or #name > 512
    or name:find("[:%c\\]")
  then
    return false
  end
  if
    name:sub(1, 1) == "/"
    or name:sub(-1) == "/"
    or name:find("//", 1, true)
  then
    return false
  end
  for part in name:gmatch("[^/]+") do
    if part:sub(1, 1) == "." and not (metadata and part:match("^%.[%w_-]")) then
      return false
    end
    if PATHSEP == "\\" and part:find("[. ]$") then return false end
  end
  return true
end

---Find a file or directory below one validated search root.
---@param self slp.external
---@param root string
---@param name string
---@param directory? boolean
local function lookup(self, root, name, directory)
  local path = root
  for part in name:gmatch("[^/]+") do
    path = path .. PATHSEP .. part
    local dir = self.directories[path]
    if dir == nil then
      self.checks = self.checks + 1
      if self.checks > 65536 then
        self.limited = true
        return
      end
      local info = system.get_file_info(path)
      if info and not info.symlink and info.type == "file" then
        if
          not directory
          and path == root .. PATHSEP .. name:gsub("/", PATHSEP)
          and system.absolute_path(path) == path
        then
          return { path = path, root = root, name = name, info = info }
        end
        return
      end
      dir = info and not info.symlink and info.type == "dir" or false
      self.directories[path] = dir
    end
    if not dir then return end
  end
  if directory and system.absolute_path(path) == path then return path end
end

---Package directories contribute all immediate source files, in stable order.
---@param self slp.external
---@param root string
---@param folder string
local function members(self, root, folder)
  local path = lookup(self, root, folder, true)
  if not path then return end
  local names = system.list_dir(path) or {}
  table.sort(names)
  local results, interfaces = {}, {}
  for i, name in ipairs(names) do
    if not self.checkpoint() then return end
    if i > 4096 or #results >= 256 or self.checks > 65536 then
      self.limited = true
      break
    end
    if valid(name) and self.rule.member(name) then
      local file = lookup(self, root, folder .. "/" .. name)
      if file then
        results[#results + 1] = file
        if self.rule.interface and self.rule.interface(name) then
          interfaces[#interfaces + 1] = file
        end
      end
    end
  end
  if #interfaces > 0 then return interfaces end
  if #results > 0 then return results end
end

---Resolve explicit relative imports only inside the already selected root.
---@param parent table
---@param spec string
local function relative(parent, spec)
  local folder = parent.name:match("^(.*)/") or ""
  while spec:match("^%.%.?/") do
    if spec:sub(1, 3) == "../" then
      if folder == "" then return end
      folder = folder:match("^(.*)/") or ""
    end
    spec = spec:gsub("^%.%.?/", "", 1)
  end
  if not valid(spec) then return end
  return folder ~= "" and folder .. "/" .. spec or spec
end

---Package manifests are data. Only allow small, regular files below the
---current search root, with the same component checks as source files.
---@param self slp.external
---@param root string
---@param name string
---@param limit? integer
---@param metadata? boolean
local function manifest(self, root, name, limit, metadata)
  limit = limit or 65536
  if not valid(name, metadata) or not self.checkpoint() then return end
  local entry = lookup(self, root, name)
  if not entry or entry.info.size > limit then return end
  self.metadata_bytes = (self.metadata_bytes or 0) + entry.info.size
  if self.metadata_bytes > 16 * 1024 * 1024 then
    self.limited = true
    return
  end
  local file = io.open(entry.path, "rb")
  if not file then return end
  local data = file:read(entry.info.size + 1)
  file:close()
  if data and #data == entry.info.size then return data end
end

---A package callback can inspect metadata and select files within this
---directory. Never join an unverified manifest path onto an absolute root.
---@param self slp.external
---@param root string
---@param register function
local function location(self, root, register)
  ---Resolve a validated directory below the package root.
  ---@param name? string
  local function directory(name)
    if not name or name == "" then return root end
    if valid(name, true) then return lookup(self, root, name, true) end
  end
  ---Register a source directory or expand a bounded set of child directories.
  ---@param name string
  ---@param map? function
  ---@param pattern? string
  ---@param suffix? string
  local function add(name, map, pattern, suffix)
    local path = directory(name)
    if not path then return end
    if not pattern then return register(path, map) end
    for _, child in ipairs(children(self, path)) do
      if common.basename(child):match(pattern) then
        if not suffix then
          register(child, map)
        elseif valid(suffix) then
          register(lookup(self, child, suffix, true), map)
        end
      end
    end
  end
  ---List eligible child directories relative to this package.
  ---@param name string
  local function dirs(name)
    local path, result = directory(name), {}
    if path then
      for _, child in ipairs(children(self, path)) do
        result[#result + 1] = common.basename(child)
      end
    end
    return result
  end
  ---List matching files from the package root in stable order.
  ---@param pattern string
  local function files(pattern)
    local result = {}
    local entries = system.list_dir(root) or {}
    table.sort(entries)
    for i, name in ipairs(entries) do
      if not self.checkpoint() then break end
      if i > 4096 or #result >= 64 then
        self.limited = true
        break
      end
      if name:match(pattern) and valid(name) and lookup(self, root, name) then
        result[#result + 1] = name
      end
    end
    return result
  end
  ---Validate a package-relative path before reading it.
  ---@param path string
  local function relative_path(path)
    local prefix = root:gsub("\\", "/") .. "/"
    if path:sub(1, #prefix) ~= prefix then return end
    local local_name = path:sub(#prefix + 1)
    if valid(local_name, true) then return local_name end
  end
  ---Register matching source members of a package archive.
  ---@param name string
  ---@param accept function
  ---@param strip? string|function
  local function archive(name, accept, strip)
    if not valid(name) then return end
    local source = lookup(self, root, name)
    if source then
      source.accept, source.strip = accept, strip
      register(root, nil, source)
    end
  end
  return {
    archive = archive,
    add = add,
    dirs = dirs,
    files = files,
    relative = relative_path,
    ---Read a bounded manifest under this root.
    ---@param name string
    read = function(name) return manifest(self, root, name, 2097152, true) end,
  }
end

---Keep mappings per project, even when a worker indexes several roots.
---@param self slp.external
---@param project string
local function packages(self, project)
  if self.packages[project] then return self.packages[project] end
  local paths = {}
  self.packages[project] = paths
  ---Keep each candidate root with its import map and optional archive.
  ---@param root string
  ---@param map? table|function
  ---@param archive? table
  local function register(root, map, archive)
    if not root then return end
    if #paths >= 128 then
      self.limited = true
      return
    end
    paths[#paths + 1] = { root = root, map = map, archive = archive }
  end
  ---Inspect an absolute package location without following a link.
  ---@param path? string
  local function at(path)
    local dir = absolute(path)
    if not dir or system.absolute_path(dir) ~= dir then return end
    local info = system.get_file_info(dir)
    if not info or info.type ~= "dir" or info.symlink then return end
    return location(self, dir, register)
  end
  local context = location(self, project, register)
  context.at = at
  ---Register searchable paths relative to an installed package cache.
  ---@param path string
  ---@param map? function
  ---@param pattern? string
  ---@param suffix? string
  context.cache = function(path, map, pattern, suffix)
    local cache = at(path)
    if cache then cache.add("", map, pattern, suffix) end
  end
  context.getenv = os.getenv
  context.platform = self.options.platform
  context.home =
    os.getenv(context.platform == "Windows" and "USERPROFILE" or "HOME")
  self.rule.packages(context)
  return paths
end

---Archives are indexed lazily, once per worker. Match virtual members with
---the same candidate and directory rules as ordinary installed sources.
---@param self slp.external
---@param source table
---@param files table
---@param folders table
local function archived(self, source, files, folders)
  if not source.entries then
    ---Check whether a member is eligible for source lookup.
    ---@param name string
    local function accept(name)
      if not valid(name) or not source.accept(name) then return false end
      self.archive_count = (self.archive_count or 0) + 1
      if self.archive_count > 32768 then
        self.limited = true
        return false
      end
      return true
    end
    local entries = require("plugins.slp.libraries.archive").list(
      source,
      self.checkpoint,
      accept
    ) or {}
    local by_name, groups = {}, {}
    for name, member in pairs(entries) do
      if not self.checkpoint() then return end
      local key = source.strip and source.strip(name) or name
      member.path = source.path
      by_name[key] = member
      local folder = key:match("^(.*)/")
      if folder then
        local group = groups[folder] or {}
        group[#group + 1] = key
        groups[folder] = group
      end
    end
    source.entries, source.groups = by_name, groups
  end
  ---Create the descriptor for a named source in the archive.
  ---@param key string
  local function entry(key)
    local member = source.entries[key]
    if member then
      return {
        path = source.path .. "!" .. PATHSEP .. member.name:gsub("/", PATHSEP),
        root = source.path,
        name = key,
        archive = member,
        info = { size = member.size, modified = source.info.modified },
      }
    end
  end
  for _, name in ipairs(files or {}) do
    local found = entry(name)
    if found then return found end
  end
  for _, dir in ipairs(folders or {}) do
    local names = source.groups[dir]
    if names and self.rule.member then
      table.sort(names)
      local group = {}
      for _, name in ipairs(names) do
        if self.rule.member(name) then group[#group + 1] = entry(name) end
        if #group >= 256 then
          self.limited = true
          break
        end
      end
      if #group > 0 then return group[1], group end
    end
  end
end

---Resolve one import against its parent directory, project packages and
---installed roots.
---@param spec string
---@param parent? table
---@param project? string
function External:resolve(spec, parent, project)
  if type(spec) ~= "string" or #spec == 0 or #spec > 512 or spec:find("%c") then
    return
  end
  spec = spec:gsub("\\", "/")
  local rule = self.rule
  local explicit = parent and rule.relative and spec:match("^%.%.?/")
  if explicit then
    spec = relative(parent, spec)
    if not spec then return end
  end
  local provided = not explicit and supplied(self, spec)
  local files, folders = { spec }
  if rule.candidates then
    files, folders = rule.candidates(spec)
  end
  files, folders = files or {}, folders or {}
  if not (files[1] or folders[1]) then return end
  for _, list in ipairs { files, folders } do
    for _, name in ipairs(list) do
      if not valid(name) then return end
      provided = provided or not explicit and supplied(self, name)
    end
  end

  ---Look for this import under one mapped source root.
  ---@param root string
  ---@param prefix? string
  ---@param map? function
  local function find(root, prefix, map)
    prefix = prefix or ""
    local targets, dirs = files, folders
    if map then
      targets, dirs = map(spec, files, folders)
    elseif rule.entry then
      local targets = rule.entry(
        spec,
        function(name) return manifest(self, root, prefix .. name) end
      )
      for _, name in ipairs(targets or {}) do
        if valid(name) then
          local found = lookup(self, root, prefix .. name)
          if found then return found end
        end
      end
    end
    for _, name in ipairs(targets or {}) do
      if valid(name) then
        local found = lookup(self, root, prefix .. name)
        if found then return found end
      end
    end
    for _, name in ipairs(dirs or {}) do
      if valid(name) and rule.member then
        local group = members(self, root, prefix .. name)
        if group then return group[1], group end
      end
    end
  end
  if explicit then
    if parent.archive then return end
    return find(parent.root)
  end
  if parent and not parent.archive and rule.relative and not provided then
    local folder = parent.name:match("^(.*/)")
    if folder then
      local found, group = find(parent.root, folder)
      if found then return found, group end
    end
  end
  if project and rule.packages then
    for _, package in ipairs(packages(self, project)) do
      if not self.checkpoint() or self.checks > 65536 then return end
      local found, group
      if package.archive then
        if not provided then
          found, group = archived(self, package.archive, files, folders)
        end
      else
        found, group = find(package.root, nil, package.map)
      end
      if found then
        -- Project walks can already cover a dependency. Link the public
        -- spelling to that source instead of indexing a second copy.
        local indexed = false
        for _, entry in ipairs(group or { found }) do
          if common.path_belongs_to(entry.path, project) then
            local name = entry.path:sub(#project + 2):gsub("\\", "/")
            local bucket = self.known[common.basename(entry.path)]
            if bucket and bucket["/" .. name] == project then
              entry.project, indexed = true, true
            end
          end
        end
        if not provided or indexed then return found, group end
      end
    end
  end
  if provided then return end
  for _, root in ipairs(self.roots or roots(self)) do
    if not self.checkpoint() or self.checks > 65536 then return end
    local found, group = find(root)
    if found then return found, group end
  end
  if rule.children then
    for _, root in ipairs(self.roots) do
      for _, child in ipairs(children(self, root)) do
        if self.checks > 65536 or not self.checkpoint() then return end
        local found, group = find(child)
        if found then return found, group end
      end
    end
  end
end

return External
