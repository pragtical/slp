local Search = require "plugins.slp.importsearch"
local c = require "plugins.slp.languages.c.rules"
local cpp = require "plugins.slp.languages.cpp.rules"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    literal = true,
    env = { "VULKAN_SDK/Include", "INCLUDE" },
    files = { "?" },
    relative = true,
  },
  namespace_completion = { root = true, enclosing = true },
  static_modifiers = { static = true },
  display = { static = "::" },
  accessors = {
    ["::"] = { receiver = "type", members = "type" },
  },
  interface = {
    extension = "hlsl",
    comment = "///",
    ignore = "^[};]+$",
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
  revision = 1,
  contexts = c.contexts,
  header_extensions = { hlsl = true, hlsli = true },
  source_extensions = { hlsl = true },
  callable_scope = cpp.callable_scope,
  signature_key = c.signature_key,
  imports = { ["#"] = c.imports.directive },
  conditionals = c.conditionals,
  extra_patterns = { c.macro_pattern },
  reference_roles = c.reference_roles,
  reference_imports = c.reference_imports,
  inferred_types = { auto = true },
  doc_comments = c.doc_comments,
  name = "HLSL",
  style = "typed",
  comment = "//",
  block = { "/*", "*/" },
}
