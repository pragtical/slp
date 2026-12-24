---Resolve locally available Cargo dependency sources and aliases.

---Read the simple string fields Cargo writes in [[package]] sections. Do
---not guess a version from the contents or timestamps of a shared cache.
---@param text string
local function locked(text)
  local packages, name, version = {}
  for line in text:gmatch("[^\r\n]+") do
    if line:match("^%[") then
      name, version = nil, nil
    elseif line:match("^name%s*=") then
      name = line:match('^name%s*=%s*"([%w_-]+)"')
    elseif line:match("^version%s*=") then
      version = line:match('^version%s*=%s*"(%d[%w.+-]*)"')
    elseif name and version and line:match('^source%s*=%s*"registry%+') then
      local key = name:gsub("-", "_")
      if packages[key] == nil then
        packages[key] = { name = name, folder = name .. "-" .. version }
      else
        -- Resolving two locked versions requires the dependency graph.
        packages[key] = false
      end
    end
  end
  return packages
end

---Read the package name used by a renamed dependency.
---@param text string
---@param packages table
local function renamed(text, packages)
  local dependencies = false
  for line in text:gmatch("[^\r\n]+") do
    if line:match("^%s*%[") then
      dependencies = line:match("dependencies%]%s*$")
    elseif dependencies then
      local alias, name =
        line:match('^%s*([%w_-]+)%s*=%s*{.-%f[%w_]package%s*=%s*"([%w_-]+)"')
      if alias then
        packages[alias:gsub("-", "_")] = packages[name:gsub("-", "_")]
      end
    end
  end
end

---@param project slp.package_root
return function(project)
  local lock = project.read("Cargo.lock")
  if not lock then return end
  local packages = locked(lock)
  if not next(packages) then return end
  renamed(project.read("Cargo.toml") or "", packages)
  ---Find source roots for packages in the vendor directory.
  ---@param vendor boolean
  local function targets(vendor)
    ---@param spec string
    return function(spec)
      local crate = packages[spec:match("^([%w_]+)")]
      if not crate then return end
      local files = { crate.folder .. "/src/lib.rs" }
      if vendor then files[2] = crate.name .. "/src/lib.rs" end
      return files
    end
  end
  project.add("vendor", targets(true))
  local cargo = project.getenv("CARGO_HOME")
  local home =
    project.getenv(project.platform == "Windows" and "USERPROFILE" or "HOME")
  if not cargo and home then cargo = home .. "/.cargo" end
  if cargo then
    project.cache(cargo .. "/registry/src", targets(false), "^[%w_.-]+%-%x+$")
  end
end
