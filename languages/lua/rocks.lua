---Discover Lua module roots installed by LuaRocks.

-- LuaRocks deploys source modules under the interpreter ABI version.
---@param project slp.package_root
return function(project)
  ---Register versioned Lua module roots within the rocks tree.
  ---@param base slp.location
  ---@param path string
  local function tree(base, path)
    local versions = base.dirs(path)
    for i = #versions, 1, -1 do
      if versions[i]:match("^%d+%.%d+$") then
        base.add(path .. "/" .. versions[i])
      end
    end
  end
  tree(project, "lua_modules/share/lua")
  if project.home then
    local user = project.at(project.home .. "/.luarocks")
    if user then tree(user, "share/lua") end
  end
end
