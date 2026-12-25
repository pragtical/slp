---Describe Hare declarations and module paths.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    env = { "HAREPATH" },
    unix = { "/usr/local/src/hare/stdlib", "/usr/src/hare/stdlib" },
    folders = { "?" },
    names = Search.qualified,
    member = Search.members("ha"),
  },
  module_namespace = true,
  accessors = { ["."] = { members = "instance" } },
  interface = {
    extension = "ha",
    comment = "//",
    header = true,
    ignore = "^[};]+$",
    forms = {
      { "import", "use $module;" },
      { "module", "export namespace $name {", "}" },
      { "function", "export fn $name$args $result;" },
    },
  },
  imports = { use = true },
  allow_bare = Access.explicit_members,
  name = "Hare",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
}
