---Recognize Kotlin type blocks and named call arguments.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Locals = require "plugins.slp.analysis.locals"

---Only val and var parameters introduce properties on the constructed object.
---@param tag slp.tag
---@param add function
local function properties(tag, add)
  if tag.kind ~= "class" then return end
  Locals.parameters(tag.signature, function(argument)
    local name = argument:match("%f[%a]va[lr]%s+([%w_]+)%s*:")
    if name then add(name, "property") end
  end)
end

---A leading run of dollars sets the minimum interpolation marker length.
---@param before string
local function marker(before)
  local dollars = before:match("(%$%$+)$")
  if not dollars then return true end
  return { { dollars .. "{", "}" }, { dollars, names = true } }
end

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require("plugins.slp.languages.java.packages")("kotlin"),
    env = { "CLASSPATH", "KOTLIN_HOME/src" },
    files = { "?.kt" },
    folders = { "?" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
    ---Translate the import spelling into candidate dependency names.
    ---@param spec string
    package_names = function(spec) return { Search.dotted(spec) } end,
    member = Search.members("kt"),
  },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["in"] = true },
      skip = { ["("] = true, [")"] = true },
      ignore = { _ = true },
    },
  },
  namespace_completion = { root = true },
  construction = {
    kinds = { "class" },
    method = "constructor",
    declare = true,
    direct = true,
  },
  interface = {
    extension = "kt",
    block = { "/**", "*/", true },
    header = true,
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    ---@param item table
    finish = function(tag, item)
      if item.receiver then
        local receiver = item.receiver:gsub("%b<>", ""):gsub("%?$", "")
        local path, name = tag.name:match("^(.*)%.([^.]+)$")
        if path then
          receiver = receiver .. "." .. path
          tag.name = name
          tag.col = tag.col + #path + 1
        end
        local companion = receiver:match("^(.-)%.Companion$")
        tag.scope = companion
          or receiver:match("^[%w_%.]+$")
          or receiver:match("([%w_]+)$")
        if companion or tag.kind == "constant" then tag.extra.static = true end
      elseif tag.name:find(".", 1, true) then
        tag.scope, tag.name = tag.name:match("^(.*)%.([^.]+)$")
        tag.col = tag.col + #tag.scope + 1
      end
      if tag.kind == "class" and tag.signature then tag.typeref = tag.name end
      local required = tag.extra.requires
      if required and required.statement:match("^package ") then
        local extension = item.receiver
          and tag.documentation
          and tag.documentation:match("@see ([%w_%.]+)%s*$")
        local path = extension
          or required.module .. "." .. (tag.scope or tag.name)
        tag.extra.requires = { module = path, statement = "import " .. path }
      end
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "import", "import $module" },
      { "import", "package $module" },
      { "function", "fun <$arguments> $receiver.$name$args: $result" },
      { "function", "fun <$arguments> $name$args: $result" },
      { "function", "fun $receiver.$name$args: $result" },
      { "property", "val <$arguments> $receiver.$name: $result" },
      { "property", "var <$arguments> $receiver.$name: $result" },
      { "property", "val $receiver.$name: $result" },
      { "property", "var $receiver.$name: $result" },
      { "property", "var $name: $result" },
      { "constant", "const val $receiver.$name: $result" },
      { "type", "typealias $name<$arguments> = $result" },
      { "type", "typealias $name = $result" },
      { "interface", "interface $name<$arguments> : $base {", "}" },
      { "interface", "interface $name<$arguments> {", "}" },
      { "interface", "interface $name : $base {", "}" },
      { "interface", "interface $name {", "}" },
      { "class", "class $name$args {", "}" },
      { "class", "class $name<$arguments> : $base {", "}" },
      { "class", "class $name<$arguments> {", "}" },
      { "class", "class $name : $base {", "}" },
      { "class", "class $name {", "}" },
      { "module", "object $name {", "}" },
      { "function", "fun $name$args: $result" },
      { "property", "val $name: $result" },
    },
  },
  parameter_labels = true,
  accessors = {
    ["."] = { members = "receiver" },
    ["?."] = { members = "receiver" },
  },
  static_scopes = { object = true, class = false, interface = false },
  ---Check whether this keyword introduces a type scope.
  ---@param word string
  ---@param s slp.scanner
  type_block = function(word, s)
    if word == "companion" and s:peek().text == "object" then
      s:take()
      if s:peek().role == "name" then s:take() end
      return true
    end
  end,
  quotes = { { '"""', '"""', "\\" } },
  interpolation = {
    {
      select = marker,
      quotes = { '"""' },
      { "${", "}" },
      { "$", names = true },
    },
    {
      select = marker,
      quotes = { '"' },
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
  imports = { import = true },
  keyword_separator = "=",
  keyword_suffix = " = ",
  ---Identify the name of an argument supplied by keyword.
  ---@param text string
  keyword_name = function(text) return text:match("^([%w_]+)%s*:") end,
  generics = true,
  constructor_params = true,
  literals = {
    string = "String",
    array = "Array",
    integer = "Int",
    float = "Double",
    boolean = "Boolean",
  },
  bases = { [":"] = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  package_keyword = "package",
  doc_comments = require("plugins.slp.languages.java.comments") {
    property = {
      "Document a property declared in the primary constructor.",
      "/** @property title Label shown to users. */",
      target = properties,
    },
    receiver = {
      "Describe the receiver of an extension.",
      "/** @receiver The collection to search. */",
    },
    constructor = {
      "Describe the primary constructor.",
      "/** @constructor Create an empty buffer. */",
    },
    sample = {
      "Reference a function containing example code.",
      "/** @sample examples.parse */",
    },
  },
  allow_bare = Access.implicit_members,
  name = "Kotlin",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fun",
  blocks = "braces",
}
