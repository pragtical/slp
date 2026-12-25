---Configure Blade declarations and module search.

local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    unix = { "/usr/local/lib/blade", "/usr/lib/blade" },
    files = { "?.b", "?/index.b" },
    names = Search.dotted,
  },
  construction = {
    kinds = { "class" },
    method = true,
    declare = true,
    direct = true,
  },
  interface = {
    extension = "b",
    block = { "/**", "*/", true },
    ignore = "^}$",
    forms = {
      { "import", "import $module" },
      { "class", "class $name < $base {", "}" },
      { "class", "class $name {", "}" },
      { "function", "def $name$args {}" },
      { "method", "static $name$args {}", static = true },
      { "method", "$name$args {}" },
      { "variable", "var $name" },
      { "property", "static var $name", static = true },
    },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      local required = tag.extra.requires
      if required and not tag.scope then
        tag.scope = required.module:match("([^.]+)$")
      end
      if tag.documentation then
        tag.typeref = tag.documentation:match("@returns?%s+([%w_]+)")
          or tag.documentation:match("@type%s+([%w_]+)")
      end
    end,
  },
  static_modifiers = { static = true },
  accessors = { ["."] = { members = "receiver" } },
  interpolation = {
    { quotes = { '"', "'" }, escape = "\\", { "${", "}" } },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  blocks = "braces",
  block = { "/*", "*/" },
  receivers = { self = "owner", parent = "base" },
  instance_fields = ".",
  imports = { import = true },
  doc_comments = {
    blocks = { { "/**", "*/", "^%*?%s*" } },
    markers = { "@" },
    ---Preserve the type that comes before the argument name.
    ---@param text string
    normalize = function(text)
      return text:gsub("^@param%s+([^%s{]+)%s+", "@param {%1} ")
    end,
    tags = {
      param = {
        "Describe an argument after its type.",
        "/** @param string text The input to split. */",
        target = "parameter",
        prefixes = { "%s+%S+%s+", "%s+" },
      },
      ["return"] = {
        "Document the type and meaning of the result.",
        "/** @return list The lines of input. */",
        target = "result",
      },
      type = { "Document the stored type.", "/** @type string */" },
    },
  },
  name = "Blade",
  style = "code",
  comment = "#",
  functions = "def",
}
