---Configure typed shader declarations and GLSL preprocessing.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local c = require "plugins.slp.languages.c.rules"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    literal = true,
    env = { "VULKAN_SDK/Include", "INCLUDE" },
    files = { "?" },
    relative = true,
  },
  interface = {
    extension = "glsl",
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
  revision = 1,
  contexts = c.contexts,
  header_extensions = { glsl = true, frag = true, vert = true },
  imports = { ["#"] = c.imports.directive },
  conditionals = c.conditionals,
  extra_patterns = { c.macro_pattern },
  reference_roles = c.reference_roles,
  reference_imports = c.reference_imports,
  doc_comments = c.doc_comments,
  allow_bare = Access.explicit_members,
  name = "GLSL",
  style = "typed",
  control = "return if else do switch while for sizeof case discard",
  comment = "//",
  block = { "/*", "*/" },
}
