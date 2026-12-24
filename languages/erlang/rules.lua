---Configure Erlang function records and include paths.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    { "^%s*%-include%s*%(%s*", quotes = '"', trailing = "%)%.%s*$" },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.erlang.rebar",
    literal = Search.members("hrl"),
    files = { "?" },
    relative = true,
    env = { "ERL_LIBS" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if spec:match("%.hrl$") then return spec end
      return { spec .. ".erl", "src/" .. spec .. ".erl" }
    end,
  },
  imports = {
    ["-"] = Imports.literal(
      '^%s*%-include_lib%s*%(%s*"([^"]+)"',
      '^%s*%-include%s*%(%s*"([^"]+)"',
      "^%s*%-import%s*%(%s*([%w_]+)%s*,"
    ),
  },
  module_namespace = true,
  interface = {
    extension = "erl",
    block = { '-doc """', '""".' },
    ignore = "^[};]+$",
    forms = {
      { "module", "-module($name).", "" },
      { "function", "-spec $name$args -> $result." },
    },
  },
  records = {
    { "module", "^%-module%s*%(%s*()([%w_]+)" },
    { "macro", "^%-define%s*%(%s*()([%w_]+)" },
    { "record", "^%-record%s*%(%s*()([%w_]+)" },
    { "type", "^%-type%s+()([%w_]+)" },
    { "function", "^()([%a_][%w_]*)%s*(%b())%s*%->" },
    { "function", "^()([%a_][%w_]*)%s*(%b())%s*when%s" },
  },
  name = "Erlang",
  style = "functional",
  comment = "%",
}
