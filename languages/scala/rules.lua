---Describe Scala declarations and module lookup.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require("plugins.slp.languages.java.packages")("scala"),
    env = { "CLASSPATH", "SCALA_HOME/src" },
    files = { "?.scala" },
    folders = { "?" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
    ---Translate the import spelling into candidate dependency names.
    ---@param spec string
    package_names = function(spec) return { Search.dotted(spec) } end,
    member = Search.members("scala"),
  },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["<"] = true },
      tail = { "-" },
      skip = { ["("] = true, [")"] = true },
      ignore = { _ = true },
    },
  },
  namespace_completion = { root = true, current = true, opened = true },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = true,
    direct = true,
    exclude = { "%f[%w_]abstract%s+class%f[%W]" },
  },
  interface = {
    extension = "scala",
    block = { "/**", "*/", true },
    header = true,
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" and tag.scope and tag.scope ~= "Source" then
        tag.kind = "method"
      end
    end,
    forms = {
      { "import", "import $module" },
      { "class", "class $name : $base {", "}" },
      { "class", "class $name {", "}" },
      { "module", "object $name {", "}" },
      { "function", "def $name$args: $result" },
      { "function", "def $name$signature: $result" },
      { "property", "val $name: $result" },
    },
  },
  accessors = { ["."] = { members = "receiver" } },
  static_scopes = { object = true, class = false, trait = false },
  quotes = { { '"""', '"""', "\\" } },
  interpolation = {
    {
      quotes = { '"""', '"' },
      prefix = "%f[%a][%a_][%w_]*$",
      escapes = { "$$" },
      { "${", "}" },
      { "$", names = true },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = { import = true },
  generics = true,
  constructor_params = true,
  literals = {
    string = "String",
    array = "Array",
    integer = "Int",
    float = "Double",
    boolean = "Boolean",
  },
  bases = { extends = true, with = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  package_keyword = "package",
  doc_comments = require("plugins.slp.languages.java.comments") {
    note = { "Add a usage note.", "/** @note Indices start at zero. */" },
    example = {
      "Show a use of this declaration.",
      "/** @example parse(input) */",
    },
  },
  allow_bare = Access.implicit_members,
  name = "Scala",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "def",
  blocks = "braces",
}
