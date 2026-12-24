---Track Meson assignments, calls and project options.

local Imports = require "plugins.slp.analysis.imports"
local Search = require "plugins.slp.libraries.importsearch"

local rules = {
  file_paths = {
    {
      "%f[%w_]subdir%s*%(%s*",
      quotes = "'",
      directories = true,
      trailing = "%)%s*$",
    },
    { "%f[%w_]files%s*%(%s*", quotes = "'", trailing = "%)%s*$" },
  },
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      project.add("subprojects", function(spec)
        if not spec:match("^[%w_.-]+$") then return end
        local wrap = project.read("subprojects/" .. spec .. ".wrap")
        if wrap then
          local dir = ("\n" .. wrap):match("\n[ \t]*directory%s*=%s*([%w_.-]+)")
          if dir then return { dir .. "/meson.build" } end
        end
        return { spec .. "/meson.build" }
      end)
    end,
    files = { "?/meson.build", "subprojects/?/meson.build" },
    relative = true,
  },
  imports = {
    subdir = Imports.literal("^%s*subdir%s*%(%s*'([^']+)'"),
    subproject = Imports.literal("^%s*subproject%s*%(%s*'([^']+)'"),
  },
  name = "Meson symbols",
  branches = {
    ["if"] = "open",
    elif = "next",
    ["else"] = "else",
    endif = "close",
  },
  keyword_separator = ":",
  auto_keywords = true,
  literals = {
    string = "str",
    array = "array",
    object = "dict",
    integer = "int",
    boolean = "bool",
  },
  patterns = {
    { pattern = "#.*", type = "comment" },
    { pattern = { "f?'''", "'''" }, type = "literal" },
    { pattern = { "f?'", "'", "\\" }, type = "literal" },
    { pattern = "[%a_][%w_]*", type = "name" },
    { pattern = "%s+", type = "space" },
    { pattern = "[(){}%[%].:=,+]", type = "punct" },
  },
  symbols = { foreach = "control", endforeach = "control" },
  loops = {
    foreach = { separators = { [":"] = true }, finish = "endforeach" },
  },
}

local option_types = {
  boolean = "bool",
  combo = "str",
  string = "str",
  feature = "feature",
  array = "array",
  integer = "int",
}

rules.contexts = {
  { pattern = "%f[%w_]get_option%s*%(%s*'()[%w_%-]*()", kind = "property" },
}

rules.factories = {
  get_option = { pattern = "^%(%s*'([%w_%-]+)'", kind = "property" },
  import = { pattern = "^%(%s*'([%w_]+)'", import = true },
}

---Read the name of an option from its invocation.
---@param s slp.scanner
---@param literal slp.token
local function option(s, literal)
  local name = literal.text:match("^'([%w_%-]+)'$")
  if not name then return end
  local tag = s:emit(
    { text = name, line = literal.line, col = literal.col + 1 },
    "property"
  )
  for i = 3, 128 do
    local arg = s:peek(i)
    if arg == s.eof or arg.text == ")" then break end
    if arg.role == "name" and s:peek(i + 1).text == ":" then
      local value = s:peek(i + 2).text:match("^'(.*)'$")
      if value and arg.text == "type" then tag.typeref = option_types[value] end
      if value and arg.text == "description" then
        tag.documentation = value:gsub("\\'", "'")
      end
    end
  end
end

---Extract Meson declarations and record calls with their inferred types.
---@param s slp.scanner
function rules.extract(s)
  while s:peek() ~= s.eof do
    local t = s:take()
    if t.role == "name" then
      if s:peek().text == "=" and s:peek(2).text ~= "=" then
        s:emit(t, "variable")
      elseif s:peek().text == "(" then
        s:reference(t)
        if t.text == "option" and s:peek(2).role == "literal" then
          option(s, s:peek(2))
        end
      end
    end
  end
  while #s.blocks > 0 do
    s:close({ line = #s.lines, col = #s.lines[#s.lines] + 1 })
  end
end

rules.interpolation = {
  { quotes = { "f'''", "f'" }, { "@", "@", names = true } },
}

return rules
