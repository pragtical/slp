---Search Composer autoload mappings without executing package code.

-- Composer publishes the installed packages as JSON. Do not load its PHP
-- autoloader or use an absolute installation path supplied by the project.
local decode = require("plugins.slp.libraries.importsearch").json

---Resolve a package directory relative to the manifest.
---@param path string
local function directory(path)
  return (path:gsub("\\", "/"):gsub("^%./", ""):gsub("/+$", ""))
end

---Collect class paths from the declared autoload mappings.
---@param packages table
local function autoload(packages)
  local prefixes = {}
  if type(packages) ~= "table" then return end
  for _, package in ipairs(packages) do
    local name = type(package) == "table" and package.name
    local mapping = name
      and type(package.autoload) == "table"
      and package.autoload["psr-4"]
    if
      type(name) == "string"
      and name:match("^[%w_.-]+/[%w_.-]+$")
      and type(mapping) == "table"
    then
      for prefix, paths in pairs(mapping) do
        if
          type(prefix) == "string" and (prefix == "" or prefix:sub(-1) == "\\")
        then
          local key = prefix:gsub("\\", "/")
          local roots = prefixes[key] or {}
          prefixes[key] = roots
          if type(paths) == "string" then paths = { paths } end
          if type(paths) == "table" then
            for _, path in ipairs(paths) do
              if
                type(path) == "string"
                and #roots < 32
                and not path:match("^[/\\]")
              then
                local subdir = directory(path)
                roots[#roots + 1] = name
                  .. "/"
                  .. (subdir ~= "" and subdir .. "/" or "")
              end
            end
          end
        end
      end
    end
  end
  if not next(prefixes) then return end
  ---@param spec string
  return function(spec)
    if not spec:match("^[%w_/]+$") then return end
    local files, prefix = {}, spec
    repeat
      prefix = prefix:sub(1, -2):match("^(.*/)") or ""
      for _, root in ipairs(prefixes[prefix] or {}) do
        files[#files + 1] = root .. spec:sub(#prefix + 1) .. ".php"
      end
    until prefix == ""
    return files
  end
end

---@param project slp.package_root
return function(project)
  local config = decode(project.read("composer.json")).config
  local vendor = type(config) == "table" and config["vendor-dir"]
  vendor = type(vendor) == "string" and directory(vendor) or "vendor"
  local installed = decode(project.read(vendor .. "/composer/installed.json"))
  local map = autoload(installed.packages or installed)
  if map then project.add(vendor, map) end
  project.add(vendor)
end
