local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*@include%s+", quotes = '"' } },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
    env = { "AWKPATH" },
    unix = { "/usr/local/share/awk", "/usr/share/awk" },
  },
  imports = { ["@"] = Imports.literal('^%s*@include%s+"([^"]+)"') },
  loops = { ["for"] = { open = "(", separators = { ["in"] = true } } },
  name = "Awk script",
  inline_assignments = true,
  style = "code",
  comment = "#",
  functions = "function",
}
