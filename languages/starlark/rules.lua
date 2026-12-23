local Search = require "plugins.slp.importsearch"

local rules = {}
for key, value in pairs(require "plugins.slp.languages.python.rules") do
  rules[key] = value
end

rules.name = "Starlark symbols"
rules.exports = nil
rules.construction = nil
rules.interpolation = nil
rules.imports = {
  load = function(text, add)
    local module, symbols =
      text:match([=[^%s*load%s*%(%s*['"]([^'"]+)['"]%s*,(.*)]=])
    if module then
      for name in symbols:gmatch([=[['"]([%w_]+)['"]]=]) do
        add(module, name, name)
      end
    end
  end,
}

rules.literals = {
  string = "string",
  array = "list",
  object = "dict",
  integer = "int",
  boolean = "bool",
}
function rules.declaration(s, token, text)
  if token.text ~= "name" then return end
  local col, name = text:match([=[^%s*name%s*=%s*['"]()([^'"]+)['"]]=])
  if name then
    s:emit({ text = name, line = token.line, col = col }, "target")
  end
end

rules.interface = {
  extension = "bzl",
  ignore = "^[.)]+$",
  block = { '"""', '"""' },

  after = true,
  doc_result = true,
  finish = function(tag)
    if tag.kind == "function" and tag.scope then tag.kind = "method" end
  end,
  forms = {
    { "class", "$name = struct(", ")" },
    { "function", "def $name$args:" },
  },
}

rules.import_search = Search.new {
  packages = function(project) project.add("external") end,
  literal = true,
  files = { "?" },
  relative = true,
  names = function(spec)
    local repo, path = spec:match("^@@?([%w_.+%-]+)//(.*)$")
    path = path or spec:gsub("^//", "")
    path = path:gsub("^:", ""):gsub(":", "/")
    if repo then return repo .. "/" .. path end
    return path
  end,
}

return rules
