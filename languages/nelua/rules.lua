---Adapt Lua rules to Nelua declarations and module lookup.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local lua = require "plugins.slp.languages.lua.rules"

local rules = {}
for key, value in pairs(lua) do
  rules[key] = value
end

rules.embeddings = {
  {
    open = "##%[(=*)%[",
    ---Derive the embedded language and closing pattern from the opening
    ---delimiter.
    ---@param equals string
    resolve = function(equals) return "Lua", "%]" .. equals .. "%]" end,
  },
  { open = "##", close = "\n", language = "Lua" },
  { open = "#|", close = "|#", language = "Lua" },
  { open = "#%[", close = "%]#", language = "Lua" },
}
for _, marker in ipairs(lua.embeddings) do
  table.insert(rules.embeddings, marker)
end

local forms = {
  { "import", "require '$module'" },
  { "type", "global $name = @record{}", "" },
}
for _, prefix in ipairs { "global ", "", "local " } do
  for _, suffix in ipairs { ": $result", "" } do
    local start = prefix .. "function "
    forms[#forms + 1] = { "method", start .. "$owner:$name$args" .. suffix }
    forms[#forms + 1] = { "function", start .. "$owner.$name$args" .. suffix }
    forms[#forms + 1] = { "function", start .. "$name$args" .. suffix }
  end
  forms[#forms + 1] = { "property", prefix .. "$owner.$name: $result" }
  forms[#forms + 1] = { "variable", prefix .. "$name: $result" }
end

rules.interface = {
  extension = "nelua",
  comment = "---",
  forms = forms,
  ---Normalize the captured interface declaration before indexing it.
  ---@param tag slp.tag
  ---@param item table
  finish = function(tag, item)
    if item.result and item.result:match("^type%f[%W]") then
      tag.container = item.owner and item.owner .. "." .. tag.name or tag.name
      tag.kind, tag.typeref = "type", nil
    end
  end,
}

rules.file_paths = {
  {
    "%f[%w_]require%s*%(?%s*",
    exclude = "[.:]$",
    trailing = "%)%s*$",
    modules = Imports.module_paths(".", ".nelua"),
  },
}
rules.import_search = Search.new {
  packages = require "plugins.slp.languages.lua.rocks",
  unix = { "/usr/local/lib/nelua/lib", "/usr/lib/nelua/lib" },
  files = { "?.nelua", "?/init.nelua" },
  names = Search.dotted,
  ---Add search roots appropriate to the platform and environment.
  ---@param add function
  ---@param getenv function
  roots = function(add, _, getenv)
    for template in (getenv("NELUA_PATH") or ""):gmatch("[^;]+") do
      add(template:match("^(.-)[/\\]%?") or template)
    end
  end,
}

return rules
