---Adapt Lua scanning and import lookup to Teal.

local Imports = require "plugins.slp.analysis.imports"
local lua = require "plugins.slp.languages.lua.rules"

local rules = {}
for key, value in pairs(lua) do
  rules[key] = value
end

rules.file_paths = {
  lua.file_paths[1],
  {
    "%f[%w_]require%s*%(?%s*",
    exclude = "[.:]$",
    trailing = "%)%s*$",
    modules = Imports.module_paths(".", ".d.tl", ".tl", ".lua"),
  },
}
rules.import_search = require("plugins.slp.languages.lua.search")(
  { "?.d.tl", "?.tl", "?/init.d.tl", "?/init.tl", "?.lua", "?/init.lua" },
  "TL_PATH"
)

return rules
