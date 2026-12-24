local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "#import%s+", "#include%s+", quotes = '"', reject = "^@" } },
  import_search = Search.new {
    packages = require "plugins.slp.languages.typst.packages",
    literal = true,
    files = { "?" },
    relative = true,
    names = function(spec)
      if spec:sub(1, 1) ~= "@" then return spec end
      local scope, version =
        spec:match("^@([%w_-]+/[%w_-]+):(%d+%.%d+%.%d+[%w.-]*)$")
      if scope then return scope .. "/" .. version end
    end,
  },
  imports = {
    ["#"] = Imports.literal(
      '^%s*#import%s+"([^"]+)"',
      '^%s*#include%s+"([^"]+)"'
    ),
  },
  embeddings = {
    labels = true,
    scan = require("plugins.slp.scanners.fences").scan,
    nested = { HTML = true, HEEx = true },
    fences = { "^%s*(```+)%s*([%w_+#%-]*)" },
    exact = true,
  },
  interface = {
    extension = "typ",
    comment = "///",
    ignore = "^[);}]+$",
    finish = function(tag)
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "class", "#let $name = (", ")" },
      { "function", "#let $name$args = $result" },
    },
  },
  levels = { heading = function(text) return #text:match("^=+") end },
  records = {
    { "function", "^#let%s+()([%w_%-]+)%s*(%b())" },
    { "variable", "^#let%s+()([%w_%-]+)" },
    { "heading", "^=+%s+()([^%c]+)" },
    { "label", "^<()([^>]+)>" },
  },
  name = "Typst",
  style = "sections",
  comment = "//",
  block = { "/*", "*/" },
}
