---Scan SSH configuration directives and their section boundaries.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*include%s+",
      "^%s*include%s*=%s*",
      quotes = '"',
      bare = "[%w_+./%-]*",
      fold = true,
    },
  },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["include"] = Imports.literal('^%s*%w+%s+"?([%w_./%-]+)') },
  interpolation = {
    {
      unquoted = true,
      quotes = { '"' },
      escape = "\\",
      { "${", "}", names = true },
    },
  },
  levels = { section = 1 },
  records = {
    { "section", "^host%s+()([^%s]+)" },
    { "section", "^match%s+()([^%c]+)" },
    { "directive", "^()([%w_]+)" },
  },
  fold = true,
  value_contexts = {
    { pattern = "([%w_]+)%s*=%s*[%w_]*$" },
    { pattern = "([%w_]+)%s+[%w_]*$" },
  },
  name = "SSH config",
  style = "config",
  comment = "#",
}
