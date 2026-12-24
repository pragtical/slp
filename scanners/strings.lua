---Describe paired and user-labeled string delimiters for interpolation rules.

local M = {}

---Literal operators such as %Q{...} and qq(...) are part of the opening
---token. Register their matching terminators with both consumers.
---@param spec table
---@param prefixes table
---@param pairs table
---@param active boolean|function
function M.paired(spec, prefixes, pairs, active)
  local rule = spec.interpolation[1]
  rule.closing = rule.closing or {}
  for _, prefix in ipairs(prefixes) do
    for _, pair in ipairs(pairs) do
      local open = prefix .. pair[1]
      table.insert(spec.quotes, { open, pair[2], rule.escape })
      if active then
        table.insert(rule.quotes, open)
        rule.closing[open] = pair[2]
      end
    end
  end
end

---A labelled multiline string has a dynamic closing delimiter. Only
---search a bounded distance and never evaluate the delimiter as code.
---@param doc core.doc
---@param line integer
---@param col integer
---@param pattern string
---@param terminator function
function M.labelled(doc, line, col, pattern, terminator)
  for first = line - 1, math.max(line - 96, 1), -1 do
    local source = doc.lines[first]
    local quote, label
    if #source <= 4096 then
      quote, label = source:match(pattern)
    end
    if label then
      local stop = terminator(label)
      local lines, size = {}, 0
      for n = first + 1, line do
        local text = doc.lines[n]
        if n == line then text = text:sub(1, col - 1) end
        if text:match(stop) then return end
        size = size + #text
        if size > 16384 then return false end
        lines[#lines + 1] = text
      end
      return quote, table.concat(lines)
    end
  end
end

---A named heredoc is code only if the label identifies a known language.
---The host owns both markers and keeps its ordinary heredoc semantics.
---@param pattern string
---@param terminator function
function M.heredoc(pattern, terminator)
  local Languages = require "plugins.slp.protocol.languages"
  return {
    labels = true,
    ---Project the labelled heredoc body until its closing marker.
    ---@param text string
    ---@param state? table
    ---@param emit function
    scan = function(_, text, state, emit)
      if state then
        if text:match(state.close) then return end
        emit(1, #text + 1, state.language)
        return state
      end
      local _, label = text:match(pattern)
      local language = Languages.resolve(label)
      if language then
        return { language = language, close = terminator(label) }
      end
    end,
  }
end

return M
