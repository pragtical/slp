local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*#%s*include%s*", quotes = '"' } },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["#"] = Imports.literal('^%s*#%s*include%s*"([^"]+)"') },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      prefix = { var = true },
      separators = { ["in"] = true },
    },
  },
  construction = {
    kinds = { "class" },
    method = "init",
    direct = true,
  },
  interface = {
    extension = "gravity",
    comment = "///",
    ignore = "^}$",
    forms = {
      { "class", "class $name {", "}" },
      { "method", "static func $name$args {}", static = true },
      { "method", "func $name$args {}" },
      { "property", "static var $name;", static = true },
      { "property", "var $name;" },
    },
    finish = function(tag)
      if tag.documentation then
        local summary, result = tag.documentation:match("^(.-)\n@return (%w+)$")
        if result then
          tag.documentation, tag.typeref = summary, result
        end
      end
    end,
  },
  static_modifiers = { static = true },
  accessors = { ["."] = { members = "receiver" } },
  interpolation = {
    { quotes = { '"' }, escape = "\\", { "\\(", ")" } },
  },
  returns = {
    keyword = "return",
    stop = "^(.-)%s*[;}]",
    patterns = { "^([%u][%w_.]*)%s*%b()$" },
  },
  literals = {
    string = "String",
    array = "List",
    object = "Map",
    integer = "Int",
    float = "Float",
    boolean = "Bool",
  },
  bases = { extends = true, is = true },
  instance_fields = ".",
  receivers = { self = "owner", this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  name = "Gravity",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "func",
  blocks = "braces",
}
