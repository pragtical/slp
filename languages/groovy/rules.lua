---Describe Groovy imports, members and interpolated expressions.

local Access = require "plugins.slp.analysis.access"
local Imports = require "plugins.slp.analysis.imports"
local Search = require "plugins.slp.libraries.importsearch"

---Recognize a dotted expression inside a GString.
---@param text string
local function dotted(text)
  if text:match("^[%w_]*$") then return { names = true, partial = text } end
  if text:match("^[%w_]+%.[%w_.]*$") then
    return { members = { property = true, field = true } }
  end
end

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require("plugins.slp.languages.java.packages")("groovy"),
    env = { "CLASSPATH", "GROOVY_HOME/src" },
    files = { "?.groovy" },
    folders = { "?" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
    ---Translate the import spelling into candidate dependency names.
    ---@param spec string
    package_names = function(spec) return { Search.dotted(spec) } end,
    member = Search.members("groovy"),
  },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["in"] = true, [":"] = true },
      typed = true,
      qualifier = ".",
      skip = { def = true },
    },
  },
  namespace_completion = { root = true },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = true,
    declare = true,
    exclude = { "%f[%w_]abstract%s+class%f[%W]" },
  },
  interface = {
    extension = "groovy",
    block = { "/**", "*/", true },
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
      if tag.typeref and tag.typeref:match("^static ") then
        tag.extra.static = true
        tag.typeref = tag.typeref:sub(8)
      end
    end,
    forms = {
      { "import", "import $module;" },
      { "class", "class $name extends $base {", "}" },
      { "class", "class $name {", "}" },
      { "function", "$result $name$args;" },
      { "property", "$result $name;" },
    },
  },
  static_modifiers = { static = true },
  accessors = {
    ["."] = { members = "receiver" },
    ["?."] = { members = "receiver" },
    ["*."] = { members = "instance", receiver = "instance" },
  },
  quotes = { { "$/", "/$" }, { '"""', '"""', "\\" }, { "'''", "'''", "\\" } },
  interpolation = {
    {
      quotes = { "$/" },
      escapes = { "$$", "$/" },
      { "${", "}" },
      { "$", context = dotted },
    },
    {
      quotes = { '"""', '"' },
      escape = "\\",
      { "${", "}" },
      { "$", context = dotted },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  inferred_types = { var = true, def = true },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    import = function(text, add)
      Imports.parse((text:gsub("^(%s*import%s+)static%s+", "%1")), add)
    end,
  },
  generics = true,
  bases = { extends = true, implements = true },
  literals = {
    string = "String",
    array = "List",
    object = "Map",
    integer = "Integer",
    float = "BigDecimal",
    boolean = "Boolean",
  },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  package_keyword = "package",
  doc_comments = require("plugins.slp.languages.java.comments") {
    deprecated = {
      "Identify a replacement API.",
      "/** @deprecated Use {@link #read()} instead. */",
    },
    version = { "Record a class or interface version.", "/** @version 1.2 */" },
  },
  allow_bare = Access.implicit_members,
  name = "Groovy",
  style = "typed",
  comment = "//",
  block = { "/*", "*/" },
}
