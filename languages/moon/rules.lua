---Track MoonScript receiver binding in arrow functions.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local lua = require "plugins.slp.languages.lua.rules"

local parse_import = Imports.literal(
  "^%s*import%s+.-%s+from%s+require%s+['\"]([^'\"]+)",
  "^%s*require%s*%(?%s*['\"]([^'\"]+)"
)

return require("plugins.slp.scanners.language").build {
  directory_modules = { init = true },
  file_paths = {
    lua.file_paths[1],
    {
      "%f[%w_]require%s*%(?%s*",
      exclude = "[.\\]$",
      trailing = "%)%s*$",
      modules = Imports.module_paths(".", ".moon", ".lua"),
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.lua.rocks",
    files = { "?.moon", "?/init.moon" },
    relative = true,
    names = Search.dotted,
  },
  imports = { ["import"] = parse_import, ["require"] = parse_import },
  loops = {
    ["for"] = {
      line_start = true,
      block = true,
      separators = { ["in"] = true, ["="] = true },
    },
  },
  accessors = { ["."] = lua.accessors["."], ["\\"] = lua.accessors[":"] },
  allow_bare = lua.allow_bare,
  ---Identify the arrow form that binds the enclosing receiver.
  ---@param s slp.scanner
  arrow_receiver = function(s)
    if s:peek().text == "=" and s:peek(2).text == ">" then return "self" end
  end,
  interpolation = {
    { quotes = { '"' }, escape = "\\", { "#{", "}" } },
  },
  receivers = { self = "owner", super = "base" },
  arrow_binding = true,
  bases = { extends = true },
  name = "MoonScript",
  style = "code",
  comment = "--",
  functions = "function func fn def proc",
  blocks = "indent",
}
