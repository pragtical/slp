---Adapt Lua scanning to PICO-8 cartridge source.

local Search = require "plugins.slp.libraries.importsearch"
local lua = require "plugins.slp.languages.lua.rules"

-- PICO-8 uses its own Lua dialect without LuaJIT's FFI.
local rules = {}
for key, value in pairs(lua) do
  if key ~= "embeddings" then rules[key] = value end
end

rules.file_paths = { { "^%s*#include%s+", quotes = "", bare = "[%w_+./%-]*" } }
rules.imports = {}
for key, parser in pairs(lua.imports) do
  rules.imports[key] = parser
end
---@param text string
---@param add function
rules.imports["#"] = function(text, add)
  local path = text:match("^%s*#include%s+([^:%s]+)")
  if path then add(path) end
end

rules.import_search = Search.new {
  literal = Search.members("lua", "p8"),
  files = { "?" },
  relative = true,
  ---Translate the import spelling into source paths relative to each search
  ---root.
  ---@param spec string
  names = function(spec)
    if spec:match("%.lua$") or spec:match("%.p8$") then return spec end
    local name = Search.dotted(spec)
    if name then return { name .. ".lua", name .. ".p8" } end
  end,
}

return rules
