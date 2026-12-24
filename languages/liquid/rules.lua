---Identify Liquid template regions and surrounding markup.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local snippet = Imports.module_paths("/", ".liquid")

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "{%%%-?%s*render%s+",
      "{%%%-?%s*include%s+",
      ---Set search roots and insertion rules for this path operand.
      ---@param paths table
      ---@param partial string
      ---@param quote string
      configure = function(paths, partial, quote)
        snippet(paths, partial, quote)
        paths.directory = "snippets/" .. paths.directory
        paths.rooted, paths.parents = true, false
      end,
    },
  },
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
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
