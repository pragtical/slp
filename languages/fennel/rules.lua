---Describe Fennel forms and Lua-compatible module lookup.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  directory_modules = { init = true },
  file_paths = {
    {
      "%(require%s+",
      "%(require%-macros%s+",
      quotes = '"',
      modules = Imports.module_paths(".", ".fnl", ".lua"),
    },
    { "%(dofile%s+", "%(loadfile%s+", quotes = '"' },
  },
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
