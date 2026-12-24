---Configure Buzz namespaces, import paths and public declarations.

local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*import%s+",
      quotes = '"',
      reject = ":",
      ---Format an eligible directory entry for insertion into the path.
      ---@param entry string
      format = function(entry)
        if entry:match("/$") or entry:match("%.buzz$") then return entry end
      end,
    },
  },
  import_search = Search.new {
    env = { "BUZZ_PATH/lib/buzz", "BUZZ_PATH/lib", "BUZZ_PATH" },
    unix = { "/usr/local/lib/buzz", "/usr/lib/buzz" },
    files = { "?.buzz", "?/main.buzz" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      return { spec:gsub(":", "/"), (spec:gsub("^buzz:", "")) }
    end,
  },
  loops = {
    foreach = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["in"] = true },
    },
  },
  namespace_completion = { root = false },
  module_namespace = true,
  interface = {
    extension = "buzz",
    comment = "///",
    package = true,
    ignore = "^}$",
    forms = {
      { "module", "namespace $name;", "" },
      { "class", "export object $name {", "}" },
      { "enum", "export enum $name {", "}" },
      { "function", "export fun $name$args > $result;" },
      { "function", "export fun $name$args;" },
      { "method", "static fun $name$args > $result;", static = true },
      { "method", "static fun $name$args;", static = true },
      { "method", "fun $name$args > $result;" },
      { "method", "fun $name$args;" },
      { "method", "mut fun $name$args > $result;" },
      { "method", "mut fun $name$args;" },
      { "constant", "export final $name: $result;" },
      { "field", "$name: $result," },
      { "constant", "$name," },
    },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "module" then
        local path = "buzz:" .. tag.name
        tag.extra.requires =
          { module = path, statement = 'import "' .. path .. '";' }
      end
      tag.name = tag.name:gsub("::<.*$", "")
    end,
  },
  quotes = {
    { '$"', '"', "\\" },
    { '@"', '"', "\\" },
    { "`", "`", "\\" },
  },
  interpolation = {
    { quotes = { '"', "`" }, escape = "\\", { "{", "}" } },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = { import = true },
  package_keyword = "namespace",
  static_modifiers = { static = true },
  library_static = false,
  accessors = { ["."] = { members = "receiver" } },
  result_marker = ">",
  instance_fields = ".",
  receivers = { self = "owner", this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  doc_comments = {
    lines = { "///" },
    markers = { "@" },
    tags = {
      param = {
        "Describe an argument by name.",
        "/// @param text The input to split.",
        target = "parameter",
        param_pattern = "^([%w_]+)%s*%-?%s*(.*)",
      },
      ["return"] = {
        "Explain what the function returns.",
        "/// @return The lines in the buffer.",
        summary = "Returns",
      },
    },
  },
  name = "Buzz",
  style = "code",
  comment = "//",
  functions = "fun",
  blocks = "braces",
}
