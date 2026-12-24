---Recognize Haskell definitions and imported modules.

local Imports = require "plugins.slp.analysis.imports"
local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.hs.cabal",
    files = { "?.hs", "src/?.hs" },
    names = Search.dotted,
  },
  interface = {
    extension = "hs",
    comment = "-- |",
    header = true,
    ignore = "^[};]+$",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if not tag.signature then return end
      local params = {}
      local result = tag.signature
      while result:find(" -> ", 1, true) do
        local arg, tail = result:match("^(%b()) %-> (.*)")
        if not arg then
          arg, tail = result:match("^(.-) %-> (.*)")
        end
        params[#params + 1] = arg
        result = tail
      end
      tag.signature = "(" .. table.concat(params, ", ") .. ")"
      tag.typeref = result
    end,
    forms = {
      { "import", "import $module" },
      { "module", "module $name where", "" },
      { "function", "$name :: $signature" },
    },
  },
  records = {
    { "module", "^module%s+()([%w_.]+)" },
    { "type", "^data%s+()([%w_]+)" },
    { "type", "^newtype%s+()([%w_]+)" },
    { "type", "^type%s+()([%w_]+)" },
    { "class", "^class%s+()([%w_]+)" },
    { "function", "^()([%a_][%w_']*)%s+%:%:" },
    { "function", "^()([%a_][%w_']*)%s+[^=]*=" },
  },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    import = function(text, add)
      Imports.parse((text:gsub("^(%s*import%s+)qualified%s+", "%1")), add)
    end,
  },
  single_quotes = false,
  name = "Haskell",
  conditionals = require "plugins.slp.languages.c.conditionals",
  style = "functional",
  comment = "--",
  block = { "{-", "-}" },
}
