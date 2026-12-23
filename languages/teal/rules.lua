local lua = require "plugins.slp.languages.lua.rules"

local rules = {}
for key, value in pairs(lua) do
  rules[key] = value
end

rules.import_search = require("plugins.slp.languages.lua.search")(
  { "?.d.tl", "?.tl", "?/init.d.tl", "?/init.tl", "?.lua", "?/init.lua" },
  "TL_PATH"
)

return rules
