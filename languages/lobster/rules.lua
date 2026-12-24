---Configure Lobster declarations and import search paths.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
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
