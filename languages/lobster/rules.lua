local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = function(project) project.add("modules") end,
    unix = { "/usr/share/lobster/modules", "/usr/local/share/lobster/modules" },
    files = { "?.lobster" },
    relative = true,
    names = Search.dotted,
  },
  imports = { ["import"] = Imports.literal("^%s*import%s+([%w_.]+)") },
  interface = {
    extension = "lobster",
    comment = "//",
    forms = {
      { "function", "def $owner.$name$args -> $result:" },
      { "function", "def $owner.$name$args:" },
      { "function", "def $name$args -> $result:" },
      { "function", "def $name$args:" },
    },
  },
  quotes = { { '"""', '"""' } },
  interpolation = {
    { quotes = { '"' }, escape = "\\", escapes = { "{{" }, { "{", "}" } },
  },
  returns = { keyword = "return" },
  literals = {
    string = "string",
    array = "vector",
    integer = "int",
    float = "float",
  },
  bases = { extends = true, is = true },
  name = "Lobster",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "def",
  blocks = "indent",
}
