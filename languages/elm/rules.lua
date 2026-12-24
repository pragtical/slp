---Configure functional declarations and Elm module lookup.

local Search = require "plugins.slp.libraries.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.elm.packages",
    files = { "?.elm", "src/?.elm" },
    names = Search.dotted,
  },
  interface = {
    extension = "elm",
    comment = "--",
    header = true,
    ignore = "^[};]+$",
    block = { "{-|", "-}" },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "module" then
        tag.extra.requires =
          { module = tag.name, statement = "import " .. tag.name }
      end
      if not tag.signature then return end
      if not tag.signature:find(" -> ", 1, true) then
        tag.kind, tag.typeref, tag.signature = "constant", tag.signature, nil
        return
      end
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
      { "module", "module $name exposing (..)", "" },
      { "function", "$name : $signature" },
    },
  },
  records = {
    { "module", "^module%s+()([%w_.]+)" },
    { "type", "^type%s+alias%s+()([%w_]+)" },
    { "type", "^type%s+()([%w_]+)" },
    { "function", "^()([%a_][%w_]*)%s+[^=]*=" },
  },
  imports = { import = true },
  name = "Elm",
  style = "functional",
  block = { "{-", "-}" },
  comment = "--",
}
