---Collect comments on the lexer path. Quoted examples and ordinary code
---can never become documentation just because they contain a marker.

local utf8 = require "utf8extra"
local Languages = require "plugins.slp.protocol.languages"

local M = {}

---Links, development notes and unfilled SDK docstrings do not explain an API.
---A real symbol can be called TODO, e.g. Go's context.TODO.
---@param text? string
function M.has_summary(text)
  if not text then return false end
  local prose = text:gsub("%[.-%]%b()", ""):match("^%s*(.-)%s*$")
  if prose == "" or prose == "XXX to be provided" then return false end
  local first = prose:match("^[^\n]+"):lower()
  return first ~= "todo"
    and not first:find("^todo%s*[:(]")
    and not first:find("^fixme%s*[:(]")
end

---A package identifies the annotation leader and the text preceding a
---type. Stop at the first prose word outside a compound type expression.
---@param spec? table|function
---@param raw string
---@param col integer
function M.type_at(spec, raw, col)
  if not spec or #raw > 4096 then return false end
  if type(spec) == "function" then return spec(raw, col) end
  local key, start
  for _, leader in ipairs(spec.leaders) do
    key, start = raw:match(leader .. "([%w_%-]+)%s+()")
    if key then break end
  end
  local prefix = spec.fields[key]
  if not prefix then return false end
  if prefix ~= true then
    start = raw:match("^" .. prefix .. "()", start)
    if not start then return false end
  end
  if col < start then return false end
  local depth = 0
  for i = start, col - 1 do
    local ch = raw:sub(i, i)
    if ch:find("[<%[({]") then
      depth = depth + 1
    elseif ch:find("[>%])}]") then
      depth = depth - 1
      if depth < 0 then return false end
    elseif depth == 0 and ch:match("%s") then
      local next_word = raw:find("%S", i)
      if
        not next_word
        or not (
          raw:sub(i - 1, i - 1):find("[|&:,]")
          or raw:sub(next_word, next_word):find("[|&:]")
        )
      then
        return false
      end
    end
  end
  if spec.identifier then
    for first, last in raw:gmatch("()" .. spec.identifier .. "()", start) do
      if col >= first and col <= last then return true, first, last end
      if first > col then break end
    end
    return false
  end
  return true
end

---Completion descriptions are rendered by MarkdownView. Keep images in
---source comments from initiating network or filesystem reads.
---@param text string
function M.markdown(text)
  return (text:gsub("!%[", "["):gsub("<[Ii][Mm][Gg]%s", "&lt;img "))
end

---Use the package's standalone syntax in Markdown and floating code rows.
---@param language? string
---@param text string
---@return string
function M.code_language(language, text)
  local select_fence = Languages.rules_for(language).code_fence
  local info = select_fence and select_fence(text) or language or ""
  return (info:lower():gsub("[%s`~]+", "-"))
end

---Keep source verbatim, including image-like literals and embedded delimiters.
---@param language? string
---@param text string
function M.code(language, text)
  local info = M.code_language(language, text)
  local length = 3
  if text:find("`", 1, true) then
    -- Pragtical counts consecutive backticks and tildes in a closing fence.
    for run in text:gmatch("`[`~][`~]+") do
      length = math.max(length, #run + 1)
    end
  end
  local fence = string.rep("`", length)
  local newline = text:sub(-1) == "\n" and "" or "\n"
  return fence .. info .. "\n" .. text .. newline .. fence
end

---The compact hover and signature widgets draw plain text.
---@param text string
function M.plain(text)
  return (
    text
      :gsub("```[^\n]*", "")
      :gsub("`([^`]+)`", "%1")
      :gsub("%*%*([^*]+)%*%*", "%1")
      :gsub("!?%[([^%]]+)%]%b()", "%1")
  )
end

---Separate the result paragraph emitted by documentation readers. Keep
---following sections such as exceptions in the ordinary symbol prose.
---@param text? string
---@return string? summary
---@return string? result
---@return string? documented_type
function M.sections(text)
  if not text then return end
  local before, result = ("\n" .. text):match("^(.-)\n%*%*Returns%*%*%s+(.+)")
  if not before then return text end
  local detail, rest = result:match("^(.-)\n(%*%*.+)$")
  if not rest then
    detail, rest = result:match("^(.-)\n\n(.+)$")
  end
  local summary = before:sub(2)
  if rest then summary = summary .. "\n\n" .. rest end
  detail = detail or result
  local typeref, prose = detail:match("^`([^`]+)` — (.+)$")
  return summary:match("^%s*(.-%S)%s*$"), prose or detail, typeref
end

local comment_leaders = {
  "^/%*+!?()",
  "^///?!?()",
  "^%-%-+()",
  "^#+()",
  "^%*%s()",
  "^%*()$",
  "^;+()",
}

---Record a comment fragment at its source line for later attachment.
---@param lines string[]
---@param n integer
---@param text string
function M.record(lines, n, text)
  if #text > 4096 then return end
  text = text:gsub("^%s*", ""):gsub("%s*$", "")
  -- Strip one comment leader only. A second pass would eat Markdown
  -- emphasis or headings at the beginning of a doc line.
  text = text:gsub("%*/$", "")
  for _, leader in ipairs(comment_leaders) do
    local endpos = text:match(leader)
    if endpos then
      text = text:sub(endpos)
      break
    end
  end
  lines[n] = text:match("^%s*(.-)%s*$")
end

---A prefix describes the optional type, direction or other punctuation
---before a name. Preserve it when replacing a partially typed identifier.
---@param entry table
---@param rest string
function M.slot(entry, rest)
  for _, pattern in ipairs(entry.prefixes or { "%s+" }) do
    local pos = rest:match("^" .. pattern .. "()")
    if pos then return rest:sub(pos) end
  end
end

---Attach nearby prose and parameter notes to a declaration.
---@param tag slp.tag
---@param lines table
---@param params table
---@param doc_line? integer
---@param spec? table
function M.attach(tag, lines, params, doc_line, spec)
  local last = (doc_line or tag.line) - 1
  if not lines[last] or tag.kind == "parameter" then return end
  local first = last
  while first > 1 and last - first < 30 and lines[first - 1] do
    first = first - 1
  end
  local normalize = spec and spec.normalize
  local state = normalize and {}
  local description, parameter, result = {}, nil, nil
  for i = first, last do
    local text = lines[i]:gsub("</?p>", ""):gsub("<code>(.-)</code>", "`%1`")
    if normalize then text = normalize(text, state) end
    -- Reuse the completion prefixes when a tag contains prose without
    -- a type. Preserve the first word of the parameter description.
    local command, rest = text:match("^[@\\](%a+)(.*)$")
    local entry = command and spec and spec.tags and spec.tags[command]
    local value = rest and rest:match("^%s+(.+)")
    local field = value and command
    if command then parameter = nil end
    if entry and entry.param_pattern and not (value and value:find("^{")) then
      local body = M.slot(entry, rest)
      if body then
        local key, detail = body:match(entry.param_pattern)
        if key and detail then
          params[tag] = params[tag] or {}
          parameter = { documentation = detail }
          params[tag][key] = parameter
        end
      end
    elseif value and entry and entry.summary then
      description[#description + 1] = "**" .. entry.summary .. "** " .. value
    elseif field == "param" or field == "arg" then
      local typeref, key, detail =
        value:match("^{([^}]+)}%s+%[%$?([%w_]+)[^%]]*%]%s*(.*)")
      if key then
        tag.extra = tag.extra or {}
        tag.extra.optional = tag.extra.optional or {}
        tag.extra.optional[key] = true
      else
        typeref, key, detail = value:match("^{([^}]+)}%s+%$?([%w_]+)%s*(.*)")
      end
      if not key then
        typeref, key, detail = value:match("^(%S+)%s+&?%.*%$([%w_]+)%s*(.*)")
      end
      if not key and entry and entry.sigil then
        local name, tail = value:match("^(%S+)%s*(.*)")
        if name:sub(1, #entry.sigil) == entry.sigil then
          key, detail = name:sub(#entry.sigil + 1), tail
        end
      end
      if not key then
        key, typeref, detail = value:match("^([%w_]+)%??%s+(%S+)%s*(.*)")
      end
      if key then
        params[tag] = params[tag] or {}
        parameter =
          { typeref = typeref, documentation = detail:gsub("^%-%s*", "") }
        params[tag][key] = parameter
      end
    elseif field == "return" or field == "returns" then
      local typeref, detail = value:match("^{([^}]+)}%s*(.*)")
      if not typeref then
        typeref, detail = value:match("^(%S+)%s*(.*)")
      end
      tag.typeref = tag.typeref or typeref
      if
        detail
        and (value:sub(1, 1) == "{" or entry and entry.target == "result")
      then
        result =
          { typeref = typeref, documentation = detail:gsub("^%-%s*", "") }
        parameter = result
      end
    elseif field == "type" or field == "var" then
      tag.typeref = tag.typeref
        or value:match("^{([^}]+)}")
        or value:match("^(%S+)")
    elseif field == "brief" or field == "description" then
      description[#description + 1] = value
    elseif not field and text ~= "" and not text:find("^@") then
      if parameter then
        local before = parameter.documentation
        parameter.documentation = utf8.clean(
          ((before ~= "" and before .. " " or "") .. text):sub(1, 600)
        )
      else
        description[#description + 1] = text
      end
    end
  end
  if result and result.documentation ~= "" then
    local heading = "**Returns** "
    if not result.typeref:find("`", 1, true) then
      heading = heading .. "`" .. result.typeref .. "` — "
    end
    description[#description + 1] = heading .. result.documentation
  end
  if #description > 0 then
    tag.documentation = utf8.clean(table.concat(description, "\n"):sub(1, 1600))
  end
end

---Read a following docstring into the declaration's documentation.
---@param tag slp.tag
---@param lines string[]
---@param n integer
function M.docstring(tag, lines, n)
  local first = lines[n] or ""
  local quote = first:match('^%s*(""")') or first:match("^%s*(''')")
  if not quote then return end
  local parts = {}
  for i = n, math.min(n + 24, #lines) do
    local text = lines[i]:match("^%s*(.-)%s*$")
    if i == n then text = text:sub(#quote + 1) end
    local last = text:find(quote, 1, true)
    parts[#parts + 1] = last and text:sub(1, last - 1) or text
    if last then
      tag.documentation = utf8.clean(table.concat(parts, "\n"):sub(1, 1600))
      return
    end
  end
end

return M
