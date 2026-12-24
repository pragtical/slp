---Build package and file searches for JavaScript modules and dialects.

local Search = require "plugins.slp.libraries.importsearch"

---Read the static portions of a Node package entry. Never run a loader or
---interpret an export expression supplied by the importing program.
---@param value unknown
local function target(value)
  if type(value) == "string" then return value:gsub("^%./", "") end
end

---@param typed boolean
return function(typed)
  local source = typed and Search.members("ts", "tsx", "mts", "cts")
    or Search.members("js", "mjs", "jsx", "cjs")
  local files = typed
      and {
        "?.d.ts",
        "?.ts",
        "?.tsx",
        "?.mts",
        "?.cts",
        "?/index.d.ts",
        "?/index.ts",
        "?/index.tsx",
      }
    or {
      "?.js",
      "?.mjs",
      "?.cjs",
      "?.jsx",
      "?/index.js",
      "?/index.mjs",
      "?/index.cjs",
    }

  ---Generate package and subpath candidates for an import.
  ---@param spec string
  local function names(spec)
    if spec:find(":") then return end
    if typed and spec:match("%.js$") then spec = spec:sub(1, -4) end
    local paths = { spec }
    if typed then
      paths[#paths + 1] = "@types/" .. spec:gsub("^@([^/]+)/", "%1__")
    end
    return paths
  end

  ---Read the module entry specified by a local manifest.
  ---@param spec string
  ---@param read function
  local function entry(spec, read)
    local targets = {}
    ---Look up a field of the named package without loading its code.
    ---@param name string
    ---@param key? string
    local function manifest(name, key)
      local text = read(name .. "/package.json")
      if not text then return end
      local ok, data = pcall(require("core.json").decode, text)
      if not ok or type(data) ~= "table" then return end
      local exports = data.exports
      if key then
        exports = type(exports) == "table" and exports[key]
        if not exports then return end
      elseif type(exports) == "table" then
        exports = exports["."] or exports
      end
      local conditions = type(exports) == "table" and exports or {}
      local path
      if typed then
        path = target(conditions.types)
          or (not key and (target(data.types) or target(data.typings)))
      else
        path = target(exports)
          or target(conditions.import)
          or target(conditions.require)
          or target(conditions.default)
          or (not key and (target(data.module) or target(data.main)))
      end
      if path and not path:find("[:*]") then
        if source(path) then
          targets[#targets + 1] = name .. "/" .. path
        elseif not path:match("%.%w+$") then
          targets[#targets + 1] = name
            .. "/"
            .. path
            .. (typed and ".d.ts" or ".js")
        end
      end
    end
    for _, name in ipairs(names(spec) or {}) do
      local root = name:match("^(@[^/]+/[^/]+)/")
        or name:match("^([^@/][^/]*)/")
      if root then manifest(root, "." .. name:sub(#root + 1)) end
      if source(name) then targets[#targets + 1] = name end
      manifest(name)
    end
    return targets
  end

  return Search.new {
    literal = source,
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project) project.add("node_modules") end,
    env = { "NODE_PATH", "APPDATA/npm/node_modules", "HOME/.node_modules" },
    unix = {
      "/usr/local/lib/node_modules",
      "/usr/lib/node_modules",
      "/usr/share/nodejs",
    },
    names = names,
    files = files,
    relative = true,
    entry = entry,
  }
end
