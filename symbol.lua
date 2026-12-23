local Languages = require "plugins.slp.languages"

-- SLP can qualify a type or a scope with a namespace. Keep the final
-- component for matching a receiver at a call site.
local function short_type(text, language)
  if not text then return end
  text = text:gsub("%b[]", "")
  if text:match("^[%w_\128-\255]+$") then return text end
  -- Match from the end. Trying every starting offset in a long qualified
  -- name makes minified JavaScript and deeply nested JSON expensive.
  local reversed = text:reverse()
  local first = text:find("<", 1, true)
  local last = first and reversed:find(">", 1, true)
  if last and first + last <= #text then
    reversed = reversed:sub(1, last - 1) .. text:sub(1, first - 1):reverse()
  end
  -- Use the same identifier alphabet as expression lookup. Keep the
  -- normal array, generic and pointer handling for decorated owners.
  local identifier = language
    and Languages.rules_for(language).receiver_identifier
  local pattern = identifier and "^[%s%*&%[%]?!]*(" .. identifier .. "+)"
    or "^[%s%*&%[%]?!]*([%w_\128-\255]+)"
  local name = reversed:match(pattern)
  return name and name:reverse()
end

-- A comma inside a generic argument list does not separate base classes.
local function bases(text)
  return text:gsub("%b<>", ""):gsub("%b[]", ""):gsub("%b()", ""):gmatch("[^,]+")
end

return { short_type = short_type, bases = bases }
