---Describe AutoHotkey v1 syntax and file inclusion.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*#include%s*,?%s+",
      "^%s*#includeagain%s*,?%s+",
      quotes = "",
      backslash = true,
      bare = "[%w_+./\\%-]*",
      fold = true,
    },
  },
  import_search = Search.new {
    literal = Search.members("ahk"),
    files = { "?", "?.ahk", "Lib/?.ahk" },
    relative = true,
    env = { "USERPROFILE/Documents/AutoHotkey/Lib" },
  },
  imports = {
    ["#"] = Imports.literal(
      "^%s*#[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s*,?%s*<([^>]+)>",
      "^%s*#[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s*,?%s*([^;]-%.%w+)%s*$"
    ),
  },
  loops = { ["for"] = { separators = { ["in"] = true }, line_start = true } },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = "__New",
  },
  -- Legacy command parameters expand %name%. An expression string is literal.
  interpolation = {
    {
      quotes = { '"' },
      prefix = "^%s*[%w_]+%s*,[^()]*$",
      escape = "`",
      { "%", "%", names = true },
    },
  },
  function_line = "%)%s*{",
  name = "AutoHotkey",
  style = "code",
  comment = ";",
  functions = "function func fn def proc",
  fold = true,
  blocks = "braces",
}
