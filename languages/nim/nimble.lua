local Search = require "plugins.slp.importsearch"

return function(project)
  local locked = Search.json(project.read("nimble.lock")).packages
  local function packages(base, path)
    for _, dir in ipairs(base.dirs(path)) do
      local name, version = dir:match("^([%w_]+)%-([%d.]+)")
      local entry = type(locked) == "table" and locked[name]
      if
        name
        and (
          type(locked) ~= "table"
          or type(entry) == "table" and entry.version == version
        )
      then
        base.add(path .. "/" .. dir .. "/src")
        base.add(path .. "/" .. dir)
      end
    end
  end
  packages(project, "nimbledeps/pkgs2")
  packages(project, "nimbledeps/pkgs")
  local home = project.getenv("NIMBLE_DIR")
    or project.home and project.home .. "/.nimble"
  local cache = project.at(home)
  if cache then
    packages(cache, "pkgs2")
    packages(cache, "pkgs")
  end
end
