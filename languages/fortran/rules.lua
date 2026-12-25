---Configure Fortran scopes, declarations and included source files.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local closers = { ["'"] = "'", ['"'] = '"' }
local contexts = {
  Imports.header("^%s*[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s*'()[^'\n]*()", closers),
  Imports.header('^%s*[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s*"()[^"\n]*()', closers),
}

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      project.add("build/dependencies", nil, ".", "include")
    end,
    literal = true,
    env = { "CPATH", "INCLUDE" },
    unix = { "/usr/local/include", "/usr/include" },
    files = { "?" },
    relative = true,
  },
  contexts = contexts,
  conditionals = require "plugins.slp.languages.c.conditionals",
  header_extensions = { f = true, f90 = true, f95 = true, inc = true },
  source_extensions = { f = true, f90 = true, f95 = true },
  imports = { include = Imports.from_headers(contexts, true) },
  interface = {
    extension = "f90",
    comment = "!>",
    ignore = "^end ",
    forms = {
      { "function", "$result function $name$args" },
      { "function", "subroutine $name$args" },
    },
  },
  types = "type",
  type_separator = "::",
  end_labels = true,
  typed_lines = {
    "^[Tt][Yy][Pp][Ee]%s*%(%s*([%w_]+)%s*%)[^:]*::%s*()([%w_]+)",
    "^([%w_]+)[^:]*::%s*()([%w_]+)",
  },
  allow_bare = Access.explicit_members,
  name = "Fortran",
  style = "code",
  comment = "!",
  functions = "function subroutine",
  fold = true,
  blocks = "end",
}
