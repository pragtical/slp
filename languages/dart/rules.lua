---Configure Dart declarations, string fields and package imports.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]import%s+",
      "%f[%w_]export%s+",
      "%f[%w_]part%s+",
      reject = "[$:]",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.dart.pub",
    literal = Search.members("dart"),
    env = { "DART_SDK/lib", "FLUTTER_ROOT/bin/cache/dart-sdk/lib" },
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      local package, path = spec:match("^package:([%w_]+)/(.+)$")
      if package then
        return { package .. "/lib/" .. path, package .. "/" .. path }
      end
      local sdk = spec:match("^dart:([%w_]+)$")
      if sdk then return sdk .. "/" .. sdk .. ".dart" end
      if spec:match("%.dart$") then return spec end
    end,
  },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["in"] = true },
      typed = true,
      qualifier = ".",
      skip = { var = true, final = true },
    },
  },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = true,
    declare = true,
    direct = true,
  },
  interface = {
    extension = "dart",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    ---@param item table
    finish = function(tag, item)
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
      if tag.inherits then
        tag.inherits = tag.inherits:gsub(" implements ", ", ")
      end
      if tag.kind == "constructor" then
        tag.typeref = tag.scope
        local name = tag.name:match("%.([%w_]+)$")
        if name then
          tag.col = tag.col + #tag.name - #name
          tag.name = name
        end
      elseif tag.kind == "module" and tag.name ~= "core" then
        local path = "dart:" .. tag.name
        tag.extra.requires =
          { module = path, statement = "import '" .. path .. "';" }
      end
      if tag.typeref then
        if tag.typeref:match("^static ") then
          tag.extra.static = true
          tag.typeref = tag.typeref:sub(8)
        end
        tag.typeref = tag.typeref:gsub("^const ", "")
      end
    end,
    forms = {
      { "import", "import '$module';" },
      { "class", "class $name extends $base {", "}" },
      { "class", "class $name implements $base {", "}" },
      { "class", "class $name {", "}" },
      { "module", "library $name;" },
      { "enum", "enum $name {", "}" },
      { "extension", "extension type $name {", "}" },
      { "extension", "extension $name {", "}" },
      { "type", "typedef $name = $result;" },
      { "constructor", "$name$args;", static = true },
      { "function", "$result $name<$arguments>$args;" },
      { "function", "$result $name$args;" },
      { "property", "$result $name;" },
    },
  },
  static_modifiers = { static = true },
  accessors = {
    ["."] = { members = "receiver" },
    ["?."] = { receiver = "instance", members = "instance" },
  },
  quotes = { { '"""', '"""', "\\" }, { "'''", "'''", "\\" } },
  interpolation = {
    {
      quotes = { '"""', "'''", '"', "'" },
      exclude = "%f[%w_]r$",
      escape = "\\",
      { "${", "}" },
      { "$", names = true },
    },
  },
  returns = {
    keyword = "return",
    stop = "^(.-)%s*[;}]",
    patterns = { "^([%u][%w_.]*)%s*%b()$" },
  },
  inferred_types = { var = true, final = true },
  imports = { import = true, export = true, part = true },
  generics = true,
  bases = { extends = true, implements = true, with = true },
  literals = {
    string = "String",
    array = "List",
    object = "Map",
    integer = "int",
    float = "double",
    boolean = "bool",
  },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  doc_comments = {
    lines = { "///" },
    blocks = { { "/**", "*/", "^%*?%s*" } },
    markers = { "[" },
    inline = true,
    tags = {
      [""] = {
        "Link to a parameter of this declaration.",
        "/// Split [text] into lines.",
        target = "parameter",
        prefixes = { "" },
        repeatable = true,
      },
    },
  },
  allow_bare = Access.implicit_members,
  name = "Dart",
  style = "typed",
  extra_patterns = {
    { pattern = "@pragma%f[^%w_]", type = "attribute" },
  },
  comment = "//",
  block = { "/*", "*/" },
}
