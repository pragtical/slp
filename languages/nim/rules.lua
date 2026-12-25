---Map Nim declarations and imports to source modules.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline

local routines = {}
for _, keyword in ipairs { "proc", "func", "template", "iterator", "macro" } do
  routines[#routines + 1] = { "function", keyword .. " $name*$args: $result" }
  routines[#routines + 1] = { "function", keyword .. " $name*$args" }
end
-- Match the export marker before the more permissive plain name.
routines[#routines + 1] = { "function", "proc $name$args: $result" }

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*include%s+", "^%s*import%s+", quotes = '"' } },
  import_search = Search.new {
    packages = require "plugins.slp.languages.nim.nimble",
    env = { "NIM_LIB_PREFIX/lib" },
    unix = {
      "/usr/lib/nim/lib",
      "/usr/lib/nim/lib/pure",
      "/usr/local/lib/nim/lib",
    },
    files = { "?.nim", "?/?.nim" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return { spec, (spec:gsub("^std/", "")) } end,
  },
  loops = {
    ["for"] = {
      line_start = true,
      block = true,
      separators = { ["in"] = true },
      skip = { ["("] = true, [")"] = true },
      ignore = { _ = true },
    },
  },
  embeddings = {
    { open = "#", close = "\n" },
    { open = '%f[%w_]asm%s*"""', close = '"""', resolve = assembly },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "nim",
    comment = "##",
    header = true,
    ---Convert the captured module to its public import spelling.
    ---@param mod string
    finish_import = function(mod) return "" .. mod end,
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" and tag.scope == "string" then
        tag.kind = "method"
      end
    end,
    forms = {
      { "import", "import std/$module" },
      { "module", "module $name", "" },
      { "class", "type $name = object", "" },
      { "property", "$name: $result" },
      table.unpack(routines),
    },
  },
  quotes = { { '"""', '"""', "\\" } },
  interpolation = {
    {
      quotes = { '"""', '"' },
      prefix = "%f[%w_]fmt$",
      escapes = { "{{" },
      { "{", "}", format = "[:]" },
    },
    {
      quotes = { '"""', '"' },
      prefix = "&%s*$",
      escape = "\\",
      escapes = { "{{" },
      { "{", "}", format = "[:]" },
    },
  },
  returns = { keyword = "return" },
  imports = { import = true },
  allow_bare = Access.explicit_members,
  name = "Nim",
  style = "code",
  comment = "#",
  block = { "#[", "]#" },
  functions = "proc func iterator method macro template converter",
  blocks = "indent",
}
