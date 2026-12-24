---Configure the section scanner for LilyPond sources.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "\\include%s+", quotes = '"' } },
  import_search = Search.new {
    env = { "LILYPOND_DATADIR/ly" },
    ---Add search roots appropriate to the platform and environment.
    ---@param platform string
    ---@param variants? function
    roots = function(_, platform, _, variants)
      if variants and platform ~= "Windows" then
        variants("/usr/share/lilypond", "^%d+%.%d+", "/ly")
        variants("/usr/local/share/lilypond", "^%d+%.%d+", "/ly")
      end
    end,
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["\\"] = Imports.literal('^%s*\\include%s+"([^"]+)"') },
  record_blocks = { open = "{", close = "}" },
  records = {
    { "variable", "^()([%w_%-]+)%s*=" },
    { "section", "^\\()([%w_%-]+)%s*{" },
  },
  name = "LilyPond",
  style = "sections",
  comment = "%",
  block = { "%{", "%}" },
}
