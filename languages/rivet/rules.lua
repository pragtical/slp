---Configure Rivet declarations and source imports.

local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    files = { "?.ri" },
    relative = true,
    names = Search.dotted,
    folders = { "?" },
    member = Search.members("ri"),
  },
  imports = { ["import"] = true },
  interface = {
    extension = "ri",
    comment = "///",
    ignore = "^}$",
    forms = {
      { "import", "import $module;" },
      { "class", "pub struct $name {", "}" },
      { "interface", "pub trait $name {", "}" },
      { "enum", "pub enum $name {", "}" },
      { "class", "extend $name {", "}" },
      { "function", "pub func $name$args -> $result;" },
      { "function", "pub func $name$args;" },
      { "type", "pub alias $name := $result;" },
      { "constant", "pub const $name: $result;" },
      { "constant", "pub const $name;" },
      { "variable", "pub var $name: $result;" },
      { "variable", "pub var $name;" },
      { "property", "pub $name: $result;" },
      { "constant", "$name," },
    },
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.scope and tag.kind == "function" then
        tag.kind = "method"
        tag.extra.static = not tag.signature:match("^%([^,]*%f[%w]self%f[%W]")
        if tag.typeref == "Self" then tag.typeref = tag.scope end
      end
      local required = tag.extra.requires
      if required and not tag.scope then
        tag.scope = required.module:match("([^/]+)$")
      end
    end,
  },
  literals = { string = "string", integer = "int", boolean = "bool" },
  receivers = { self = "owner" },
  accessors = { ["."] = { members = "receiver" } },
  ---Identify a type member from the source declaration.
  ---@param tag slp.tag
  is_static = function(tag)
    if tag.signature then
      return not tag.signature:match("^%([^,)]*%f[%w_]self%f[^%w_]")
    end
  end,
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  functions = "func fn",
  name = "Rivet",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  blocks = "braces",
}
