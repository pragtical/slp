---Configure Wren declarations and imported modules.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*import%s+",
      quotes = '"',
      modules = Imports.module_paths("/", ".wren"),
    },
  },
  import_search = Search.new { files = { "?.wren" }, relative = true },
  imports = { ["import"] = true },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["in"] = true },
    },
  },
  interface = {
    extension = "wren",
    comment = "//",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.documentation then
        local prose, result = tag.documentation:match("^(.-)\n@return (%w+)$")
        if result then
          tag.documentation, tag.typeref = prose, result
        end
      end
    end,
    ignore = "^}$",
    forms = {
      { "class", "class $name is $base {", "}" },
      { "class", "class $name {", "}" },
      { "method", "static $name$args {}", static = true },
      { "method", "$name$args {}" },
      { "property", "static $name {}", static = true },
      { "property", "$name {}" },
    },
  },
  static_modifiers = { static = true },
  method_line = "^%s*static%s+[%w_]+%s*%(",
  accessors = { ["."] = { members = "receiver" } },
  quotes = { { '"""', '"""' } },
  interpolation = {
    { quotes = { '"' }, escape = "\\", { "%(", ")" } },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  literals = {
    string = "String",
    array = "List",
    object = "Map",
    integer = "Num",
    float = "Num",
    boolean = "Bool",
  },
  bases = { extends = true, is = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  name = "Wren",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "construct",
  blocks = "braces",
}
