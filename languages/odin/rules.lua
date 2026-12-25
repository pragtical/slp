---Describe Odin source imports and package declarations.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*import%s+[%w_]*%s*",
      quotes = '"',
      reject = ":",
      directories = true,
    },
    { "^%s*foreign%s+import%s+[%w_]*%s*", quotes = '"', reject = ":" },
  },
  import_search = Search.new {
    env = { "ODIN_ROOT" },
    folders = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      local collection, path = spec:match("^([%w_]+):(.+)$")
      if collection then return { collection .. "/" .. path, path } end
      return spec
    end,
    member = Search.members("odin"),
    probe = { args = { "root" }, parse = Search.lines },
  },
  loops = {
    ["for"] = {
      body = "{",
      separators = { ["in"] = true },
      skip = { ["&"] = true },
      ignore = { _ = true },
    },
  },
  namespace_completion = { root = false },
  construction = {
    patterns = { "%f[%w_]new%s*%(%s*" },
    separators = { ["."] = true },
    kinds = { "struct", "type", "union", "enum" },
  },
  embeddings = {
    { open = "//", close = "\n" },
    { open = "/%*", close = "%*/" },
    { open = "%f[%w_]asm%s*%b()[^{}]*{", close = "}", resolve = assembly },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "odin",
    comment = "//",
    header = true,
    ---Convert the captured module to its public import spelling.
    ---@param mod string
    finish_import = function(mod) return "core:" .. mod end,
    ignore = "^[};]+$",
    forms = {
      { "import", 'import "core:$module"' },
      { "module", "package $name", "" },
      { "function", "$name :: proc$args -> $result" },
      { "function", "$name :: proc$args" },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  type_bindings = { struct = true, enum = true, union = true },
  imports = { import = true },
  directory_modules = true,
  package_keyword = "package",
  allow_bare = Access.explicit_members,
  name = "Odin",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "function func fn def proc",
  blocks = "braces",
  receiver_list = true,
  trailing_types = true,
  raw_strings = true,
  ["binding"] = "proc",
}
