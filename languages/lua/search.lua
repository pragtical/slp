local Search = require "plugins.slp.importsearch"

-- A Lua path is a semicolon-separated list of templates on every host.
local versions = { "5.5", "5.4", "5.3", "5.2", "5.1" }

local function templates(add, value)
  for pattern in (value or ""):gmatch("[^;]+") do
    local root = pattern:match("^(.-)[/\\]%?")
    if root then add(root) end
  end
end

return function(files, variable)
  return Search.new {
    packages = require "plugins.slp.languages.lua.rocks",
    files = files,
    names = Search.dotted,
    roots = function(add, platform, getenv)
      if variable then templates(add, getenv(variable)) end
      for _, version in ipairs(versions) do
        templates(add, getenv("LUA_PATH_" .. version:gsub("%.", "_")))
      end
      templates(add, getenv("LUA_PATH"))
      if platform ~= "Windows" then
        for _, version in ipairs(versions) do
          add("/usr/local/share/lua/" .. version)
          add("/usr/share/lua/" .. version)
        end
      end
    end,
  }
end
