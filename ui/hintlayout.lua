---Measure floating hints against the editor viewport. All ranges use byte
---offsets into the original row so wrapping preserves colors and selections.

local common = require "core.common"
local style = require "core.style"

local Layout = {}

---Split at a word boundary when possible. Long identifiers and paths can
---break between graphemes. The end of each range is exclusive.
---@param font renderer.font
---@param text string
---@param limit number
---@param emit fun(first:integer, stop:integer)
local function wrap(font, text, limit, emit)
  if not text:find("[\r\n]") and font:get_width(text) <= limit then
    return emit(1, #text + 1)
  end
  local first, pos, boundary, width = 1, 1, nil, 0
  for char in common.utf8_graphemes(text) do
    local newline = char == "\n" or char == "\r" or char == "\r\n"
    local space = char:match("^%s")
    local advance = newline and 0 or font:get_width(char)
    if newline then
      emit(first, pos)
      first, boundary, width = pos + #char, nil, 0
    elseif width + advance > limit and pos > first then
      local stop = not space and boundary or pos
      emit(first, stop)
      first = stop
      while first <= pos and text:find("^%s", first) do
        first = first + 1
      end
      width = first < pos and font:get_width(text:sub(first, pos - 1)) or 0
      boundary = nil
    end
    if pos >= first then
      if space and pos > first then boundary = pos end
      width = width + advance
    end
    pos = pos + #char
  end
  if first <= #text then emit(first, #text + 1) end
end

---Slice token runs from the original syntax pass. Retokenizing fragments
---would lose the context of multiline strings and split identifiers.
---@param tokens table
---@param first integer
---@param stop integer
local function slice(tokens, first, stop)
  local result, at = {}, 1
  for i = 1, #tokens, 2 do
    local text = tokens[i + 1]
    local after = at + #text
    if at >= stop then break end
    if after > first then
      result[#result + 1] = tokens[i]
      result[#result + 1] = text:sub(math.max(first - at + 1, 1), stop - at)
    end
    at = after
  end
  return result
end

---Lay out logical rows and project the active parameter onto every line it
---crosses. Return the top of the first highlighted fragment for scrolling.
---@param rows table[]
---@param limit number
---@return table[] lines
---@return number width
---@return number height
---@return number? active
function Layout.measure(rows, limit)
  local lines, width, height, active = {}, 0, style.padding.y, nil
  for _, row in ipairs(rows) do
    local font = row.font
    local text = row.text .. (row.result or "")
    ---Create one screen line without changing the source row.
    ---@param first integer
    ---@param stop integer
    local function append(first, stop)
      local line = {
        text = text:sub(first, stop - 1),
        font = font,
        color = row.color,
        divider = first == 1 and row.divider,
        y = height,
      }
      if line.divider then height = height + style.padding.y end
      if row.tokens and first <= #row.text then
        line.tokens = slice(row.tokens, first, stop)
      end
      if row.label and first <= #row.label then
        line.label = row.label:sub(first, stop - 1)
      end
      if row.result and stop > #row.text + 1 then
        local start = math.max(first, #row.text + 1)
        line.result = text:sub(start, stop - 1)
        line.text = text:sub(first, start - 1)
      end
      if row.parameter then
        local start = math.max(first, row.start)
        local finish = math.min(stop, row.start + #row.parameter)
        if start < finish then
          line.parameter = text:sub(start, finish - 1)
          line.offset = font:get_width(text:sub(first, start - 1))
          active = active or height
        end
      end
      lines[#lines + 1] = line
      width = math.max(width, font:get_width(text:sub(first, stop - 1)))
      height = height + font:get_height() + style.padding.y / 2
    end
    wrap(font, text, limit, append)
  end
  return lines,
    width + 2 * style.padding.x,
    height + style.padding.y / 2,
    active
end

return Layout
