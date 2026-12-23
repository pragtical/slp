local Search = require "plugins.slp.importsearch"

return function(project)
  local config =
    Search.json(project.read("rescript.json") or project.read("bsconfig.json"))
  for _, key in ipairs {
    "dependencies",
    "devDependencies",
    "bs-dependencies",
    "bs-dev-dependencies",
  } do
    local deps = config[key]
    if type(deps) == "table" then
      for _, name in ipairs(deps) do
        if type(name) == "string" then project.add("node_modules/" .. name) end
      end
    end
  end
end
