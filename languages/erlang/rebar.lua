local Search = require "plugins.slp.importsearch"

-- include_lib uses the application name, while import uses a module.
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

return function(project)
  applications(project, "apps")
  applications(project, "deps")
  applications(project, "_build/default/lib")
  local function installed(dir)
    local root = project.at(dir)
    if root then applications(root, "") end
  end
  Search.paths(project.getenv("ERL_LIBS"), project.platform, installed)
  if project.platform ~= "Windows" then installed("/usr/lib/erlang/lib") end
end
