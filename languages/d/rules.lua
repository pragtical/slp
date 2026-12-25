---Describe typed D declarations and module imports.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local each = {
  open = "(",
  close = ")",
  body = "{",
  separators = { [";"] = true },
  typed = true,
  skip = { ref = true },
}

return require("plugins.slp.scanners.language").build {
  file_paths = {
    { "%f[%w_]import%s*%(%s*", quotes = '"', trailing = "[);]+%s*$" },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.d.dub",
    unix = { "/usr/local/include/d", "/usr/include/d" },
    files = { "?.di", "?.d", "?/package.di", "?/package.d" },
    names = Search.dotted,
  },
  loops = { foreach = each, foreach_reverse = each },
  namespace_completion = { root = true },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class", "struct" },
    method = "this",
    destructor_prefix = "~",
    declare = true,
    exclude = { "%f[%w_]abstract%s+class%f[%W]" },
  },
  embeddings = require("plugins.slp.languages.c.rules").embeddings,
  interface = {
    extension = "d",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "import", "import $module;" },
      { "class", "class $name extends $base {", "}" },
      { "class", "class $name {", "}" },
      { "function", "$result $name$generics$args;" },
      { "function", "$result $name$args;" },
      { "property", "$result $name;" },
    },
  },
  static_modifiers = { static = true },
  accessors = { ["."] = { members = "receiver" } },
  quotes = { { "`", "`" } },
  interpolation = {
    { quotes = { '"' }, prefix = "%f[%w_]i$", escape = "\\", { "$(", ")" } },
    { quotes = { "`" }, prefix = "%f[%w_]i$", { "$(", ")" } },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  inferred_types = { auto = true },
  imports = { import = true },
  generics = true,
  bases = { [":"] = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  package_keyword = "module",
  allow_bare = Access.implicit_members,
  name = "D",
  style = "typed",
  extra_patterns = {
    { pattern = "pragma%f[^%w_]", type = "attribute" },
  },
  comment = "//",
  block = { "/*", "*/" },
}
