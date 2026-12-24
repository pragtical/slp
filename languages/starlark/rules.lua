---Adapt Python declaration scanning to Starlark load statements.

local Search = require "plugins.slp.libraries.importsearch"

local rules = {}
for key, value in pairs(require "plugins.slp.languages.python.rules") do
  rules[key] = value
end

rules.name = "Starlark symbols"
rules.exports = nil
rules.construction = nil
rules.interpolation = nil
rules.imports = {
  ---Record the module or file named by this import form.
  ---@param text string
  ---@param add function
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

---Recognize a declaration at the start of a Starlark statement.
---@param s slp.scanner
---@param token slp.token
---@param text string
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
  ---Classify functions declared inside an owner as methods.
  ---@param tag slp.tag
  finish = function(tag)
    if tag.kind == "function" and tag.scope then tag.kind = "method" end
  end,
  forms = {
    { "class", "$name = struct(", ")" },
    { "function", "def $name$args:" },
  },
}

rules.import_search = Search.new {
  ---Discover dependency sources from the project's local package metadata.
  ---@param project table
  packages = function(project) project.add("external") end,
  literal = true,
  files = { "?" },
  relative = true,
  ---Translate the import spelling into source paths relative to each search
  ---root.
  ---@param spec string
  names = function(spec)
    local repo, path = spec:match("^@@?([%w_.+%-]+)//(.*)$")
    path = path or spec:gsub("^//", "")
    path = path:gsub("^:", ""):gsub(":", "/")
    if repo then return repo .. "/" .. path end
    return path
  end,
}

return rules
