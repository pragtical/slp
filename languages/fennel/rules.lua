local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.lua.rocks",
    files = { "?.fnl", "?/init.fnl" },
    relative = true,
    names = Search.dotted,
  },
  imports = {
    ["("] = Imports.literal(
      '^%s*%(local%s+[%w_%-]+%s+%(require%s+[":]([%w_.%-]+)',
      '^%s*%(require%-?%w*%s+[":]([%w_.%-]+)'
    ),
  },
  name = "Fennel",
  style = "lisp",
  comment = ";",
}
