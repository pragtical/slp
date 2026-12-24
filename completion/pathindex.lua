---Share directory and suffix lookups across file-based completion rules.
---Each source owns its inventory so an include cannot leak into a module list.

local core = require "core"
local common = require "core.common"
local Imports = require "plugins.slp.analysis.imports"
local Languages = require "plugins.slp.protocol.languages"

local PathIndex = {}

---Create an independent inventory of directory buckets and project roots.
function PathIndex.new() return { roots = {}, folders = {} } end

---Store each filename once per directory. All public spellings of the
---directory share that bucket, including paths such as Kit/ and sdk/Kit/.
---Build these links in the workspace's time-sliced publication batches.
---@param bucket table
---@param add? boolean
local function link_directory(bucket, add)
  local groups = bucket.root.groups
  local folder = bucket.folder
  while folder ~= "" do
    local key = folder:sub(1, 1)
    local names = groups[key] or { prefixes = {} }
    local group = names.prefixes[folder] or {}
    group[bucket] = add
    names.prefixes[folder] = next(group) and group or nil
    names.sorted = nil
    groups[key] = next(names.prefixes) and names or nil
    folder = folder:sub(folder:find("/", 1, true) + 1)
  end
end

---Register a directory under the project or interface root that owns it.
---@param index table
---@param path string
---@param dir string
---@param file slp.file
local function directory(index, path, dir, file)
  local key, folder
  if file.interface then
    key, folder = false, file.interface:match("^(.*/)")
  else
    local project = core.current_project(path)
    if not project or not project:path_belongs_to(path) then return end
    key = project.path
    folder = (dir .. PATHSEP):sub(#key + 2):gsub("\\", "/")
  end
  local root = index.roots[key] or { groups = {}, bare = {} }
  index.roots[key] = root
  local bucket = { files = {}, dir = dir, root = root, folder = folder or "" }
  index.folders[dir] = bucket
  link_directory(bucket, true)
  return bucket
end

---Add or remove one filename and invalidate only the affected sorted lists.
---@param index table
---@param path string
---@param file? slp.file
---@param include? boolean
function PathIndex.replace(index, path, file, include)
  if not include and not next(index.folders) then return end
  local dir = common.dirname(path)
  if not dir then return end
  local bucket = index.folders[dir]
  if not bucket and include then bucket = directory(index, path, dir, file) end
  if not bucket then return end
  local leaf = common.basename(path)
  if bucket.files[leaf] == include then return end
  bucket.files[leaf], bucket.sorted = include, nil

  -- Keep bare filename lookups independent of the number of directories.
  -- Counts preserve duplicate names until the last copy disappears.
  local bare = bucket.root.bare
  local key = leaf:sub(1, 1)
  local names = bare[key] or { files = {} }
  local count = (names.files[leaf] or 0) + (include and 1 or -1)
  names.files[leaf], names.sorted = count > 0 and count or nil, nil
  bare[key] = next(names.files) and names or nil
  if not next(bucket.files) then
    link_directory(bucket, nil)
    index.folders[dir] = nil
  end
end

---Return the keys of a filename bucket in lexical order.
---@param map table
local function sorted_keys(map)
  local keys = {}
  for key in pairs(map) do
    keys[#keys + 1] = key
  end
  table.sort(keys)
  return keys
end

---Find the first sorted entry greater than or equal to the prefix.
---@param names table
---@param prefix string
local function lower_bound(names, prefix)
  local lo, hi = 1, #names + 1
  while lo < hi do
    local mid = math.floor((lo + hi) / 2)
    if names[mid] < prefix then
      lo = mid + 1
    else
      hi = mid
    end
  end
  return lo
end

---Collect bounded prefix matches, keeping explicit relative paths inside their
---base.
---@param items table
---@param index table
---@param path string|core.doc
---@param partial string
---@param key? string
---@param rank integer
---@param file? slp.file
---@param kind string
---@param package_dir? string Indexed directory behind the public module prefix
function PathIndex.collect(
  items,
  index,
  path,
  partial,
  key,
  rank,
  file,
  kind,
  package_dir
)
  local root = index.roots[key or false]
  if not root then return end
  local origin = key and common.dirname(path)
  local current = origin and common.basename(path)
  local count = 0
  ---Offer files from a single directory matching the current prefix.
  ---@param bucket table
  ---@param prefix string
  ---@param start string
  ---@param priority? integer
  local function offer(bucket, prefix, start, priority)
    local names = bucket.sorted or sorted_keys(bucket.files)
    bucket.sorted = names
    for i = lower_bound(names, start), #names do
      local leaf = names[i]
      if leaf:sub(1, #start) ~= start then break end
      local name = prefix .. leaf
      local same_file = leaf == current
        and (not bucket.dir or bucket.dir == origin)
      if not same_file and not items[name] then
        items[name] = { tag = { kind = kind }, desc = name, rank = priority }
        count = count + 1
        if count >= 100 then return true end
      end
    end
  end
  ---Look up a directory prefix across all matching search roots.
  ---@param prefix string
  ---@param start string
  ---@param priority integer
  local function group(prefix, start, priority)
    local names = root.groups[prefix:sub(1, 1)]
    if not names then return end
    for bucket in pairs(names.prefixes[prefix] or {}) do
      if offer(bucket, prefix, start, priority) then return true end
    end
  end

  -- An explicit relative prefix bypasses all suffix aliases. Match only
  -- actual subdirectories of the indicated base within this project.
  if partial:match("^%.%.?/") then
    if not origin then return end
    local base, offset = origin, 1
    while true do
      local step = partial:match("^%.%.?/", offset)
      if not step then break end
      if step == "../" then
        if base == key then return end
        base = common.dirname(base)
        if not base then return end
      end
      offset = offset + #step
    end
    local lead = partial:sub(1, offset - 1)
    for dir, bucket in pairs(index.folders) do
      if
        bucket.root == root and common.path_belongs_to(dir .. PATHSEP, base)
      then
        local prefix = lead .. (dir .. PATHSEP):sub(#base + 2):gsub("\\", "/")
        local size = math.min(#prefix, #partial)
        if
          prefix:sub(1, size) == partial:sub(1, size)
          and offer(bucket, prefix, partial:sub(#prefix + 1), rank)
        then
          return
        end
      end
    end
    return
  end

  local folder = partial:match("^.*/") or ""
  if folder ~= "" then
    local start = partial:sub(#folder + 1)
    if group(folder, start, rank + 10) then return end
    local bucket = package_dir and index.folders[package_dir]
    if
      bucket
      and bucket.root == root
      and offer(bucket, folder, start, rank)
    then
      return
    end
  elseif origin and index.folders[origin] then
    if offer(index.folders[origin], "", partial, rank + 10) then return end
  end
  if partial == "" then
    local seen = {}
    for _, ref in ipairs(file and file.imports or {}) do
      local prefix = ref.spec:gsub("\\", "/"):match("^.*/")
      if prefix and not seen[prefix] then
        seen[prefix] = true
        if group(prefix, "", rank) then return end
      end
    end
    if not key then
      for _, bucket in pairs(root.bare) do
        if offer(bucket, "", "", rank) then return end
      end
    end
    return
  end

  local initial = partial:sub(1, 1)
  local directories = root.groups[initial]
  if directories then
    local prefixes = directories.sorted or sorted_keys(directories.prefixes)
    directories.sorted = prefixes
    for i = lower_bound(prefixes, partial), #prefixes do
      local prefix = prefixes[i]
      if prefix:sub(1, #partial) ~= partial then break end
      if prefix ~= folder and group(prefix, "", rank) then return end
    end
  end
  local bare = root.bare[initial]
  if folder == "" and bare then offer(bare, "", partial, key and 80 or rank) end
end

---Combine current imports and indexed modules using the package's separator
---and entry points.
---@param items table
---@param index slp.index
---@param path string|core.doc
---@param line integer
---@param partial string
---@param paths table
---@param rules table
function PathIndex.complete_modules(
  items,
  index,
  path,
  line,
  partial,
  paths,
  rules
)
  if type(path) ~= "string" or partial:find("^%.%.?/") then return end
  local file = index.files[path]
  local project = core.find_project(path)
  local separator = paths.separator
  local count = 0
  ---Keep the highest ranked source for a public module spelling.
  ---@param name string
  ---@param source string
  ---@param rank integer
  local function offer(name, source, rank)
    if name:sub(1, #partial) ~= partial then return end
    if not items[name] or items[name].rank < rank then
      items[name] = { tag = { kind = "module" }, desc = source, rank = rank }
      count = count + 1
    end
  end

  -- An existing import is useful even before its target has been indexed.
  for i, ref in ipairs(file and file.imports or {}) do
    if i > 100 then break end
    if
      ref.line ~= line
      and not ref.spec:find("['\"%c]")
      and paths.module_reference(ref)
    then
      offer(ref.spec, "Imported in this document.", 60)
    end
  end
  if not project or partial == "" then return end
  local prefix = paths.directory .. partial:sub(#paths.prefix + 1)
  local root, alias = Imports.package_root(index, path, prefix)
  local package_dir
  if root and #paths.directory > #alias then
    package_dir = root .. paths.directory:sub(#alias + 1, -2):gsub("/", PATHSEP)
  end
  local matches = {}
  PathIndex.collect(
    matches,
    index.module_files,
    path,
    prefix,
    project.path,
    130,
    file,
    "module",
    package_dir
  )
  for spelling, item in pairs(matches) do
    local folder, leaf = spelling:match("^(.-)([^/]+)$")
    local stem = leaf and paths.format(leaf, false)
    if stem then
      for part in folder:gmatch("[^/]+/") do
        if not paths.format(part, true) then
          stem = nil
          break
        end
      end
    end
    if stem then
      local name = (folder .. stem):gsub("/", separator)
      local entries = rules.directory_modules
      if folder ~= "" and entries and (entries == true or entries[stem]) then
        offer(folder:sub(1, -2):gsub("/", separator), spelling, 270)
      end
      if count < 100 then offer(name, spelling, item.rank) end
    end
  end
end

---Update the header inventory according to the owning language's extensions.
---@param index table
---@param path string|core.doc
---@param file? slp.file
function PathIndex.replace_header(index, path, file)
  if type(path) ~= "string" then return end
  local extensions = file
    and (not file.library or file.interface and not file.annotated)
    and Languages.rules_for(file.language).header_extensions
  local ext = extensions and path:match("%.([^./\\]+)$")
  local header = ext and extensions[ext:lower()] or nil
  PathIndex.replace(index.headers, path, file, header)
end

---Collect header names from one project or library inventory.
---@param items table
---@param index slp.index
---@param path string|core.doc
---@param partial string
---@param key? string
---@param rank integer
local function collect_headers(items, index, path, partial, key, rank)
  PathIndex.collect(
    items,
    index.headers,
    path,
    partial,
    key,
    rank,
    index.files[path],
    "header"
  )
end

---Merge project, installed and bundled headers in the user's separator style.
---@param index slp.index
---@param db? table
---@param path string|core.doc
---@param partial string
function PathIndex.complete_headers(index, db, path, partial)
  local items = {}
  local backslash = partial:find("\\", 1, true)
  if backslash then partial = partial:gsub("\\", "/") end
  local project = type(path) == "string" and core.current_project(path)
  if project then
    collect_headers(items, index, path, partial, project.path, 150)
  end
  if db then
    collect_headers(items, db.index, path, partial, nil, 120)
    for name, item in pairs(db.headers) do
      if
        name:sub(1, #partial) == partial
        and (not items[name] or items[name].rank < 100)
      then
        items[name] = { tag = item.tag, desc = item.desc }
      end
    end
    for name in pairs(db.index.interface_modules) do
      if not items[name] and name:sub(1, #partial) == partial then
        items[name] = { tag = { kind = "header" }, desc = name }
      end
    end
  end
  if not backslash then return items end
  local windows = {}
  for name, item in pairs(items) do
    windows[name:gsub("/", "\\")] = item
  end
  return windows
end

return PathIndex
