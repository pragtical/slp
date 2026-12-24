---Locate Erlang application sources and headers in dependency trees.

local Search = require "plugins.slp.libraries.importsearch"

---include_lib uses the application name, while import uses a module.
---@param base slp.location
---@param path string
local function applications(base, path)
  base.add(path)
  for _, app in ipairs(base.dirs(path)) do
    local name = app:match("^(.+)%-%d") or app
    base.add((path ~= "" and path .. "/" or "") .. app, function(spec, files)
      if spec:sub(1, #name + 1) == name .. "/" then
        return { spec:sub(#name + 2) }
      end
      if not spec:find("/") then return files end
    end)
  end
end

---@param project slp.package_root
return function(project)
  applications(project, "apps")
  applications(project, "deps")
  applications(project, "_build/default/lib")
  ---Collect application directories from an installed Erlang tree.
  ---@param dir string
  local function installed(dir)
    local root = project.at(dir)
    if root then applications(root, "") end
  end
  Search.paths(project.getenv("ERL_LIBS"), project.platform, installed)
  if project.platform ~= "Windows" then installed("/usr/lib/erlang/lib") end
end
