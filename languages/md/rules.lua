---Index Markdown headings and code fences and complete local link targets.

---Match equal-length backtick runs before looking for HTML, math or links.
---Index the next run of each length once, including unmatched delimiters.
---@param text string
local function mask_code(text)
  if not text:find("`", 1, true) or not text:find("[<$%]]") then return text end
  local runs, previous, pos = {}, {}, 1
  while true do
    local first, last = text:find("`+", pos)
    if not first then break end
    local size = last - first + 1
    if previous[size] then previous[size].stop = last end
    local run = { first = first }
    runs[#runs + 1], previous[size] = run, run
    pos = last + 1
  end
  local parts = {}
  pos = 1
  for _, run in ipairs(runs) do
    if run.first >= pos and run.stop then
      parts[#parts + 1] = text:sub(pos, run.first - 1)
      parts[#parts + 1] = string.rep(" ", run.stop - run.first + 1)
      pos = run.stop + 1
    end
  end
  parts[#parts + 1] = text:sub(pos)
  return table.concat(parts)
end

local reference = "^ ? ? ?%[[^%]]+%]:[ \t]*()"

---Locate the start of an inline link destination.
---@param text string
---@param col integer
---@param doc core.doc
---@param line integer
local function link_start(text, col, doc, line)
  if text:find("]", 1, true) then
    local before = mask_code(text):sub(1, col - 1):gsub("\\.", "  ")
    local first = before:match("^.*%]%([ \t]*()")
    if first and before:sub(1, first - 1):find("[", 1, true) then
      return first, true
    end
    first = before:match(reference)
    if first then return first end
  end
  if line > 1 and doc.lines[line - 1]:find(reference .. "%s*$") then
    return text:match("^ ? ? ?()")
  end
end

---A bare destination ends before the optional title or the link's closing
---parenthesis. Parentheses in the filename itself must balance.
---@param text string
---@param first integer
---@param angle? boolean
local function destination_end(text, first, angle)
  if angle then return text:find("[<>#?%c]", first) or #text + 1 end
  local depth = 0
  for i = first, #text do
    local char = text:sub(i, i)
    if char:find("[%s<>#?]") then return i end
    if char == "(" then depth = depth + 1 end
    if char == ")" then
      if depth == 0 then return i end
      depth = depth - 1
    end
  end
  return #text + 1
end

---Escape a file name for insertion into a Markdown link.
---@param char string
local function encode(char) return string.format("%%%02X", char:byte()) end

---Recover a literal filesystem path from the link spelling.
---@param hex string
local function decode(hex) return string.char(tonumber(hex, 16)) end

---Find the current path component without replacing the link delimiters.
---@param text string
---@param col integer
---@param doc core.doc
---@param line integer
---@param rules table
local function link_range(text, col, doc, line, rules)
  local first, inline = link_start(text, col, doc, line)
  if not first then return end
  local angle = text:sub(first, first) == "<"
  if angle then first = first + 1 end
  local last = destination_end(text, first, angle)
  if col < first or col > last then return end
  local target = text:sub(first, last - 1)
  if target:find("^/") or target:find("^%a[%w+%.%-]*:") then return end
  if
    require("plugins.slp.scanners.scanner").caret(rules, doc, line, col)
    == "comment"
  then
    return
  end
  local prefix = text:sub(first, col - 1):match("^.*/") or ""
  local paths = {
    directory = prefix:gsub("%%(%x%x)", decode),
    prefix = prefix,
    parents = true,
    ---Format an eligible directory entry for insertion into the path.
    ---@param entry string
    format = function(entry)
      local special = angle and "[%%#?<>\\]" or "[%%#?<>\\%s()]"
      return (entry:gsub(special, encode))
    end,
  }
  ---Keep the destination delimiters when inserting a link component.
  ---@param name string
  ---@param tag slp.tag
  local function insert(name, tag)
    local more = tag.kind == "directory"
    local tail = text:sub(last):gsub("[\r\n]+$", "")
    local close = (angle and ">" or "") .. (inline and ")" or "")
    if tail == "" then return name .. close, more and #name or nil, more end
    local skip = tail:sub(1, #close) == close and #close or 0
    return name, #name + (more and 0 or skip), more
  end
  return first, last, "file", { paths = paths, insert = insert }
end

return require("plugins.slp.scanners.language").build {
  word_range = link_range,
  embeddings = {
    labels = true,
    mask = mask_code,
    ---Check whether the remainder of this line permits an opening code fence.
    ---@param text string
    ---@param mark string
    accept = function(text, mark)
      if mark:sub(1, 1) ~= "`" then return true end
      local _, stop = text:find(mark, 1, true)
      return not text:find("`", stop + 1, true)
    end,
    ---Emit embedded ranges inside this line of Markdown.
    ---@param text string
    ---@param emit function
    inline = function(text, emit)
      if text:find("<", 1, true) or not text:find("$", 1, true) then return end
      local pos = 1
      while pos <= #text do
        local first, last = text:find("%$%$?", pos)
        if not first then break end
        if first > 1 and text:sub(first - 1, first - 1) == "\\" then
          pos = last + 1
        else
          local delimiter = text:sub(first, last)
          local close = text:find(delimiter, last + 1, true)
          if close then
            emit(last + 1, close, "TeX")
            pos = close + #delimiter
          elseif #delimiter == 2 then
            emit(last + 1, #text + 1, "TeX")
            return true, { language = "TeX", close = "^%s*%$%$%s*$" }
          else
            break
          end
        end
      end
      return true
    end,
    scan = require("plugins.slp.scanners.fences").scan,
    nested = { HTML = true, HEEx = true },
    fences = {
      "^ ? ? ?(```+)%s*{?%.?([%w_+#%-]*)",
      "^ ? ? ?(~~~+)%s*{?%.?([%w_+#%-]*)",
    },
    front = {
      { open = "^%-%-%-%s*$", close = "^%-%-%-%s*$", language = "YAML" },
      { open = "^%+%+%+%s*$", close = "^%+%+%+%s*$", language = "TOML" },
      {
        open = "^{%s*$",
        close = "^}%s*$",
        language = "JSON",
        include_end = true,
      },
    },
    aliases = {
      ["c++"] = "C++",
      csharp = "C#",
      shell = "Shell script",
      console = "Shell script",
      ["shell-session"] = "Shell script",
      yml = "YAML",
      js = "JavaScript",
      ts = "TypeScript",
      rust = "Rust",
      objectivec = "Objective-C",
    },
    fallback = require("plugins.slp.languages.html.rules").embeddings,
  },
  prose = true,
  levels = {
    ---Use the number of leading heading markers as the outline depth.
    ---@param text string
    heading = function(text) return #text:match("^#+") end,
  },
  records = {
    { "heading", "^#+%s+()([^%c]+)" },
    { "label", "^%[()([^%]]+)%]:" },
  },
  name = "Markdown",
  style = "sections",
  block = { "<!--", "-->" },
}
