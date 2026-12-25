---Configure Umka declarations and module requirements.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "%f[%w_]import%s+", quotes = '"' } },
  import_search = Search.new {
    literal = Search.members("um"),
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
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
    ---Describe the import needed to use this declaration.
    ---@param name string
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
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    ---@param item table
    ---@param stem string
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
  allow_bare = Access.explicit_members,
  trailing_types = true,
  raw_strings = true,
}
