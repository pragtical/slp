---Recognize Bend declarations and module imports.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local parse_import = Imports.literal("^%s*%w+%s+([%w_/%-]+)")

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    files = { "?.bend", "?/mod.bend" },
    relative = true,
  },
  imports = { ["import"] = parse_import, ["from"] = parse_import },
  interface = {
    extension = "bend",
    comment = "#",
    forms = {
      { "function", "def $name$args -> $result:" },
      { "function", "def $name$args:" },
      { "class", "type $name<$arguments> is $result:" },
      { "class", "type $name is $result:" },
      { "type", "law $name:" },
    },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      local scope, name = tag.name:match("^(.*)%.([^.]+)$")
      if name then
        tag.name, tag.scope, tag.col = name, scope, tag.col + #scope + 1
      end
      if tag.kind == "class" then
        tag.name = tag.name:gsub("<.*$", "")
        tag.container = tag.name
      end
    end,
  },
  name = "Bend",
  style = "code",
  comment = "#",
  functions = "def",
  blocks = "indent",
}
