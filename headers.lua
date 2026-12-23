local core = require "core"
local common = require "core.common"
local Languages = require "plugins.slp.languages"

local Headers = {}

-- Store each filename once per directory. All public spellings of the
-- directory share that bucket, including paths such as Kit/ and sdk/Kit/.
-- Build these links in the workspace's time-sliced publication batches.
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
  local root = index.header_roots[key] or { groups = {}, bare = {} }
  index.header_roots[key] = root
  local bucket = { files = {}, dir = dir, root = root, folder = folder or "" }
  index.headers[dir] = bucket
  link_directory(bucket, true)
  return bucket
end

function Headers.replace(index, path, file)
  if type(path) ~= "string" then return end
  local extensions = file
    and (not file.library or file.interface and not file.annotated)
    and Languages.rules_for(file.language).header_extensions
  if not extensions and not next(index.headers) then return end
  local ext = extensions and path:match("%.([^./\\]+)$")
  local header = ext and extensions[ext:lower()] or nil
  local dir = common.dirname(path)
  if not dir then return end
  local bucket = index.headers[dir]
  if not bucket and header then bucket = directory(index, path, dir, file) end
  if not bucket then return end
  local leaf = common.basename(path)
  if bucket.files[leaf] == header then return end
  bucket.files[leaf], bucket.sorted = header, nil

  -- Keep bare filename lookups independent of the number of directories.
  -- Counts preserve duplicate names until the last copy disappears.
  local bare = bucket.root.bare
  local key = leaf:sub(1, 1)
  local names = bare[key] or { files = {} }
  local count = (names.files[leaf] or 0) + (header and 1 or -1)
  names.files[leaf], names.sorted = count > 0 and count or nil, nil
  bare[key] = next(names.files) and names or nil
  if not next(bucket.files) then
    link_directory(bucket, nil)
    index.headers[dir] = nil
  end
end

local function sorted_keys(map)
  local keys = {}
  for key in pairs(map) do
    keys[#keys + 1] = key
  end
  table.sort(keys)
  return keys
end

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

local function collect(items, index, path, partial, key, rank)
  local root = index.header_roots[key or false]
  if not root then return end
  local origin = key and common.dirname(path)
  local current = origin and common.basename(path)
  local count = 0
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
        items[name] =
          { tag = { kind = "header" }, desc = name, rank = priority }
        count = count + 1
        if count >= 100 then return true end
      end
    end
  end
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
    for dir, bucket in pairs(index.headers) do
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
    if group(folder, partial:sub(#folder + 1), rank + 10) then return end
  elseif origin and index.headers[origin] then
    if offer(index.headers[origin], "", partial, rank + 10) then return end
  end
  if partial == "" then
    local file = index.files[path]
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

function Headers.complete(index, db, path, partial)
  local items = {}
  local backslash = partial:find("\\", 1, true)
  if backslash then partial = partial:gsub("\\", "/") end
  local project = type(path) == "string" and core.current_project(path)
  if project then collect(items, index, path, partial, project.path, 150) end
  if db then
    collect(items, db.index, path, partial, nil, 120)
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

return Headers
