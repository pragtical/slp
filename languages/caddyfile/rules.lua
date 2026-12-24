---Map Caddyfile directives to configuration records.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*import%s+", quotes = '"', bare = "[%w_+./%-]*" } },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["import"] = Imports.literal('^%s*import%s+"?([%w_./%-]+)') },
  quotes = { { "`", "`" } },
  interpolation = {
    { unquoted = true, quotes = { '"', "`" }, { "{$", "}", names = true } },
  },
  record_blocks = { open = "{", close = "}", label = "^(.+)" },
  records = {
    { "section", "^%(?()([^%s%)]+)%)?%s*{" },
    { "directive", "^()([^%s{}]+)" },
  },
  name = "Caddyfile",
  style = "config",
  comment = "#",
}
