-- Match equal-length backtick runs before looking for HTML, math or links.
-- Index the next run of each length once, including unmatched delimiters.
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

-- A bare destination ends before the optional title or the link's closing
-- parenthesis. Parentheses in the filename itself must balance.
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

local function encode(char) return string.format("%%%02X", char:byte()) end

local function decode(hex) return string.char(tonumber(hex, 16)) end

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
    require("plugins.slp.scanner").caret(rules, doc, line, col) == "comment"
  then
    return
  end
  local prefix = text:sub(first, col - 1):match("^.*/") or ""
  local paths = {
    directory = prefix:gsub("%%(%x%x)", decode),
    prefix = prefix,
    parents = true,
    format = function(entry)
      local special = angle and "[%%#?<>\\]" or "[%%#?<>\\%s()]"
      return (entry:gsub(special, encode))
    end,
  }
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
    accept = function(text, mark)
      if mark:sub(1, 1) ~= "`" then return true end
      local _, stop = text:find(mark, 1, true)
      return not text:find("`", stop + 1, true)
    end,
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
  levels = { heading = function(text) return #text:match("^#+") end },
  records = {
    { "heading", "^#+%s+()([^%c]+)" },
    { "label", "^%[()([^%]]+)%]:" },
  },
  name = "Markdown",
  style = "sections",
  block = { "<!--", "-->" },
}
