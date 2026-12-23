local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = function(project) project.add("snippets") end,
    files = { "snippets/?.liquid", "?.liquid" },
    relative = true,
  },
  imports = {
    ["{"] = Imports.literal(
      "^%s*{%%%-?%s*render%s+['\"]([^'\"]+)['\"]",
      "^%s*{%%%-?%s*include%s+['\"]([^'\"]+)['\"]"
    ),
  },
  embeddings = require("plugins.slp.languages.html.rules").embeddings,
  interpolation = {
    { unquoted = true, quotes = { '"', "'" }, { "{{", "}}" }, { "{%", "%}" } },
  },
  name = "Liquid",
  style = "markup",
  block = { "<!--", "-->" },
  markup = require("plugins.slp.languages.html.rules").markup,
}
