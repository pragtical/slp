---Configure Haxe declarations and installed library lookup.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

---A map iteration uses an arrow between the key and value.
---@param s slp.scanner
---@param bind function
local function iteration_targets(s, _, bind)
  if s:peek().text ~= "(" or s:peek(2).role ~= "name" then return end
  bind(s:peek(2))
  if s:peek(3).text == "in" then return 4 end
  if
    s:peek(3).text == "="
    and s:peek(4).text == ">"
    and s:peek(5).role == "name"
    and s:peek(6).text == "in"
  then
    bind(s:peek(5))
    return 7
  end
end

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.haxe.haxelib",
    env = { "HAXE_STD_PATH" },
    unix = { "/usr/share/haxe/std", "/usr/local/share/haxe/std" },
    files = { "?.hx" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
  },
  loops = {
    ["for"] = {
      close = ")",
      body = "{",
      targets = iteration_targets,
    },
  },
  namespace_completion = { root = true },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = "new",
  },
  interface = {
    extension = "hx",
    block = { "/**", "*/", true },
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    ---@param item table
    finish = function(tag, item)
      if item.arguments then
        tag.signature = "<" .. item.arguments .. ">" .. tag.signature
      end
      if tag.kind == "enummember" then tag.typeref = tag.scope end
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "import", "import $module;" },
      { "enum", "enum $name {", "}" },
      {
        "method",
        "static function $name<$arguments>$args: $result",
        static = true,
      },
      { "method", "static function $name$args: $result", static = true },
      { "property", "static var $name: $result", static = true },
      { "class", "class $name : $base {", "}" },
      { "class", "class $name {", "}" },
      { "module", "object $name {", "}" },
      { "function", "function $name<$arguments>$args: $result" },
      { "function", "function $name$args: $result" },
      { "property", "var $name: $result" },
      { "enummember", "$name$args;", static = true },
      { "enummember", "$name;", static = true },
    },
  },
  static_modifiers = { static = true },
  accessors = {
    ["."] = { members = "receiver" },
    ["?."] = { members = "receiver" },
  },
  interpolation = {
    {
      quotes = { "'" },
      escapes = { "$$" },
      { "${", "}" },
      { "$", names = true },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = { import = true },
  generics = true,
  literals = {
    string = "String",
    array = "Array",
    integer = "Int",
    float = "Float",
    boolean = "Bool",
  },
  bases = { extends = true, is = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  package_keyword = "package",
  doc_comments = require("plugins.slp.languages.java.comments") {},
  allow_bare = Access.implicit_members,
  name = "Haxe",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "function",
  blocks = "braces",
}
