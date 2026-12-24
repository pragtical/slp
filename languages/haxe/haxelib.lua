---Find Haxe library source roots using local installation metadata.

local Search = require "plugins.slp.libraries.importsearch"

---Use only the selected revision. A .dev file may point anywhere and is
---intentionally left to the user's configured import paths.
---@param base slp.location
---@param path string
local function repository(base, path)
  for _, name in ipairs(base.dirs(path)) do
    local root = path == "" and name or path .. "/" .. name
    local current = base.read(root .. "/.current")
    local version = current and current:match("^%s*([%w_.-]+)%s*$")
    if version and not base.read(root .. "/.dev") then
      local dir = root .. "/" .. version:gsub("%.", ",")
      local config = Search.json(base.read(dir .. "/haxelib.json"))
      if type(config.classPath) == "string" then
        local source = config.classPath:gsub("^%./", ""):gsub("/+$", "")
        if source ~= "" then base.add(dir .. "/" .. source) end
      end
      base.add(dir)
    end
  end
end

---@param project slp.package_root
return function(project)
  repository(project, ".haxelib")
  local cache = project.at(project.getenv("HAXELIB_PATH"))
  if cache then repository(cache, "") end
  if project.platform ~= "Windows" then
    local shared = project.at("/usr/share/haxe/lib")
    if shared then repository(shared, "") end
  end
end
