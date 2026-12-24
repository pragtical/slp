---Track nested YAML mappings, sequence items, anchors and scalar ranges.

local Tree = require "plugins.slp.scanners.structured"

-- Keep strings local to a line. Quotes in a shell script or an apostrophe
-- in a plain scalar must not change the lexer state of later mappings.
local rules = {
  name = "YAML symbols",
  symbols = {},
  patterns = {
    { pattern = "%s+", type = "space" },
    { pattern = "#.*", type = "comment" },
    { pattern = '"[^"\r\n]*"', type = "literal" },
    { pattern = "'[^'\r\n]*'", type = "literal" },
    { pattern = "[{}%[%]:,]", type = "punct" },
    { pattern = "[^%s{}%[%]:,]+", type = "name" },
  },
}

local flow = {
  containers = {
    ["{"] = { close = "}", kind = "object" },
    ["["] = { close = "]", kind = "array", indexed = true },
  },
  key = ":",
  separator = ",",
  ---An unfinished inline value should not consume the following sibling.
  ---@param owner slp.token
  ---@param t slp.token
  boundary = function(owner, t)
    return t.col <= owner.col and t.text ~= "]" and t.text ~= "}"
  end,
  types = {
    ["true"] = "boolean",
    ["false"] = "boolean",
    null = "null",
    ["~"] = "null",
  },
}

---Skip a line that cannot start another key.
---@param s slp.scanner
---@param line integer
local function skip_line(s, line)
  while s:peek().line == line do
    s:take()
  end
end

---Read a YAML anchor and its source position.
---@param s slp.scanner
---@param parent? slp.tag
---@param t slp.token
local function anchor(s, parent, t)
  if t.text:match("^&.+") then
    local name = { text = t.text:sub(2), col = t.col + 1, line = t.line }
    local tag = Tree.emit(s, parent, name, "anchor")
    if tag then
      tag.last, tag.stop = t.line, t.col + #t.text
    end
  end
end

---Only a colon followed by space or end of line separates a block key.
---Keep quoted keys and keys with spaces, URLs and punctuation intact.
---@param s slp.scanner
---@param first slp.token
local function mapping(s, first)
  local line = s.lines[first.line]
  while s:peek().line == first.line do
    local t = s:take()
    if t.text == ":" and not line:sub(t.col + 1, t.col + 1):find("%S") then
      if t.col - first.col > 1024 then
        skip_line(s, t.line)
        return
      end
      local text = line:sub(first.col, t.col - 1):gsub("%s+$", "")
      if text == "" then return end
      return Tree.key {
        text = text,
        role = first.role,
        col = first.col,
        line = first.line,
      }
    end
  end
end

---Determine the span of a block scalar.
---@param s slp.scanner
---@param tag slp.tag
---@param first slp.token
---@param indent integer
---@param quote? string|false
local function scalar(s, tag, first, indent, quote)
  local line = first.line
  skip_line(s, line)
  if quote or first.text:match("^[|>][%d+%-]*$") then
    -- Literal and folded scalars can contain entire configuration files.
    while s:peek() ~= s.eof and s:peek().col > indent do
      local row = s:peek().line
      skip_line(s, row)
      if quote and s.lines[row]:find(quote, 1, true) then break end
    end
    tag.kind = "string"
    Tree.finish(s, tag, s:peek())
  else
    tag.last, tag.stop = line, #s.lines[line] + 1
  end
end

---Emit nested mapping and sequence symbols with their source ranges.
---@param s slp.scanner
function rules.extract(s)
  local stack = { { count = 0 } }
  ---Open a nested key or sequence item at the current indentation.
  ---@param tag slp.tag
  ---@param col integer
  ---@param item? boolean|table
  local function push(tag, col, item)
    stack[#stack + 1] = { tag = tag, col = col, item = item, count = 0 }
  end
  ---Close containers that end before this position.
  ---@param before? slp.token
  local function pop(before)
    Tree.finish(s, stack[#stack].tag, before)
    stack[#stack] = nil
  end
  ---Attach scalar or nested value information to the key.
  ---@param tag slp.tag
  ---@param line integer
  ---@param indent integer
  local function value(tag, line, indent)
    local t = s:peek()
    while t.line == line and t.text:find("^[!&]") do
      anchor(s, tag, t)
      s:take()
      t = s:peek()
    end
    local quote = t.role ~= "literal" and t.text:match("^[\"']")
    if t.line ~= line then
      push(tag, indent, tag.indexed)
    elseif flow.containers[t.text] then
      tag.kind = flow.containers[t.text].kind
      s:take()
      Tree.container(s, flow, flow.containers[t.text], tag)
    elseif tag.indexed and not quote and not t.text:find("^[|>]") then
      -- The next iteration handles a compact mapping or nested list.
      push(tag, indent, true)
    else
      scalar(s, tag, t, indent, quote)
    end
  end
  ---Record a mapping entry at the token's byte position.
  ---@param t slp.token
  local function record(t)
    local parent = stack[#stack]
    if t.col == 1 and (t.text == "---" or t.text == "...") then
      while #stack > 1 do
        pop(t)
      end
      stack[1].count = 0
      s:take()
      return
    end
    -- A sequence may be aligned with its mapping key. The next dash
    -- closes the previous item but keeps that key open.
    while
      parent.tag
      and (
        t.col < parent.col
        or t.col == parent.col and (t.text ~= "-" or parent.item)
      )
    do
      pop(t)
      parent = stack[#stack]
    end
    if #stack > Tree.limit then
      skip_line(s, t.line)
      return
    end
    if t.text == "-" then
      s:take()
      if parent.tag then parent.tag.kind = "array" end
      local item = Tree.emit(s, parent.tag, {
        text = "[" .. parent.count .. "]",
        line = t.line,
        col = t.col,
      }, "property", true)
      parent.count = parent.count + 1
      value(item, t.line, t.col)
    elseif t.text:match("^&.+") then
      anchor(s, parent.tag, s:take())
    elseif flow.containers[t.text] then
      s:take()
      if parent.tag then parent.tag.kind = flow.containers[t.text].kind end
      Tree.container(s, flow, flow.containers[t.text], parent.tag)
    else
      local key = mapping(s, t)
      if key then
        if parent.tag then parent.tag.kind = "object" end
        local tag = Tree.emit(s, parent.tag, key, "property")
        value(tag, t.line, t.col)
      end
    end
  end
  while s:peek() ~= s.eof do
    record(s:peek())
  end
  while #stack > 1 do
    pop()
  end
end

return rules
