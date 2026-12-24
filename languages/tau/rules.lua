---Describe Tau declarations and module import forms.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]import%s*%(%s*",
      quotes = '"',
      modules = Imports.module_paths("/", ".tau"),
    },
  },
  import_search = Search.new { files = { "?.tau" }, relative = true },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    ["name"] = function(text, add)
      local alias, spec =
        text:match('^%s*([%w_]+)%s*=%s*import%s*%(%s*"([^"]+)"')
      if alias then add(spec, alias) end
    end,
  },
  interface = {
    extension = "tau",
    comment = "#",
    package = true,
    forms = {
      { "module", '$name = import("$module")', "" },
      { "function", "$name = fn$args {}" },
      { "constant", "$name = $result" },
    },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    ---@param item table
    finish = function(tag, item)
      if item.module then
        tag.extra.requires = {
          module = item.module,
          statement = tag.name .. ' = import("' .. item.module .. '")',
        }
      end
    end,
  },
  interpolation = {
    { quotes = { '"' }, escape = "\\", escapes = { "{{" }, { "{", "}" } },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  binding = "fn",
  name = "Tau",
  style = "code",
  comment = "#",
  functions = "fn",
  blocks = "braces",
}
