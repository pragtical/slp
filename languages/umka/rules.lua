local Search = require "plugins.slp.importsearch"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "%f[%w_]import%s+", quotes = '"' } },
  import_search = Search.new {
    literal = Search.members("um"),
    files = { "?" },
    relative = true,
    names = function(spec)
      if spec:match("%.um$") then return spec end
      return spec .. ".um"
    end,
  },
  loops = {
    ["for"] = {
      body = "{",
      separators = { ["in"] = true },
      skip = { ["^"] = true },
      ignore = { _ = true },
    },
  },
  interface = {
    extension = "um",
    comment = "//",
    requirement = function(name)
      if name ~= "intrinsics" then
        return { module = name, statement = 'import "' .. name .. '.um"' }
      end
    end,
    ignore = "^}$",
    forms = {
      { "type", "type $name* = struct {", "}" },
      { "enum", "type $name* = enum {", "}" },
      { "type", "type $name* = $result" },
      { "constant", "const $name* = $result" },
      { "method", "fn ($arguments) $name*$args: $result" },
      { "method", "fn ($arguments) $name*$args" },
      { "function", "fn $name*$args: $result" },
      { "function", "fn $name*$args" },
      { "function", "fn $name$args: $result" },
      { "function", "fn $name$args" },
      { "property", "$name: $result" },
      { "constant", "$name = $result" },
    },
    finish = function(tag, item, stem)
      if item.arguments then
        tag.scope = item.arguments:match("([%w_]+)$")
      elseif stem ~= "intrinsics" and not tag.scope then
        tag.scope = stem
      end
    end,
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = { import = true },
  literals = {
    string = "str",
    integer = "int",
    float = "real",
    boolean = "bool",
  },
  name = "Umka",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
  receiver_list = true,
  trailing_types = true,
  raw_strings = true,
}
