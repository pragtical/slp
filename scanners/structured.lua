---Container grammars use source order and depth for the outline. A key
---can itself contain path separators, or occur twice under the same parent.

local M = { limit = 128 }

---Decode a token for use as a property name.
---@param token slp.token
function M.key(token)
  if token.role ~= "literal" or #token.text <= 2 then return token end
  return { text = token.text:sub(2, -2), line = token.line, col = token.col + 1 }
end

---Keep lexical scope for lookup, but use depth for the actual parent.
---Limit the cost of copying long paths into every descendant.
---@param s slp.scanner
---@param parent? slp.tag
---@param token slp.token
---@param kind string
---@param indexed? boolean
function M.emit(s, parent, token, kind, indexed)
  local depth = parent and parent.depth + 1 or 0
  if depth >= M.limit then return end
  local scope
  if parent then
    local prefix = parent.scope
        and (parent.scope .. (parent.indexed and "" or "."))
      or ""
    scope = #prefix + #parent.name <= 1024 and prefix .. parent.name
      or parent.name
  end
  local tag = s:emit(token, kind, scope)
  tag.depth, tag.indexed, tag.scope_kind =
    depth, indexed, parent and parent.kind
  if indexed then tag.declaration = nil end
  return tag
end

---Close a block just before the next record, or at end of input.
---@param s slp.scanner
---@param tag? slp.tag
---@param before? slp.token
function M.finish(s, tag, before)
  if not tag then return end
  local line = before and before.line and before.line - 1 or #s.lines
  if line < tag.line then
    tag.last, tag.stop = tag.line, before.col
  else
    tag.last, tag.stop = line, #s.lines[line] + 1
  end
end

---Track the active container and its owning symbol on the parse stack.
---@param stack table
---@param container table|boolean
---@param tag? slp.tag
local function push(stack, container, tag)
  stack[#stack + 1] =
    { container = container, tag = tag, index = 0, ready = true }
end

---The opening delimiter has already been consumed. An existing key may
---own this container in an otherwise line-oriented document.
---@param s slp.scanner
---@param spec table
---@param root boolean|table
---@param owner? slp.tag
function M.container(s, spec, root, owner)
  local stack, skipped, before = {}, 0
  push(stack, root, owner)
  ---Check whether the current token ends this container.
  ---@param t slp.token
  local function boundary(t)
    return spec.boundary
      and owner
      and t.line
      and t.line > owner.line
      and spec.boundary(owner, t)
  end
  while #stack > 0 and s:peek() ~= s.eof do
    if boundary(s:peek()) then
      before = s:peek()
      break
    end
    local token = s:take()
    local parent = stack[#stack]
    if skipped > 0 then
      if spec.containers[token.text] then
        skipped = skipped + 1
      else
        for _, container in pairs(spec.containers) do
          if token.text == container.close then
            skipped = skipped - 1
            break
          end
        end
      end
      if skipped == 0 then
        local tag = s.tags[#s.tags]
        tag.last, tag.stop = token.line, token.col + #token.text
      end
    elseif token.text == parent.container.close then
      local tag = parent.tag
      if tag then
        tag.last, tag.stop = token.line, token.col + #token.text
      end
      stack[#stack] = nil
    elseif token.text == spec.separator then
      parent.ready = true
    else
      local name, value
      local indexed = parent.container.indexed
      if indexed and parent.ready then
        name = {
          text = "[" .. parent.index .. "]",
          line = token.line,
          col = token.col,
        }
        parent.index, parent.ready = parent.index + 1, false
        value = token
      elseif
        not indexed
        and (token.role == "literal" or token.role == "name")
        and s:peek().text == spec.key
      then
        name = M.key(token)
        s:take()
        value = s:peek()
        -- Leave delimiters in the stream while a value is being edited.
        if
          value ~= s.eof
          and value.text ~= spec.separator
          and value.text ~= parent.container.close
          and not boundary(value)
        then
          s:take()
        else
          value = nil
        end
      end
      if name then
        local child = value and spec.containers[value.text]
        local kind = child and child.kind
          or value
            and (value.role == "literal" and "string" or value.role == "number" and "number" or spec.types and spec.types[value.text])
        local tag = M.emit(s, parent.tag, name, kind or "property", indexed)
        if tag and not parent.tag then
          tag.scope_kind = parent.container.kind
        end
        if child then
          if tag and tag.depth + 1 < M.limit then
            push(stack, child, tag)
          else
            skipped = 1
          end
        elseif tag and value then
          tag.last, tag.stop = value.line, value.col + #value.text
        elseif tag then
          tag.last, tag.stop = name.line, #s.lines[name.line] + 1
        end
      end
    end
  end
  for _, frame in ipairs(stack) do
    M.finish(s, frame.tag, before)
  end
end

---Extract ordered object properties and array children from a token stream.
---@param s slp.scanner
---@param spec table
function M.extract(s, spec)
  while s:peek() ~= s.eof do
    local root = spec.containers[s:take().text]
    if root then M.container(s, spec, root) end
  end
end

return M
