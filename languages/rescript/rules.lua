---Configure ReScript declarations and installed module lookup.

local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.rescript.packages",
    files = { "?.resi", "?.res", "src/?.resi", "src/?.res" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
  },
  interface = {
    extension = "resi",
    block = { "/**", "*/", true },
    ignore = "^[};]+$",
    forms = {
      { "module", "module $name: {", "}" },
      { "function", "let $name: $args => $result" },
    },
  },
  quotes = { { "`", "`", "\\" } },
  interpolation = {
    { quotes = { "`" }, escape = "\\", { "${", "}" } },
  },
  imports = { open = true, import = true },
  bases = { extends = true, is = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  name = "ReScript",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "function func fn def proc",
  blocks = "braces",
}
