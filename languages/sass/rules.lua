local Search = require "plugins.slp.importsearch"
local css = require "plugins.slp.languages.css.rules"

local rules = {
  file_paths = {
    css.file_paths[1],
    css.file_paths[2],
    { "@use%s+", "@forward%s+", reject = "#%{" },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.css.packages",
    literal = Search.members("sass", "scss", "css"),
    env = { "SASS_PATH" },
    files = { "?" },
    relative = true,
    names = function(spec)
      spec = spec:gsub("^pkg:", "")
      if spec:find(":") then return end
      local folder, name = spec:match("^(.-)([^/]+)$")
      if not name then return end
      if name:match("%.s[ac]ss$") then
        return { spec, folder .. "_" .. name }
      end
      local names = {}
      for _, ext in ipairs { ".scss", ".sass" } do
        for _, path in ipairs {
          spec,
          folder .. "_" .. name,
          spec .. "/_index",
          spec .. "/index",
        } do
          names[#names + 1] = path .. ext
        end
      end
      return names
    end,
  },
  name = "Sass symbols",
  symbols = {},
  patterns = {
    { pattern = "//.*", type = "comment" },
    { pattern = { "#%{", "%}" }, type = "literal" },
    { pattern = "%$()[%w_%-]+%s*%f[:]", type = { "punct", "variable" } },
    { pattern = "=()[%w_%-]+%f[(]", type = { "punct", "mixin" } },
  },
}

rules.imports = {
  ["@"] = function(text, add)
    local directive, path = text:match([[^%s*@(%w+)%s+['"]([^'"]+)]])
    if
      directive ~= "use"
      and directive ~= "forward"
      and directive ~= "import"
    then
      return
    end
    if path then
      add(path, text:match("%s+as%s+([%w_]+)") or path:match("([%w_]+)$"))
    end
  end,
}

for _, p in ipairs(css.patterns) do
  rules.patterns[#rules.patterns + 1] = p
end

rules.indented = true
rules.property_prefix = "$"
rules.sigil_variables = {}
rules.sigil_bindings = { ["$"] = { names = true, library = "variable" } }
rules.properties = { variable = "variable", custom = "custom" }
rules.extract = css.extract
rules.contexts = css.contexts
rules.word_range = css.word_range
rules.context_library = css.context_library
rules.context_only = css.context_only
function rules.value_context(doc, line, col, values)
  return css.value_context(doc, line, col, values, rules)
end
rules.value_signature = css.value_signature
rules.interpolation = {
  { quotes = { '"', "'" }, escape = "\\", { "#{", "}" } },
  { quotes = { "#{" }, embedded = true, escape = "\\", { "#{", "}" } },
}

return rules
