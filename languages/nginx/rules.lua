---Configure Nginx directive and block extraction.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*include%s+",
      bare = "[%w_+./%-]*",
      trailing = ";%s*$",
      reject = "%$",
    },
  },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = {
    ["include"] = Imports.literal('^%s*include%s+"?([%w_./%-]+)"?%s*;'),
  },
  interpolation = {
    {
      unquoted = true,
      quotes = { '"', "'" },
      escape = "\\",
      { "${", "}", names = true, library = true },
      { "$", names = true, library = true },
    },
  },
  record_blocks = { open = "{", close = "}", separator = ";", label = "^(.+)" },
  records = {
    { "section", "^location%s+()([^{};]-)%s*{" },
    { "section", "^upstream%s+()([^%s]+)" },
    { "section", "^server_name%s+()([^%s;]+)" },
    { "variable", "^set%s+%$()([%w_]+)" },
    { "directive", "^()([%w_]+)" },
  },
  value_pattern = "([%w_]+)%s+[%w_]*$",
  name = "Nginx",
  style = "config",
  comment = "#",
}
