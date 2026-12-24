---Translate Elm packages and module names into candidate source paths.

local Search = require "plugins.slp.libraries.importsearch"

---@param project slp.package_root
return function(project)
  local config = Search.json(project.read("elm.json"))
  local deps = config.dependencies
  if type(deps) ~= "table" then return end
  local home = project.getenv("ELM_HOME")
  if not home and project.platform == "Windows" then
    local app = project.getenv("APPDATA")
    if app then home = app .. "/elm" end
  elseif not home and project.home then
    home = project.home .. "/.elm"
  end
  local cache = project.at(home)
  local compiler = config["elm-version"]
  if
    not cache
    or type(compiler) ~= "string"
    or not compiler:match("^%d+%.%d+%.%d+$")
  then
    return
  end
  for _, scope in ipairs { "direct", "indirect" } do
    local packages = deps[scope]
    if type(packages) == "table" then
      local paths = {}
      for name, version in pairs(packages) do
        if
          type(name) == "string"
          and name:match("^[%w-]+/[%w-]+$")
          and type(version) == "string"
          and version:match("^%d+%.%d+%.%d+$")
        then
          paths[#paths + 1] = compiler
            .. "/packages/"
            .. name
            .. "/"
            .. version
            .. "/src"
        end
      end
      table.sort(paths)
      for _, path in ipairs(paths) do
        cache.add(path)
      end
    end
  end
end
