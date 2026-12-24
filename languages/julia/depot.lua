---Locate Julia package source directories within local depots.

local Search = require "plugins.slp.libraries.importsearch"

-- A depot can hold several trees of the same package. Match the version
-- in its Project.toml and skip ambiguous trees.
---@param project slp.package_root
return function(project)
  local manifest = project.read("Manifest.toml")
    or project.read("JuliaManifest.toml")
    or ""
  local versions, name = {}
  for line in manifest:gmatch("[^\r\n]+") do
    if line:match("^%[") then
      name = line:match("^%[%[deps%.([%w_]+)%]%]")
    elseif name then
      local version = line:match('^version%s*=%s*"([^"]+)"')
      if version then versions[name] = version end
      local path = line:match('^path%s*=%s*"([^"]+)"')
      if path then project.add(path .. "/src") end
    end
  end
  ---Register installed Julia package versions from one depot.
  ---@param dir string
  local function depot(dir)
    local base = project.at(dir)
    if not base then return end
    base.add("dev")
    local known = {}
    base.add("packages", function(spec)
      local package = spec:match("^([%w_]+)")
      if not package then return end
      if known[package] == nil then
        local found
        local dirs = base.dirs("packages/" .. package)
        for _, hash in ipairs(dirs) do
          local path = package .. "/" .. hash
          local version = versions[package]
          local matches = not version and #dirs == 1
          if version then
            local text = base.read("packages/" .. path .. "/Project.toml") or ""
            matches = ("\n" .. text):match('\nversion%s*=%s*"([^"]+)"')
              == version
          end
          if matches then
            if found then
              found = nil
              break
            end
            found = path .. "/src/" .. package .. ".jl"
          end
        end
        known[package] = found or false
      end
      if known[package] then return { known[package] } end
    end)
  end
  local paths = project.getenv("JULIA_DEPOT_PATH")
  if paths then
    Search.paths(paths, project.platform, depot)
  elseif project.home then
    depot(project.home .. "/.julia")
  end
end
