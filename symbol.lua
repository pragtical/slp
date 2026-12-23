-- SLP can qualify a type or a scope with a namespace. Keep the final
-- component for matching a receiver at a call site.
local function short_type(text)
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
  local name = reversed:match("^[%s%*&%[%]?!]*([%w_\128-\255]+)")
  return name and name:reverse()
end

-- A comma inside a generic argument list does not separate base classes.
local function bases(text)
  return text:gsub("%b<>", ""):gsub("%b[]", ""):gsub("%b()", ""):gmatch("[^,]+")
end

return { short_type = short_type, bases = bases }
