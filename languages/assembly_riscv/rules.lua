---Scan RISC-V labels and assembler include directives.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local Records = require "plugins.slp.scanners.records"

local rules = require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*%.include%s+", quotes = '"' } },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["."] = Imports.literal('^%s*%.include%s+"([^"]+)"') },
  records = {
    { "label", "^()([%w_%.%$]+):" },
    { "macro", "^%.macro%s+()([%w_]+)" },
    { "constant", "^%.e[q]?u?%s+()([%w_]+)" },
  },
  name = "RISC-V Assembly",
  style = "assembly",
  comment = "#",
}

-- Short mnemonics can be complete after two letters. Replace a whole
-- mnemonic at the start of a line or immediately after a label.
rules.completion_site =
  Records.word_site("[%w_%.]", { "^%s*$", "^%s*[%w_%.$]+:%s*$" }, 2)

return rules
