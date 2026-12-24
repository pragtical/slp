---Optional rules shared by custom scanners and the declarative builder.
---Only trusted language packages supply patterns. Never evaluate source.

local Semantics = {}

---Share spelling, whitespace and wrapper handling between receiver
---inference and overload matching.
---@param spec? table
---@param text string
local function union_parts(spec, text)
  local separator = spec and spec.separator
  if
    not text
    or not separator
    or separator == ""
    or not text:find(separator, 1, true)
  then
    return
  end
  local union = spec.unwrap and text:match(spec.unwrap) or text
  local first = 1
  return function()
    if not first then return end
    local pos, last = union:find(separator, first, true)
    local arm = union:sub(first, pos and pos - 1 or -1):match("^%s*(%S.-)%s*$")
    first = last and last + 1
    return arm or ""
  end
end

---A member lookup can follow the only value-bearing arm of a nullable
---return type. Keep the original type for display and for ambiguous unions.
---@param spec? table
---@param text string
function Semantics.receiver_type(spec, text)
  local parts = union_parts(spec, text)
  if not parts then return text end
  local value
  for arm in parts do
    if arm == "" then return text end
    if not spec.skip[arm] then
      if value then return text end
      value = arm
    end
  end
  return value or text
end

---Return the first capture produced by a configured expression pattern.
---@param patterns string[]
---@param text string
function Semantics.capture(patterns, text)
  if patterns then
    for _, pattern in ipairs(patterns) do
      local match = text:match(pattern)
      if match then return match end
    end
  end
end

---Keep exported spellings attached to the original declaration so jumps,
---signatures and inherited members still use the original file and name.
---@param s slp.scanner
---@param name string
---@param alias? string
local function expose(s, name, alias)
  local public = s.public[name] or {}
  s.public[name] = public
  if alias and alias ~= name then
    public.aliases = public.aliases and public.aliases .. "," .. alias or alias
  else
    public.named = true
  end
end

---Record an export when the current token starts a configured export form.
---@param s slp.scanner
---@param spec table
---@param token slp.token
function Semantics.exports(s, spec, token)
  if spec.returned and token.text == spec.returned then
    local next_token = s:peek()
    if next_token.role == "name" then
      s.export_scope = next_token.text
    elseif spec.inline then
      s.export_scope = spec.inline[next_token.text]
    end
  end
  if
    not spec.list
    and not spec.default_name
    and not spec.scope
    and not spec.marker
  then
    return
  end
  local line = s.lines[token.line]
  if #line > 2048 or line:sub(1, token.col - 1):find("%S") then return end
  local text = line:sub(token.col)
  if spec.marker and text:match(spec.marker) then s.public = s.public or {} end
  local list = spec.list and text:match(spec.list)
  if list then
    s.public = s.public or {}
    for item in list:gmatch("[^,]+") do
      local name = item:match(spec.item)
      if name then
        local alias = spec.rename and item:match(spec.rename)
        if alias and alias == spec.default_alias then
          s.default_name = name
        else
          expose(s, name, alias)
        end
      end
    end
  end
  if spec.default_name then
    s.default_name = text:match(spec.default_name) or s.default_name
  end
  if spec.scope then
    s.export_scope = text:match(spec.scope) or s.export_scope
  end
end

---Resolve deferred exports after the file's declarations are available.
---@param s slp.scanner
---@param spec table
function Semantics.finish(s, spec)
  local explicit = s.public or s.export_scope or s.default_name
  if spec.named or spec.default then
    for _, tag in ipairs(s.tags) do
      if not tag.scope and tag.declaration then
        local prefix = s.lines[tag.line]:sub(1, tag.col - 1)
        if not prefix:find(";", 1, true) then
          if spec.default and prefix:match(spec.default) then
            tag.default_export = true
          elseif spec.named and prefix:match(spec.named) then
            tag.exported = true
          end
          explicit = explicit or tag.exported or tag.default_export
        end
      end
    end
  end
  if not explicit then return end
  for _, tag in ipairs(s.tags) do
    local public = not tag.scope and s.public and s.public[tag.name]
    if public then tag.export_as = public.aliases end
    if not tag.scope and s.default_name == tag.name then
      tag.default_export = true
    end
    if not tag.scope and s.export_scope == tag.name then
      tag.module_type = true
    end
    tag.exported = tag.exported
      or public and public.named
      or (s.export_scope ~= nil and tag.scope == s.export_scope)
    if tag.default_export and spec.default_alias then
      tag.export_as = tag.export_as
          and tag.export_as .. "," .. spec.default_alias
        or spec.default_alias
    end
  end
end

---A factory can return a fixed type, select one from a literal argument,
---or refer to a typed project declaration by name.
---@param rules table
---@param name string
---@param args string
---@param receiver? string
function Semantics.factory(rules, name, args, receiver)
  local spec = rules.factories and rules.factories[name]
  if not spec or spec.receiver ~= receiver or #args > 1024 then return end
  local value
  if spec.pattern then
    value = args:match(spec.pattern)
    if not value then return end
  end
  if spec.types then value = spec.types[value] end
  return value or spec.type, spec.kind, spec.import
end

---Infer the receiver type represented by a configured expression.
---@param rules table
---@param text? string
function Semantics.expression(rules, text)
  local constructor = Semantics.capture(rules.constructors, text)
  if constructor then return constructor end
  if rules.factories then
    local name, args = text:match("^([%w_]+)%s*(%b())%s*;?%s*$")
    if name then
      local value, kind, import = Semantics.factory(rules, name, args)
      if not kind and value then return value, import end
    end
  end
  local types = rules.literals or {}
  if text:match("^[%\"']") then
    return types.string or "string"
  elseif text:match("^%[") then
    return types.array
  elseif text:match("^{") then
    return types.object
  elseif text:match("^%-?%d+%s*;?%s*$") then
    return types.integer or "number"
  elseif text:match("^%-?%d+%.%d*%s*;?%s*$") then
    return types.float or "number"
  elseif text:match("^[Tt]rue%f[%W]") or text:match("^[Ff]alse%f[%W]") then
    return types.boolean or "boolean"
  end
end

---An unknown expression contributes to arity but supplies no type evidence.
---@param rules table
---@param param? table
---@param actual? string
local function argument_score(rules, param, actual)
  local expected = param and param.typeref
  if not actual or not expected then return 0 end
  if actual == expected then return 3 end
  local parts = union_parts(rules.receiver_union, expected)
  if parts then
    for arm in parts do
      if arm == actual then return 2 end
    end
  end
  return 0
end

---Rank an overload by arity and the evidence available for each argument.
---@param rules table
---@param tag slp.tag
---@param size integer
---@param arguments string[]
function Semantics.call_rank(rules, tag, size, arguments)
  local count = #arguments
  local optional = tag.extra and tag.extra.optional
  if size < count or size > count and not optional then return end
  local params = tag.parameters or {}
  if size == count then
    -- Prefer an exact fit when there is no other evidence.
    local score = 1
    for i, actual in ipairs(arguments) do
      score = score + argument_score(rules, params[i], actual)
    end
    return score
  end

  -- Optional inputs can precede required ones. Keep the best score for
  -- each prefix of the call, without expanding every possible signature.
  if size * count > 4096 then return end
  local scores = { [0] = 0 }
  for i = 1, size do
    local param = params[i]
    local skip = param and optional[param.name]
    for n = math.min(i, count), 0, -1 do
      local take = scores[n - 1]
      if take then take = take + argument_score(rules, param, arguments[n]) end
      if not skip or not scores[n] or take and take > scores[n] then
        scores[n] = take
      end
    end
  end
  return scores[count]
end

---Read the return expression associated with the current callable block.
---@param s slp.scanner
---@param spec table
---@param token slp.token
---@param block table
local function result(s, spec, token, block)
  local line = s.lines[token.line]
  if #line > 2048 then return end
  local rhs = line:sub(token.col + #token.text):match("^%s*(.-)%s*$")
  if spec.stop then rhs = rhs:match(spec.stop) or rhs end
  local value = Semantics.capture(spec.patterns, rhs)
    or Semantics.expression(s.rules, rhs)
  if value then
    if value == block.tag.receiver then return block.tag.scope end
    return value
  end
  local name = rhs:match(spec.identifier or "^([%a_][%w_]*)$")
  if not name then return end
  if s.rules.dynamic_returns and s.rules.dynamic_returns[rhs] then
    return rhs
  end
  for i = #s.blocks, 1, -1 do
    local current = s.blocks[i]
    for j = #current.locals, 1, -1 do
      local item = current.locals[j]
      if item.kind and item.name == name then return item.typeref end
    end
    if current == block then break end
  end
  if
    block.tag.receiver == name
    or s.rules.receivers and s.rules.receivers[name] == "owner"
  then
    return block.tag.scope
  end
end

---Keep tentative results off the persistent records. Conflicting or unknown
---branches invalidate the guess. Explicit annotations always take precedence.
---@param s slp.scanner
---@param spec table
---@param token slp.token
function Semantics.returned(s, spec, token)
  local block = s.callable
  if not block or block.tag.typeref or block.result == false then return end
  local value = result(s, spec, token, block)
  if not value or block.result and block.result ~= value then
    block.result = false
  else
    block.result = value
  end
end

return Semantics
