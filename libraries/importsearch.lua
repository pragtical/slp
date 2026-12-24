---Compose a source lookup policy from a package's filename and root conventions.
---All filesystem access and validation stay in the worker's resolver.

local Search = {}

---Translate dotted module components to a relative path.
---@param spec string
function Search.dotted(spec)
  if spec:find("..", 1, true) then return end
  return (spec:gsub("%.", "/"))
end

---Translate double-colon scope components to a relative path.
---@param spec string
function Search.qualified(spec) return (spec:gsub("::", "/")) end

---A qualified import can end in a member exported by a containing module.
---@param path string
function Search.owners(path)
  local names = {}
  while path and #names < 16 do
    names[#names + 1] = path
    path = path:match("^(.+)/[^/]+$")
  end
  return names
end

---Visit entries in a platform-specific search path list.
---@param value string
---@param platform string
---@param add function
function Search.paths(value, platform, add)
  for path in (value or ""):gmatch(platform == "Windows" and "[^;]+" or "[^:]+") do
    add((path:gsub('^"(.*)"$', "%1")))
  end
end

---Build the root enumerator for the configured environment and platform.
---@param options table
local function roots(options)
  if not (options.env or options.unix or options.roots) then return end
  ---@param add function
  ---@param platform string
  ---@param getenv function
  ---@param variants? function
  return function(add, platform, getenv, variants)
    for _, template in ipairs(options.env or {}) do
      local variable, suffix = template:match("^([%w_]+)(.*)$")
      Search.paths(getenv(variable), platform, function(path)
        if path ~= "" then add(path .. suffix) end
      end)
    end
    if options.roots then options.roots(add, platform, getenv, variants) end
    if platform ~= "Windows" then
      for _, path in ipairs(options.unix or {}) do
        add(path)
      end
    end
  end
end

---Apply filename templates to the possible spellings of a module.
---@param names string[]
---@param templates string[]
local function expand(names, templates)
  local paths = {}
  for _, name in ipairs(names) do
    for _, template in ipairs(templates or {}) do
      paths[#paths + 1] = template:gsub("%?", function() return name end)
    end
  end
  return paths
end

---Interpreter probes commonly print one path per line.
---@param output string
function Search.lines(output)
  local paths = {}
  for path in output:gmatch("[^\r\n]+") do
    paths[#paths + 1] = path
  end
  if #paths > 0 then return paths end
  return nil, "No source paths reported"
end

---Empty or malformed package metadata contributes no mappings.
---@param text string
function Search.json(text)
  if text then
    local ok, value = pcall(require("core.json").decode, text)
    if ok and type(value) == "table" then return value end
  end
  return {}
end

---Compile package search settings into the callbacks used by the worker.
---@param options table
function Search.new(options)
  ---Expand an import into candidate file or directory spellings.
  ---@param spec string
  local function candidates(spec)
    local names = spec
    if options.names then names = options.names(spec) end
    if type(names) == "string" then names = { names } end
    if not names then return {} end
    local packages = options.package_names and options.package_names(spec)
      or names
    return expand(names, options.files), expand(packages, options.folders)
  end
  return {
    candidates = candidates,
    literal = options.literal,
    prefer_installed = options.prefer_installed == nil
      or options.prefer_installed,
    packages = options.packages,
    exports = options.exports,
    interface = options.interface,
    relative = options.relative,
    roots = roots(options),
    probe = options.probe,
    member = options.member,
    entry = options.entry,
  }
end

---Build a directory member predicate for a set of source extensions.
---@param ... string
function Search.members(...)
  local extensions = {}
  for _, ext in ipairs { ... } do
    extensions[ext] = true
  end
  ---@param name string
  return function(name) return extensions[name:match("%.([^./]+)$")] end
end

return Search
