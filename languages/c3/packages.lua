local Search = require "plugins.slp.importsearch"

return function(project)
  local config = Search.json(project.read("project.json"))
  local paths = config["dependency-search-paths"]
  if type(paths) ~= "table" then paths = { "lib", "libs" } end
  for _, dir in ipairs(paths) do
    if type(dir) == "string" then
      dir = dir:gsub("^%./", ""):gsub("/+$", "")
      project.add(dir, nil, "%.c3l$")
      project.add(dir, nil, "%.c3l$", "src")
      project.add(dir)
    end
  end
end
