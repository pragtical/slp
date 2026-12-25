---Describe Julia module imports and local include paths.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

---Record the module path before a list of explicitly imported names.
---@param text string
---@param add function
local function module_import(text, add)
  Imports.parse((text:gsub(":.*$", "")), add)
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]include%s*%(%s*",
      quotes = '"',
      trailing = "%)%s*$",
      reject = "%$",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.julia.depot",
    env = { "JULIA_LOAD_PATH", "HOME/.julia/dev", "USERPROFILE/.julia/dev" },
    files = { "?.jl" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      local path = Search.dotted(spec)
      if not path then return end
      local package = path:match("^[^/]+")
      if package then return { package .. "/src/" .. package, path } end
    end,
  },
  loops = {
    ["for"] = {
      line_start = true,
      block = true,
      separators = { ["in"] = true, ["="] = true },
      skip = { ["("] = true, [")"] = true },
    },
  },
  embeddings = {
    { open = "#=", close = "=#" },
    { open = "#", close = "\n" },
    { open = '%f[%w_]i?cxx"""', close = '"""', language = "C++" },
    { open = '%f[%w_]py"""', close = '"""', language = "Python" },
    { open = '%f[%w_]js"""', close = '"""', language = "JavaScript" },
    { open = '%f[%w_]md"""', close = '"""', language = "Markdown" },
    { open = '"""', close = '"""', escape = "\\" },
    { open = '"', close = '"', escape = "\\" },
  },
  construction = {
    kinds = { "struct" },
    method = true,
    direct = true,
  },
  interface = {
    extension = "jl",
    block = { '"""', '"""' },
    header = true,
    ignore = "^[};]+$",
    forms = {
      { "import", "using $module" },
      { "function", "$name$args::$result" },
    },
  },
  quotes = { { '"""', '"""', "\\" }, { "`", "`", "\\" } },
  interpolation = {
    {
      quotes = { '"""', '"', "`" },
      exclude = "[%w_]$",
      escape = "\\",
      { "$(", ")" },
      { "$", names = true },
    },
  },
  returns = { keyword = "return", patterns = { "^([%u][%w_.]*)%s*%b()$" } },
  imports = { using = module_import, import = module_import },
  function_line = "%)%s*=",
  expression_body = "=",
  allow_bare = Access.explicit_members,
  name = "Julia",
  style = "code",
  comment = "#",
  block = { "#=", "=#" },
  functions = "function macro",
  blocks = "end",
}
