local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]import%s*%(?%s*",
      quotes = '"',
      modules = Imports.module_paths("/", ".ms"),
    },
  },
  import_search = Search.new {
    env = { "MS_IMPORT_PATH" },
    packages = function(project) project.add("lib") end,
    files = { "?.ms" },
    relative = true,
  },
  imports = { import = Imports.literal('^%s*import%s*%(?%s*"([^"]+)"') },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "variable" },
    allow = function(tag)
      local text = tag.declaration
      return text and (text:find("=%s*{") or text:find("=%s*new%s"))
    end,
  },
  returns = { keyword = "return" },
  literals = {
    string = "string",
    array = "list",
    object = "map",
    object = "map",
    integer = "number",
    float = "number",
    boolean = "number",
  },
  bases = { extends = true, is = true },
  name = "MiniScript",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "function func fn def proc",
  blocks = "end",
  ["binding"] = "function",
}
