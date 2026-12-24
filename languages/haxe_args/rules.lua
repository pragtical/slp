---Complete Haxe compiler arguments and paths in build files.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*",
      quotes = "",
      bare = "[%w_+./%-]*",
      reject = "^%-",
      ---Set search roots and insertion rules for this path operand.
      ---@param partial string
      configure = function(_, partial) return partial ~= "" end,
      ---Format an eligible directory entry for insertion into the path.
      ---@param entry string
      format = function(entry)
        if entry:match("/$") or entry:match("%.hxml$") then return entry end
      end,
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.haxe.haxelib",
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["name"] = Imports.literal("^%s*([%w_./%-]+%.hxml)%s*$") },
  records = {
    { "class", "^%-main%s+()(%S+)" },
    { "class", "^%-%-main%s+()(%S+)" },
    { "variable", "^%-D%s+()([%w_%-]+)" },
    { "directive", "^()(%S+)" },
  },
  name = "Haxe Compiler Arguments",
  style = "config",
  comment = "#",
}
