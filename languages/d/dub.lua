---Resolve D import paths from locally installed DUB packages.

local Search = require "plugins.slp.libraries.importsearch"

---@param project slp.package_root
return function(project)
  local versions = Search.json(project.read("dub.selections.json")).versions
  if type(versions) ~= "table" then return end
  local dirs = {}
  for name, version in pairs(versions) do
    if
      type(name) == "string"
      and name:match("^[%w_-]+$")
      and type(version) == "string"
      and version:match("^%d[%w.+-]*$")
    then
      local folder = name .. "-" .. version
      dirs[#dirs + 1] = name .. "/" .. version .. "/" .. name
      dirs[#dirs + 1] = folder .. "/" .. name
      dirs[#dirs + 1] = folder
    end
  end
  table.sort(dirs)
  ---Register package source roots relative to the DUB installation.
  ---@param root slp.location
  ---@param path string
  local function packages(root, path)
    for _, dir in ipairs(dirs) do
      local base = path .. "/" .. dir
      root.add(base .. "/source")
      root.add(base .. "/src")
    end
  end
  packages(project, ".dub/packages")
  local cache = project.at(
    project.getenv("DUB_HOME") or project.home and project.home .. "/.dub"
  )
  if cache then packages(cache, "packages") end
end
