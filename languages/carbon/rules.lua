---Configure Carbon declarations and member visibility.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    files = { "?.carbon" },
    names = Search.dotted,
  },
  namespace_completion = {
    ---Check the fully qualified name against the visibility policy.
    ---@param full string
    allow = function(full) return full == "Core" end,
  },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    import = function(text, add)
      local name = text:match([[^%s*import%s+[%w_]*%s*library%s+"([^"]+)"]])
      if name then
        add(name)
      else
        Imports.parse(text, add)
      end
    end,
  },
  import_context = Imports.root_context(
    "[;{}]",
    { import = true, package = true }
  ),
  interface = {
    extension = "carbon",
    comment = "//",
    ignore = "^}$",
    forms = {
      { "import", 'import Core library "$module";' },
      { "namespace", "namespace $name;" },
      { "class", "abstract class $name {", "}" },
      { "class", "class $name$args {", "}" },
      { "class", "class $name {", "}" },
      { "interface", "interface $name$args {", "}" },
      { "interface", "interface $name {", "}" },
      { "constraint", "constraint $name$args {", "}" },
      { "constraint", "constraint $name {", "}" },
      { "type", "alias $name = $result;" },
      { "type", "let $name: $result;" },
      { "function", "fn $name[$arguments]$args -> $result;" },
      { "function", "fn $name[$arguments]$args;" },
      { "function", "fn $name$args -> $result;" },
      { "function", "fn $name$args;" },
    },
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" then
        if tag.scope then
          tag.kind = "method"
          tag.extra.static = not tag.signature:find("self")
        else
          tag.scope = "Core"
        end
      end
    end,
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  package_keyword = "package",
  receiver_group = { "[", "]", "self" },
  receivers = { Self = "owner", self = "owner" },
  generics = true,
  name = "Carbon",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
}
