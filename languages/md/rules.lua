-- Match equal-length backtick runs before looking for inline HTML or math.
-- Index the next run of each length once, including unmatched delimiters.
local function mask_code(text)
  if not text:find("`", 1, true) or not text:find("[<$]") then return text end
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

return require("plugins.slp.scanners.language").build {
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
