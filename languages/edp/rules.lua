---Configure FreeFEM declarations and library include paths.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local c = require "plugins.slp.languages.c.rules"

local conditionals = {}
for key, action in pairs(c.conditionals) do
  conditionals[key] = action
end
conditionals["elseif"] = "branch"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*include%s+", quotes = '"' } },
  import_search = Search.new {
    env = { "FF_INCLUDEPATH" },
    unix = { "/usr/local/lib/ff++/idp", "/usr/lib/ff++/idp" },
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["include"] = Imports.literal('^%s*include%s+"([^"]+)"') },
  conditionals = conditionals,
  extra_patterns = { c.macro_pattern },
  reference_roles = c.reference_roles,
  reference_imports = c.reference_imports,
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class", "struct", "type" },
    method = true,
    declare = true,
    direct = true,
  },
  name = "FreeFEM++",
  style = "typed",
  comment = "//",
  block = { "/*", "*/" },
}
