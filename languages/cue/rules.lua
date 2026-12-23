local Search = require "plugins.slp.importsearch"
local function delimiters(before)
  local hashes = before:match("(#+)$")
  if not hashes then return true end
  return { { "\\" .. hashes .. "(", ")" } }
end

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = function(project)
      project.add("cue.mod/pkg")
      project.add("cue.mod/usr")
      project.add("cue.mod/gen")
    end,
    folders = { "?" },
    names = function(spec) return (spec:gsub(":[%w_]+$", "")) end,
    member = Search.members("cue"),
  },
  interface = {
    extension = "cue",
    package = true,
    comment = "//",
    ignore = "^}$",
    forms = {
      { "module", "package $name", "" },
      { "function", "$name: func$args -> $result" },
      { "function", "$name: validator$generics | (func$args -> $result)" },
      { "struct", "$name: {", "}" },
      { "field", "$name?: $result" },
      { "field", "$name: $result" },
    },
    finish = function(tag, item)
      if tag.kind == "module" then
        local module = tag.documentation:match('import "([^"]+)"') or tag.name
        tag.extra.requires =
          { module = module, statement = 'import "' .. module .. '"' }
      elseif item.generics then
        tag.signature = item.args
      elseif tag.kind == "field" and not tag.scope:find("%.") then
        tag.kind = tag.name:sub(1, 1) == "#" and "type" or "constant"
      end
    end,
  },
  quotes = { { '"""', '"""', "\\" }, { "'''", "'''", "\\" } },
  interpolation = {
    {
      quotes = { '"""', '"', "'''", "'" },
      select = delimiters,
      escape = "\\",
      { "\\(", ")" },
    },
  },
  record_blocks = { open = "{", close = "}", separator = "," },
  records = {
    { "module", "^package%s+()([%w_]+)" },
    { "property", "^[\"']?()([%w_%.%-%#]+)[\"']?%??%s*:" },
  },
  imports = { import = true },
  name = "CUE",
  style = "data",
  comment = "//",
  block = { "/*", "*/" },
}
