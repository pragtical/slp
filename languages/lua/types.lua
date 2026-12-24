---Parse LuaLS type expressions while retaining byte ranges for navigation.

-- LuaCATS type expressions. Keep source spans for jumps in comments. Trees
-- live only during a scan or lookup, never in the persistent index.
local Types = {}
local access =
  { public = true, private = true, protected = true, package = true }

---Find the first non-space byte from the current position.
---@param text string
---@param pos? integer
local function skip(text, pos) return text:match("^%s*()", pos) end

---Consume a literal token if it occurs at the current position.
---@param text string
---@param pos? integer
---@param token string
local function take(text, pos, token)
  local start = skip(text, pos)
  if text:sub(start, start + #token - 1) == token then return start + #token end
end

---Read an identifier and its source span.
---@param text string
---@param pos? integer
local function identifier(text, pos)
  return text:match("^([%a_\128-\255][%w_.\128-\255]*)()", pos)
end

---Read a quoted literal without interpreting its contents as a type.
---@param text string
---@param pos? integer
local function quoted(text, pos)
  local mark = text:sub(pos, pos)
  if mark ~= "'" and mark ~= '"' and mark ~= "`" then return end
  local i = pos + 1
  while i <= #text do
    local c = text:sub(i, i)
    if c == mark then return text:sub(pos + 1, i - 1), i + 1 end
    i = i + (c == "\\" and 2 or 1)
  end
end

---Parse a field key with optional visibility and optionality markers.
---@param text string
---@param pos? integer
function Types.field(text, pos)
  local first = skip(text, pos)
  local name, stop = identifier(text, first)
  local scope
  if access[name] and text:find("^%s+[%w_%[].-%s+%S", stop) then
    scope, first = name, skip(text, stop)
    name, stop = identifier(text, first)
  end
  local key = text:match("^%b[]", first)
  if key then
    name, stop = key:sub(2, -2), first + #key
  end
  if not name then return end
  local optional = text:sub(stop, stop) == "?"
  return name,
    first,
    skip(text, stop + (optional and 1 or 0)),
    scope,
    key,
    optional
end

---Create a type node with a half-open byte range and the original spelling.
---@param text string
---@param kind string
---@param start integer
---@param stop integer
---@param value? table
local function node(text, kind, start, stop, value)
  value = value or {}
  value.kind, value.start, value.stop = kind, start, stop
  value.text = text:sub(start, stop - 1)
  return value
end

local read

---Parse a bounded list of elements up to the expected closing delimiter.
---@param text string
---@param pos? integer
---@param depth integer
---@param closer? string
---@param kind? string
local function list(text, pos, depth, closer, kind)
  local values = {}
  while pos <= #text and #values < 128 do
    local start = skip(text, pos)
    local key, name, optional
    if kind == "record" or kind == "function" or kind == "generic" then
      local id, stop = identifier(text, start)
      if not id then
        id, stop = text:match("^(%.%.%.)()", start)
      end
      if not id and kind == "record" then
        key = text:match("^%b[]", start)
        if key then stop = start + #key end
      end
      if stop then
        optional = take(text, stop, "?")
        local colon = take(text, optional or stop, ":")
        if colon then
          name, pos = id, colon
        elseif kind == "generic" then
          name = id
        end
      end
    end
    local item = read(text, pos, depth + 1)
    if not item then break end
    item.label, item.key, item.position, item.optional =
      name, key, start, optional ~= nil
    values[#values + 1] = item
    pos = item.stop
    local comma = take(text, pos, ",")
      or (kind == "record" and take(text, pos, ";"))
    if not comma then break end
    -- A following named argument/field belongs to the enclosing list.
    if kind == "results" and text:find("^%s*[%w_]+%??%s*:", comma) then
      break
    end
    pos = comma
  end
  return values, closer and take(text, pos, closer) or pos
end

---Read a single type before applying suffixes and union operators.
---@param text string
---@param pos? integer
---@param depth integer
local function atom(text, pos, depth)
  local start = skip(text, pos)
  local c = text:sub(start, start)
  local value
  if c == "(" then
    local inner = read(text, start + 1, depth + 1)
    if not inner then return end
    value = node(
      text,
      "group",
      start,
      take(text, inner.stop, ")") or inner.stop,
      { inner = inner }
    )
  elseif c == "{" or c == "[" then
    local record = c == "{"
    local kind = record and "record" or "tuple"
    local items, stop =
      list(text, start + 1, depth, record and "}" or "]", kind)
    value = node(text, kind, start, stop, { items = items })
  else
    local name, stop = identifier(text, start)
    if name == "async" then
      local fn = text:match("^%s+fun()", stop)
      if fn then
        name, stop = "fun", fn
      end
    end
    if name == "true" or name == "false" then
      value = node(text, "literal", start, stop, { name = name })
    elseif name then
      local generic = take(text, stop, "<")
      local args
      if generic then
        args, stop =
          list(text, generic, depth, ">", name == "fun" and "generic" or nil)
      end
      local open = name == "fun" and take(text, stop, "(")
      if open then
        local params, finish = list(text, open, depth, ")", "function")
        local results, last = {}, finish
        local colon = take(text, finish, ":")
        if colon then
          results, last = list(text, colon, depth, nil, "results")
        end
        value = node(text, "function", start, last, {
          args = args,
          params = params,
          results = results,
          signature = text:sub(open - 1, finish - 1),
        })
      else
        value = node(text, "name", start, stop, { name = name, args = args })
      end
    else
      local literal, finish = quoted(text, start)
      if not literal then
        literal, finish = text:match("^(%-?%d+%.?%d*)()", start)
      end
      if not literal then
        literal, finish = text:match("^(%.%.%.)()", start)
      end
      if not literal then return end
      value = node(
        text,
        c == "`" and "reference" or "literal",
        start,
        finish,
        { name = literal }
      )
    end
  end
  for _ = 1, 16 do
    local array = take(text, value.stop, "[]")
    local stop = array or take(text, value.stop, "?")
    if not stop then break end
    value = node(
      text,
      array and "array" or "optional",
      start,
      stop,
      { inner = value }
    )
  end
  return value
end

---Parse a type expression within the nesting limit.
---@param text string
---@param pos integer
---@param depth integer
read = function(text, pos, depth)
  if depth > 18 or pos > #text then return end
  local value = atom(text, pos, depth)
  if not value then return end
  local choices
  for _ = 1, 128 do
    local bar = take(text, value.stop, "|")
    if not bar then break end
    local next_type = atom(text, bar, depth)
    if not next_type then break end
    choices = choices or { value }
    choices[#choices + 1] = next_type
    value = next_type
  end
  if choices then
    return node(
      text,
      "union",
      choices[1].start,
      value.stop,
      { items = choices }
    )
  end
  return value
end

---Parse one type expression starting at the supplied byte position.
---@param text string
---@param pos? integer
function Types.read(text, pos)
  if text and #text <= 4096 then return read(text, pos or 1, 0) end
end

---Read a list of types such as the results of a function.
---@param text string
---@param pos? integer
---@param kind? string
function Types.list(text, pos, kind)
  if #text > 4096 then return {} end
  return list(text, pos or 1, 0, nil, kind)
end

---Read the type name and generic parameters of a declaration.
---@param text string
---@param pos? integer
function Types.header(text, pos)
  local flag, after = text:match("^%((%w+)%)%s*()", pos)
  local start = after or pos
  local name, stop = identifier(text, start)
  if not name then return end
  local args
  local generic = take(text, stop, "<")
  if generic then
    args, stop = list(text, generic, 0, ">", "generic")
  end
  return name, start, flag, args, take(text, stop, ":") or skip(text, stop)
end

---Extract the trailing description after an annotation.
---@param text string
---@param stop integer
function Types.detail(text, stop) return text:match("^%s*#?%s*(%S.-)%s*$", stop) end

---Use the declaration parser for hover as well. A field name, modifier,
---parameter name or word in the summary is never a type reference.
---@param text string
---@param col integer
function Types.at(text, col)
  local key, start = text:match("^%s*%-%-%-%s*@(%w+)%s+()")
  if not key then
    start = text:match("^%s*%-%-%[=*%[@as%s+()")
      or text:match("^%s*%-%-%-%s*|%s*()")
    if not start then return false end
    key = "type"
  end
  ---Test whether the caret points inside this name.
  ---@param name string
  ---@param first integer
  local function within(name, first)
    if name and col >= first and col <= first + #name then
      return true, first, first + #name
    end
  end
  ---Visit nested type expressions looking for the name at the caret.
  ---@param v table
  local function visit(v)
    if not v or col < v.start or col > v.stop then return end
    if v.kind == "name" and within(v.name, v.start) then
      return within(v.name, v.start)
    end
    if v.kind == "reference" then return within(v.name, v.start + 1) end
    if v.inner then return visit(v.inner) end
    for _, k in ipairs({ "args", "items", "params", "results" }) do
      for _, inner in ipairs(v[k] or {}) do
        if inner.key then
          local index = read(text, inner.position + 1, 0)
          if index and index.stop <= inner.start and visit(index) then
            return visit(index)
          end
        end
        if col >= inner.start and col <= inner.stop then return visit(inner) end
      end
    end
  end
  if key == "field" then
    local _, first, pos, _, index = Types.field(text, start)
    if index and col < pos then return visit(Types.read(text, first + 1)) end
    start = pos
  elseif key == "class" or key == "alias" or key == "enum" then
    local name, first, _, _, pos = Types.header(text, start)
    if within(name, first) then return within(name, first) end
    start = pos
  elseif key == "param" or key == "cast" then
    start = text:match("^[%w_.]+%??%s+[+-]?()", start)
  elseif key == "operator" then
    local first = text:match("^%w+%s*%(", start)
    local result = text:match("^%w+%s*%b()%s*:%s*()", start)
    if first and result and col < result then
      start = text:match("^%w+%s*%(%s*()", start)
    else
      start = result or text:match("^%w+%s*:%s*()", start)
    end
  elseif
    key ~= "type"
    and key ~= "return"
    and key ~= "overload"
    and key ~= "generic"
    and key ~= "vararg"
    and key ~= "see"
  then
    return false
  end
  if not start then return false end
  for _, v in
    ipairs(Types.list(text, start, key == "generic" and "generic" or nil))
  do
    if col >= v.start and col <= v.stop then return visit(v) end
  end
  return false
end

return Types
