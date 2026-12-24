---Map Dart package URIs to sources using local package metadata.

local Search = require "plugins.slp.libraries.importsearch"

---Pub writes file: URIs for cached packages and paths relative to .dart_tool
---for local ones. A URI can select a subtree of a known root only.
---@param uri string
local function folder(uri)
  local value = uri:gsub(
    "%%(%x%x)",
    function(code) return string.char(tonumber(code, 16)) end
  )
  return (value:gsub("/+$", ""))
end

---@param project slp.package_root
return function(project)
  local cache = project.getenv("PUB_CACHE")
  if not cache then
    if project.platform == "Windows" then
      local app = project.getenv("LOCALAPPDATA")
      if app then cache = app .. "/Pub/Cache" end
    elseif project.home then
      cache = project.home .. "/.pub-cache"
    end
  end
  local pub = project.at(cache)
  local packages =
    Search.json(project.read(".dart_tool/package_config.json")).packages
  if type(packages) ~= "table" then return end
  local local_paths, hosted = {}, {}
  for _, item in ipairs(packages) do
    if
      type(item) == "table"
      and type(item.name) == "string"
      and type(item.rootUri) == "string"
    then
      local path = folder(item.rootUri)
      local subdir = type(item.packageUri) == "string"
          and folder(item.packageUri)
        or ""
      local file = path:match("^file://(/.*)")
      if file and project.platform == "Windows" then
        file = file:gsub("^/(%a:)", "%1")
      end
      local target = local_paths
      if file then
        path = project.relative(file)
        if not path and pub then
          path, target = pub.relative(file), hosted
        end
      elseif path == ".." then
        path = ""
      elseif path:match("^%.%./") then
        path = path:sub(4)
      else
        path = nil
      end
      if path then
        if subdir ~= "" then
          path = (path ~= "" and path .. "/" or "") .. subdir
        end
        target[item.name] = path
      end
    end
  end
  ---Resolve package names using the local URI mapping.
  ---@param paths table
  local function mapper(paths)
    ---@param spec string
    return function(spec)
      local name, file = spec:match("^package:([%w_]+)/(.+%.dart)$")
      if paths[name] then return { paths[name] .. "/" .. file } end
    end
  end
  if next(local_paths) then project.add("", mapper(local_paths)) end
  if next(hosted) then pub.add("", mapper(hosted)) end
end
