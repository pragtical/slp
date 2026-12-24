---Use shell declaration and command rules in PKGBUILD files.

local sh = require "plugins.slp.languages.sh.rules"

return require("plugins.slp.scanners.language").build {
  file_paths = sh.file_paths,
  import_search = sh.import_search,
  loops = sh.loops,
  commands = sh.commands,
  code_fence = sh.code_fence,
  embeddings = sh.embeddings,
  interpolation = sh.interpolation,
  string_context = sh.string_context,
  imports = sh.imports,
  name = "PKGBUILD",
  style = "shell",
  comment = "#",
}
