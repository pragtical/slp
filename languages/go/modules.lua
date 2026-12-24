---Resolve Go imports against module metadata and the local module cache.

local Search = require "plugins.slp.libraries.importsearch"

---Encode upper-case letters using the Go module cache convention.
---@param path string
local function escape(path)
  return (path:gsub("%u", function(letter) return "!" .. letter:lower() end))
end

---Only use versions present in explicit require directives. Replacements
---can point anywhere on disk, so leave those modules to configured roots.
---@param text string
local function requirements(text)
  local modules, replaced, block = {}, {}
  for raw in text:gmatch("[^\r\n]+") do
    local line = raw:match("^%s*(.-)%s*$")
    if line == ")" then
      block = nil
    elseif line:match("^%w+%s*%(") then
      block = line:match("^%w+")
    else
      local directive, value = line:match("^(%w+)%s+(.+)$")
      if block then
        directive, value = block, line
      end
      if directive == "require" then
        local name, version = value:match("^([%w_.~/-]+)%s+(v%d[%w.+-]*)")
        if name then modules[name] = escape(name .. "@" .. version) end
      elseif directive == "replace" then
        local name = value:match("^([%w_.~/-]+)")
        if name then replaced[name] = true end
      end
    end
  end
  for name in pairs(replaced) do
    modules[name] = nil
  end
  return modules
end

---@param project slp.package_root
return function(project)
  project.add("vendor")
  local text = project.read("go.mod")
  if not text then return end
  local modules = requirements(text)
  if not next(modules) then return end
  ---Expand the import into candidate module directories.
  ---@param spec string
  local function folders(spec)
    for _, prefix in ipairs(Search.owners(spec)) do
      if modules[prefix] then
        return nil, { modules[prefix] .. spec:sub(#prefix + 1) }
      end
    end
  end
  local cache, workspace =
    project.getenv("GOMODCACHE"), project.getenv("GOPATH")
  if cache then
    project.cache(cache, folders)
  elseif workspace then
    Search.paths(
      workspace,
      project.platform,
      function(dir) project.cache(dir .. "/pkg/mod", folders) end
    )
  else
    local home =
      project.getenv(project.platform == "Windows" and "USERPROFILE" or "HOME")
    if home then project.cache(home .. "/go/pkg/mod", folders) end
  end
end
