---Configure the section scanner for translation entries.

local rules = require("plugins.slp.scanners.language").build {
  records = { { "message", '^msgid%s+"()([^"]+)"' } },
  name = "PO",
  style = "sections",
  comment = "#",
}

rules.contexts = { { pattern = '^%s*msgid%s+"()[^"\n]*()', kind = "message" } }

return rules
