---Find source files in locally available NuGet packages.

local Search = require "plugins.slp.libraries.importsearch"

-- NuGet may ship source in contentFiles alongside compiled assemblies.
-- Use the resolved version, even for a transitive PackageReference.
---@param project slp.package_root
return function(project)
  local cache = project.at(
    project.getenv("NUGET_PACKAGES")
      or project.home and project.home .. "/.nuget/packages"
  )
  ---Locate the requested package version and its source files.
  ---@param name string
  ---@param version string
  ---@param files table
  local function package(name, version, files)
    if
      not name
      or not version
      or not name:match("^[%w_.-]+$")
      or not version:match("^%d[%w_.+-]*$")
    then
      return
    end
    local local_path = "packages/" .. name .. "." .. version
    project.add(local_path .. "/src")
    project.add(local_path .. "/content")
    if not cache then return end
    local root = name:lower() .. "/" .. version:lower()
    cache.add(root .. "/src")
    local dirs = {}
    if type(files) == "table" then
      for _, file in ipairs(files) do
        if type(file) == "string" and file:match("%.cs$") then
          local dir = file:match("^(contentFiles/cs/[^/]+)/")
            or file:match("^(contentFiles/any/[^/]+)/")
          if dir and not dirs[dir] then
            dirs[dir] = true
            cache.add(root .. "/" .. dir)
          end
        end
      end
    end
    if not next(dirs) then cache.add(root .. "/contentFiles/cs/any") end
  end
  local libraries =
    Search.json(project.read("obj/project.assets.json")).libraries
  if type(libraries) == "table" then
    local names = {}
    for id, info in pairs(libraries) do
      if
        type(id) == "string"
        and type(info) == "table"
        and info.type == "package"
      then
        names[#names + 1] = id
      end
    end
    table.sort(names)
    for _, id in ipairs(names) do
      local name, version = id:match("^([^/]+)/([^/]+)$")
      package(name, version, libraries[id].files)
    end
  else
    for _, file in ipairs(project.files("%.csproj$")) do
      for ref in
        (project.read(file) or ""):gmatch("<PackageReference%s+([^>]+)>")
      do
        package(
          ref:match('Include%s*=%s*"([^"]+)"'),
          ref:match('Version%s*=%s*"([^"]+)"')
        )
      end
    end
  end
end
