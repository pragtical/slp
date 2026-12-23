-- LuaRocks deploys source modules under the interpreter ABI version.
return function(project)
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
