---Identify iteration targets without consuming the collection expression.
---Only queued tokens are marked. Cached tokenizer rows remain immutable.

local Loops = {}
local pairs_of = { ["("] = ")", ["["] = "]", ["{"] = "}" }
local limit = 256

---Find a delimiter outside nested calls, subscripts and literals.
---@param s slp.scanner
---@param first integer
---@param wanted string
function Loops.find(s, first, wanted)
  local stack = {}
  for i = first, limit do
    local token = s:peek(i)
    if token == s.eof then return end
    local word = token.word or token.text
    if token.role == "literal" or token.role == "variable" then
      -- A word inside a multiline string or after a sigil is data.
    elseif #stack == 0 and wanted == word then
      return i
    elseif pairs_of[word] then
      stack[#stack + 1] = pairs_of[word]
    elseif word == stack[#stack] then
      stack[#stack] = nil
    elseif
      #stack == 0 and (word == ";" or word == ")" or word == "}" or word == "]")
    then
      return
    end
  end
end

---Parse comma-separated names before a separator. In a typed list the
---final identifier in each field is the name. Leave inferred types open.
---@param s slp.scanner
---@param spec table
---@param bind function
local function names(s, spec, bind)
  local first = 1
  if spec.open then
    if s:peek().text ~= spec.open then return end
    first = 2
  end
  if spec.prefix then
    if not spec.prefix[s:peek(first).text] then return end
    first = first + 1
  end
  local name, typeref, path
  local i = first
  while i <= limit do
    local token = s:peek(i)
    if token == s.eof then return end
    local word = token.word or token.text
    if
      name
      and spec.qualifier
      and word == spec.qualifier:sub(1, 1)
      and (
        word == spec.qualifier or word .. s:peek(i + 1).text == spec.qualifier
      )
    then
      path = (path or "") .. name.text .. spec.qualifier
      if word ~= spec.qualifier then i = i + 1 end
      name = nil
    elseif word == "," or spec.separators[word] then
      if not name then return end
      if not spec.ignore or not spec.ignore[name.text] then
        bind(name, typeref)
      end
      if word ~= "," then
        for j, required in ipairs(spec.tail or {}) do
          if s:peek(i + j).text ~= required then return end
        end
        return i + 1
      end
      name, typeref, path = nil, nil, nil
    elseif spec.skip and spec.skip[word] then
      -- Modifiers, reference markers and grouping punctuation.
    elseif token.role == "name" then
      if name and not spec.typed then return end
      if name then
        typeref, path = (path or "") .. name.text, nil
      end
      name = token
    else
      return
    end
    i = i + 1
  end
end

---Prepare loop bindings and their visibility boundaries from the loop header.
---@param s slp.scanner
---@param head slp.token
---@param spec table
function Loops.prepare(s, head, spec)
  if spec.line_start and s.lines[head.line]:sub(1, head.col - 1):find("%S") then
    return
  end
  if spec.when and not spec.when(s, head) then return end
  local targets = {}
  ---Record an iteration target and any explicit element type.
  ---@param token slp.token
  ---@param typeref? string
  local function bind(token, typeref)
    targets[#targets + 1] = { token = token, typeref = typeref }
  end
  local after = (spec.targets or names)(s, spec, bind, head)
  if not after or #targets == 0 then return end
  local body
  if spec.body then
    if spec.close then
      local close = Loops.find(s, after, spec.close)
      if not close or s:peek(close + 1).text ~= spec.body then return end
      body = s:peek(close + 1)
    else
      local pos = Loops.find(s, after, spec.body)
      if not pos then return end
      body = s:peek(pos)
    end
    body.loop_locals = {}
  elseif spec.block == "outer" then
    -- The targets update enclosing variables. Enter a new block only
    -- after those writes so the grammar can match the body's terminator.
    s:peek(after - 1).loop_open = true
  elseif spec.finish or spec.block then
    s:open()
    local block = s.blocks[#s.blocks]
    block.loop_end = spec.finish
    block.indent = head.col - 1
  end
  head.role = "loop_head"
  for _, target in ipairs(targets) do
    local token = target.token
    token.role, token.loop_type = "loop_target", target.typeref
    if body then
      body.loop_locals[#body.loop_locals + 1] = token
    else
      token.loop_kind = (spec.finish or spec.block == true) and "local"
        or "variable"
    end
  end
end

return Loops
