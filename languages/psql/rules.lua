---Configure PostgreSQL declarations and embedded procedure bodies.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local rules = require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*\\ir?%s+",
      "^%s*\\include%s+",
      "^%s*\\include_relative%s+",
      quotes = "'",
      bare = "[%w_+./%-]*",
    },
  },
  import_search = Search.new {
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = {
    ["\\"] = Imports.literal(
      "^%s*\\ir?%s+['\"]?([%w_./%-]+)",
      "^%s*\\include%s+['\"]?([%w_./%-]+)"
    ),
  },
  embeddings = {
    languages = {
      plpython3u = "Python",
      plpythonu = "Python",
      plperl = "Perl",
      plperlu = "Perl",
      pltcl = "Tcl",
      pltclu = "Tcl",
      plv8 = "JavaScript",
      pllua = "Lua",
    },
    ---Emit guest regions and carry unfinished delimiters to the next line.
    ---@param spec table
    ---@param text string
    ---@param state? table
    ---@param emit function
    ---@param line integer
    ---@param path? string
    ---@param ahead function
    scan = function(spec, text, state, emit, line, path, ahead)
      local pos = 1
      if not state then
        if text:match("^%s*%-%-") then return end
        local delimiter
        delimiter, pos = text:match("(%$[%w_]*%$)()")
        if not delimiter then return end
        local current, offset = text, 0
        local closing = current:find(delimiter, pos, true)
        while not closing and offset < 128 do
          offset = offset + 1
          current = ahead(offset)
          if not current then return end
          closing = current:find(delimiter, 1, true)
        end
        local suffix = closing and current:sub(closing + #delimiter) or ""
        if suffix:match("^%s*$") then suffix = ahead(offset + 1) or "" end
        local kind = (text:sub(1, pos - 1) .. " " .. suffix)
          :lower()
          :match("%f[%a]language%s+([%w_]+)")
        local language = spec.languages[kind]
        if not language then return end
        state = { delimiter = delimiter, language = language }
      end
      local stop = text:find(state.delimiter, pos, true)
      emit(pos, stop or #text + 1, state.language)
      if not stop then return state end
    end,
  },
  interpolation = {
    {
      quotes = { "'", '"' },
      prefix = ":$",
      embedded = true,
      { "'", "'", names = true },
      { '"', '"', names = true },
    },
  },
  ---Recognize a declaration that needs more context than the shared patterns.
  ---@param s slp.scanner
  ---@param t slp.token
  ---@param text string
  declaration = function(s, t, text)
    if t.text == "\\" then
      local pos, name = text:match("^%s*\\set%s+()([%w_]+)")
      if name then
        s:emit({ line = t.line, col = pos, text = name }, "variable")
      end
    end
  end,
  name = "PostgreSQL",
  style = "sql",
  comment = "--",
  block = { "/*", "*/" },
}

local modifiers = {
  ["or"] = true,
  replace = true,
  unique = true,
  temporary = true,
  temp = true,
  unlogged = true,
  materialized = true,
}

---Extract SQL objects and references from the statement stream.
---@param s slp.scanner
function rules.extract(s)
  local selecting, depth = false, 0
  while s:peek() ~= s.eof do
    local t = s:take()
    local word = t.text:lower()
    if word == "create" then
      while modifiers[s:peek().text:lower()] do
        s:take()
      end
      local kind = s:take().text:lower()
      if
        s:peek().text:lower() == "if"
        and s:peek(2).text:lower() == "not"
        and s:peek(3).text:lower() == "exists"
      then
        s:take()
        s:take()
        s:take()
      end
      local token = s:peek()
      if token.role == "name" then
        local tag = s:emit(s:take(), kind)
        while s:peek().text == "." and s:peek(2).role == "name" do
          s:take()
          local next_name = s:take()
          tag.name = tag.name .. "." .. next_name.text
        end
      elseif token.text:match('^".+"$') then
        s:emit({
          text = token.text:sub(2, -2),
          line = token.line,
          col = token.col + 1,
        }, kind)
      end
    elseif word == ";" then
      selecting, depth = false, 0
    elseif word == "(" then
      depth = depth + 1
    elseif word == ")" then
      depth = math.max(0, depth - 1)
    elseif depth == 0 and word == "select" then
      selecting = true
    elseif depth == 0 and word == "from" then
      selecting = false
    elseif
      selecting
      and depth == 0
      and word == "as"
      and s:peek().role == "name"
    then
      s:emit(s:take(), "alias")
    elseif t.role == "name" and s:peek().text == "(" then
      s:reference(t)
    end
  end
end

rules.interface = {
  extension = "sql",
  comment = "--",
  ignore = "^[};]+$",
  forms = {
    { "function", "CREATE FUNCTION $name$args RETURNS $result;" },
  },
}

return rules
