---Configure OpenSCAD declarations and included library files.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local closers = { ["<"] = ">" }
local contexts = {
  Imports.header("^%s*include%s*<()[^>\n]*()", closers),
  Imports.header("^%s*use%s*<()[^>\n]*()", closers),
}

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    literal = true,
    env = {
      "OPENSCADPATH",
      "HOME/.local/share/OpenSCAD/libraries",
      "USERPROFILE/Documents/OpenSCAD/libraries",
    },
    unix = {
      "/usr/local/share/openscad/libraries",
      "/usr/share/openscad/libraries",
    },
    files = { "?" },
    relative = true,
  },
  contexts = contexts,
  header_extensions = { scad = true },
  imports = {
    include = Imports.from_headers(contexts, true),
    use = Imports.from_headers(contexts),
  },
  name = "OpenSCAD",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "module function",
  blocks = "braces",
}
