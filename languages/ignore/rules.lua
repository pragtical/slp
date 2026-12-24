---Complete literal path segments without consuming ignore-pattern syntax.

local rules = require("plugins.slp.scanners.language").build {
  records = {
    { "pattern", "^()([^%c]+)" },
  },
  name = ".ignore file",
  style = "config",
  comment = "#",
}

---Protect special pattern characters in a file name.
---@param entry string
local function escape(entry)
  local name = entry:gsub("([*?%[%]\\])", "\\%1")
  return (
    name
      :gsub("^([#!])", "\\%1")
      :gsub(" +$", function(spaces) return ("\\ "):rep(#spaces) end)
  )
end

---Format an entry for insertion into the current ignore pattern.
---@param entry string
local function format(entry)
  if entry == ".git/" or entry == ".git" then return end
  return escape(entry)
end

---Find the active path segment after any negation or directory marker.
---@param text string
---@param col integer
function rules.word_range(text, col)
  if text:sub(1, 1) == "#" then return end
  local first = text:sub(1, 1) == "!" and 2 or 1
  if col < first then return end
  local partial = text:sub(first, col - 1)
  local prefix = partial:match("^.*/") or ""
  local directory = prefix:gsub("^/", ""):gsub("^%*%*/", "")
  -- Keep the normal glob vocabulary available inside wildcard patterns.
  local literal = partial:sub(#prefix + 1):gsub("\\.", "")
  if literal:find("[*?%[]") then return end
  for part in directory:gmatch("[^/]+") do
    local component = part:gsub("\\(.)", "%1")
    if component:lower() == ".git" or escape(component) ~= part then return end
  end
  local paths = {
    directory = directory:gsub("\\(.)", "%1"),
    prefix = prefix,
    include_ignored = true,
    format = format,
  }
  ---Keep the existing pattern prefix when accepting a path.
  ---@param name string
  ---@param tag slp.tag
  local function insert(name, tag) return name, nil, tag.kind == "directory" end
  local last = text:match("()[\r\n]*$")
  return first, last, "file", { paths = paths, insert = insert }
end

return rules
