local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  contexts = {
    Imports.header('^%s*#%s*load%s*"()[^"\n]*()', { ['"'] = '"' }),
  },
  header_extensions = { jyu = true, jiyu = true },
  interface = {
    extension = "jyu",
    comment = "//",
    ignore = "^}$",
    forms = {
      { "class", "struct $name {", "}" },
      { "property", "var $name: $result;" },
      { "constant", "let $name = $result;" },
      { "function", "func @c_function $name$args -> $result;" },
      { "function", "func $name<$arguments>$args;" },
      { "function", "func $name$args -> $result;" },
      { "function", "func $name$args;" },
    },
    finish = function(tag, item, stem)
      tag.extra.requires =
        { module = stem, statement = '#import "' .. stem .. '";' }
      if tag.kind == "constant" then tag.typeref = "int" end
    end,
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = { ["#"] = Imports.directive },
  bases = { extends = true, is = true },
  name = "Jiyu",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn func",
  blocks = "braces",
}
