---Section formats can attach a language label to a verbatim block.

local Languages = require "plugins.slp.protocol.languages"
local M = {}

---Resolve a fence label through package aliases and registered language names.
---@param label string
---@param aliases? table
function M.resolve(label, aliases)
  if not label then return end
  local key = label:lower()
  return aliases and aliases[key] or Languages.resolve(key)
end

---Use the same opener and closing pattern for the host's section scanner
---and the embedded language. A shorter fence is part of the example.
---@param spec table
---@param text string
function M.open(spec, text)
  for _, pattern in ipairs(spec.fences) do
    local mark, label = text:match(pattern)
    if mark and (not spec.accept or spec.accept(text, mark)) then
      local extra = spec.exact and "" or mark:sub(1, 1) .. "*"
      local language = M.resolve(label, spec.aliases)
      return {
        close = "^ ? ? ?" .. mark .. extra .. "%s*$",
        language = language,
        outline = {
          name = language or label and label ~= "" and label or "Code block",
          kind = "code",
          col = text:find(mark, 1, true),
          guest = language,
        },
      }
    end
  end
end

---Consume a fence boundary or forward its contents to the active guest.
---@param spec table
---@param text string
---@param state? table
---@param emit function
---@param line integer
---@param path? string
---@param ... function
function M.scan(spec, text, state, emit, line, path, ...)
  if state and state.close then
    local ending = text:match(state.close)
    if state.include_end or not ending then
      if state.language then
        emit(1, #text + 1, state.language)
      elseif state.outline then
        -- Unknown examples are verbatim. A stray host comment opener
        -- inside one must not consume the rest of the document.
        emit(1, #text + 1, nil, true)
      end
    end
    if not ending then return state end
    return
  end
  if state and spec.fallback then
    return spec.fallback.scan(spec.fallback, text, state, emit, line, path, ...)
  end
  if line == 1 then
    for _, front in ipairs(spec.front or {}) do
      if text:match(front.open) then
        if front.include_end then emit(1, #text + 1, front.language) end
        return front
      end
    end
  end
  local opening = M.open(spec, text)
  if opening then return opening end
  if spec.mask then text = spec.mask(text) end
  if spec.inline then
    local handled, continuing = spec.inline(text, emit)
    if handled then return continuing end
  end
  if spec.fallback then
    return spec.fallback.scan(spec.fallback, text, state, emit, line, path, ...)
  end
end

return M
