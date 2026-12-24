local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "\\include%s+", quotes = '"' } },
  import_search = Search.new {
    env = { "LILYPOND_DATADIR/ly" },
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
