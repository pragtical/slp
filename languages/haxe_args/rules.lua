local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*",
      quotes = "",
      bare = "[%w_+./%-]*",
      reject = "^%-",
      configure = function(_, partial) return partial ~= "" end,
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
