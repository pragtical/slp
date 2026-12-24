---Match closing tags against the element name even when the visible
---outline entry is an id. Keep the original source spelling and column.

local Tree = require "plugins.slp.scanners.structured"

local M = {}

---Walk opening and closing elements and emit the configured attributes and
---owners.
---@param s slp.scanner
---@param spec table
function M.extract(s, spec)
  local stack, skipped = {}, 0
  ---Process an opening or closing tag at its original source location.
  ---@param start slp.token
  ---@param closing boolean
  ---@param name string
  local function element(start, closing, name)
    local key = spec.fold and name:lower() or name
    local parent = stack[#stack]
    if
      parent
      and spec.raw
      and spec.raw[parent.key]
      and not (closing and key == parent.key)
    then
      return
    end
    local token = { line = start.line, col = start.col + 1, text = name }
    local kind, last, previous, attributes = "element", start
    while s:peek() ~= s.eof and s:peek().text ~= "<" do
      previous, last = last, s:take()
      if last.text == ">" then break end
      local attr = spec.fold and last.text:lower() or last.text
      if
        (attr == spec.id or spec.attributes and spec.attributes[attr])
        and s.lines[last.line]:sub(last.col - 1, last.col - 1):match("%s")
        and s:peek().text == "="
        and s:peek(2).role == "literal"
        and #s:peek(2).text > 2
      then
        local value = Tree.key(s:peek(2))
        if #value.text <= 256 then
          if attr == spec.id then
            token, kind = value, "id"
          end
          attributes = attributes or {}
          attributes[attr] = value.text
        end
      end
    end
    local stop = last.col + #last.text
    if closing then
      if skipped > 0 then
        skipped = skipped - 1
        return
      end
      for i = #stack, 1, -1 do
        if stack[i].key == key then
          for j = #stack, i, -1 do
            local tag = stack[j].tag
            tag.last, tag.stop = last.line, stop
            stack[j] = nil
          end
          break
        end
      end
    else
      local empty = previous and previous.text == "/"
        or spec.empty and spec.empty[key]
      if skipped > 0 or #stack >= Tree.limit then
        if not empty then skipped = skipped + 1 end
        return
      end
      if #token.text > 256 then
        token, kind =
          { text = name:sub(1, 256), line = start.line, col = start.col + 1 },
          "element"
      end
      local tag = Tree.emit(s, parent and parent.tag, token, kind)
      if tag and spec.label and attributes then
        local label = spec.label(name, attributes)
        if label then tag.outline = { name = label } end
      end
      if empty then
        tag.last, tag.stop = last.line, stop
      else
        stack[#stack + 1] = { key = key, tag = tag }
      end
    end
  end
  while s:peek() ~= s.eof do
    local t = s:take()
    if t.text == "<" then
      local closing, name =
        s.lines[t.line]:match("^<(/?)([%a_][%w_:%-%.]*)", t.col)
      if name then element(t, closing == "/", name) end
    end
  end
  for _, frame in ipairs(stack) do
    Tree.finish(s, frame.tag)
  end
end

return M
