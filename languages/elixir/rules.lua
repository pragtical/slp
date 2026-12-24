---Recognize Elixir module declarations and dependency imports.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local Strings = require "plugins.slp.scanners.strings"

local parse_import = Imports.literal("^%s*%w+%s+([%w_.]+)")

local spec = {
  file_paths = {
    {
      "%f[%w_]Code%.require_file%s*%(?%s*",
      "%f[%w_]Code%.compile_file%s*%(?%s*",
      quotes = '"',
      reject = "#%{",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.elixir.mix",
    env = { "ELIXIR_HOME/lib/elixir" },
    unix = { "/usr/lib/elixir/lib/elixir", "/usr/local/lib/elixir/lib/elixir" },
    files = { "lib/?.ex", "?.ex" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      local path = Search.dotted(spec)
      if path then return (path:gsub("(%l)(%u)", "%1_%2"):lower()) end
    end,
  },
  imports = {
    ["alias"] = parse_import,
    ["import"] = parse_import,
    ["require"] = parse_import,
  },
  embeddings = {
    nested = { HEEx = true },
    { open = "#", close = "\n" },
    { open = '~H"""', close = '"""', language = "HEEx" },
    { open = '~H"', close = '"', language = "HEEx", escape = "\\" },
    { open = '"""', close = '"""', escape = "\\" },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "ex",
    block = { '@doc """', '"""' },
    blocks = { { '@moduledoc """', '"""', after = true, kind = "module" } },
    ignore = "^end$",
    forms = {
      { "module", "defmodule $name do", "end" },
      { "function", "@spec $name$args :: $result" },
    },
  },
  quotes = { { '"""', '"""', "\\" }, { "'''", "'''", "\\" } },
  interpolation = {
    {
      quotes = { "'''", '"""', '"', "'" },
      exclude = "~%u$",
      escape = "\\",
      { "#{", "}" },
    },
  },
  types = "defmodule defprotocol defimpl",
  expression_body = ",",
  name = "Elixir",
  style = "code",
  comment = "#",
  functions = "def defp defmacro",
  blocks = "end",
}

local delimiters = {
  { "{", "}" },
  { "(", ")" },
  { "[", "]" },
  { "<", ">" },
  { "/", "/" },
  { "|", "|" },
}
Strings.paired(spec, { "~s", "~c", "~w", "~r" }, delimiters, true)
Strings.paired(spec, { "~S", "~C", "~W", "~R" }, delimiters, false)

return require("plugins.slp.scanners.language").build(spec)
