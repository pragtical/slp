---Bind Tcl procedure arguments and iteration variables.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local External = require "plugins.slp.languages.sh.completions"

---Emit the variables introduced by each foreach variable list.
---@param s slp.scanner
---@param bind function
local function foreach_targets(s, _, bind)
  if s:peek().role == "name" then
    bind(s:peek())
    return 2
  end
  if s:peek().text ~= "{" then return end
  for i = 2, 128 do
    local part = s:peek(i)
    if part.text == "}" then return i + 1 end
    if part.role ~= "name" then return end
    bind(part)
  end
end

local each = {
  targets = foreach_targets,
  ---Check the text before the loop keyword to exclude unrelated uses.
  ---@param s slp.scanner
  ---@param head slp.token
  when = function(s, head)
    local prefix = s.lines[head.line]:sub(1, head.col - 1)
    return prefix:match("^%s*$") or prefix:match("[;{%[]%s*$")
  end,
}

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*source%s+",
      quotes = '"',
      delimiters = { ["{"] = "}" },
      bare = "[%w_+./%-]*",
      reject = "[$%[]",
    },
  },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
    env = { "TCL_LIBRARY" },
  },
  imports = { ["source"] = Imports.literal('^%s*source%s+["{]?([%w_./%-]+)') },
  loops = { foreach = each, lmap = each },
  commands = {
    kinds = { ["function"] = true },
    path = true,
    external = External.lookup,
    option = "^%-[%w_%-]*$",
    suffix = "^[%w_%-]*()",
    quotes = { ['"'] = true },
    escape = "\\",
    separators = { [";"] = true, ["["] = true, ["]"] = true },
    terminator = "--",
  },
  namespace_completion = { root = true, current = true },
  interpolation = {
    {
      unquoted = true,
      quotes = { '"' },
      escape = "\\",
      { "[", "]", commands = true },
      { "${", "}", names = true, library = "variable" },
      { "$", names = true, library = "variable" },
    },
  },
  accessors = {
    ["::"] = {
      namespace = true,
      root_kinds = { ["function"] = true, class = true, variable = true },
    },
  },
  record_blocks = {
    open = "{",
    close = "}",
    separator = ";",
    ---Attach the procedure's parameters before entering its body.
    ---@param s slp.scanner
    ---@param tag slp.tag
    prepare = function(s, tag)
      -- The first brace pair holds arguments. The body follows it.
      if
        tag.kind == "function"
        or tag.kind == "method"
        or tag.kind == "constructor"
      then
        if tag.kind ~= "constructor" and s:peek().text == tag.name then
          s:take()
        end
        if s:peek().line == tag.line then s:skip_group("{", "}") end
      end
    end,
  },
  name = "Tcl",
  style = "records",
  comment = "#",
  records = {
    { "namespace", "^namespace%s+eval%s+()([%w_:]+)" },
    { "class", "^oo::class%s+create%s+()([%w_:]+)" },
    { "function", "^proc%s+()([%w_:]+)" },
    { "method", "^method%s+()([%w_:]+)" },
    { "constructor", "^()(constructor)%s+{" },
    { "variable", "^variable%s+()([%w_:]+)" },
    { "variable", "^set%s+()([%w_:]+)" },
  },
}
