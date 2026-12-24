---Configure the assembly scanner for Uxntal labels.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*~", quotes = "", bare = "[%w_+./%-]*" } },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["~"] = Imports.literal("^%s*~([%w./_%-]+)") },
  records = {
    { "label", "^[@&]()([%w_%.%-]+)" },
    { "macro", "^%%()([%w_%-]+)" },
  },
  name = "Uxntal",
  style = "assembly",
  block = { "(", ")" },
}
