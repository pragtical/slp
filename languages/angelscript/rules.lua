---Configure AngelScript types, object members and namespace access.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local contexts = {
  Imports.header('^%s*#%s*include%s*"()[^"\n]*()', { ['"'] = '"' }),
}

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  loops = {
    foreach = {
      open = "(",
      close = ")",
      body = "{",
      separators = { [":"] = true },
      typed = true,
      skip = { auto = true, const = true, ["@"] = true, ["&"] = true },
    },
  },
  namespace_completion = { root = true, enclosing = true, opened = true },
  contexts = contexts,
  conditionals = {
    marker = "#",
    ["if"] = "open",
    endif = "close",
    pragma = "skip",
  },
  header_extensions = { ["as"] = true, asc = true },
  imports = {
    ["#"] = Imports.from_headers(contexts, true),
    using = Imports.using,
  },
  construction = {
    kinds = { "class" },
    method = true,
    destructor_prefix = "~",
    declare = true,
    direct = true,
  },
  type_suffixes = { ["@"] = true },
  enum_kind = "enum",
  display = { static = "::" },
  accessors = {
    ["."] = { receiver = "instance", members = "instance" },
    ["::"] = {
      receiver = "type",
      root_kinds = {
        class = true,
        interface = true,
        enum = true,
        variable = true,
        ["function"] = true,
        prototype = true,
      },
      ---Refine the lookup to match the receiver before this operator.
      ---@param query slp.query
      ---@param index slp.index
      ---@param receiver? string
      context = function(_, query, index, receiver)
        return index:can_access_protected(query, query.qualified or receiver)
      end,
      ---Filter members for the active receiver and operator.
      ---@param tag slp.tag
      ---@param query slp.query
      allow = function(tag, query)
        return tag.kind == "enumerator"
          or query.access_context
            and (tag.kind == "method" or tag.kind == "prototype")
      end,
    },
  },
  interface = {
    extension = "as",
    comment = "///",
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "class", "class $name extends $base {", "}" },
      { "class", "class $name {", "}" },
      { "function", "$result $name$args;" },
      { "property", "$result $name;" },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  inferred_types = { auto = true },
  generics = true,
  bases = { [":"] = true },
  literals = {
    string = "string",
    array = "array",
    integer = "int",
    float = "double",
    boolean = "bool",
  },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  doc_comments = require "plugins.slp.languages.c.comments",
  allow_bare = Access.implicit_members,
  name = "AngelScript",
  style = "typed",
  -- The SDK registers throw as an ordinary function alongside getExceptionInfo.
  control = "return if else do switch while for foreach case try catch",
  comment = "//",
  block = { "/*", "*/" },
}
