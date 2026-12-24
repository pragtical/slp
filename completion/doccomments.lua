---Complete only the structured parts of a documentation comment. The
---declaration can move while typing, before the next live index refresh.

local Documentation = require "plugins.slp.protocol.documentation"
local Scanner = require "plugins.slp.scanners.scanner"
local Locals = require "plugins.slp.analysis.locals"

local M = {}

---Strip surrounding whitespace from a comment fragment.
---@param text string
local function trim(text) return text:match("^%s*(.-)%s*$") end

---Test a literal leader without interpreting it as a pattern.
---@param text string
---@param prefix string
local function begins(text, prefix) return text:sub(1, #prefix) == prefix end

---Return the comment body up to the caret and its enclosing format.
---A continuation line is valid only inside a recognized documentation block.
---@param spec table
---@param lines string[]
---@param line integer
---@param col integer
local function locate(spec, lines, line, col)
  local left = lines[line]:sub(1, col - 1):gsub("^%s*", "")
  for _, leader in ipairs(spec.lines or {}) do
    if begins(left, leader) then
      return left:sub(#leader + 1):gsub("^%s*", ""), leader, line
    end
  end
  if not spec.blocks then return end
  for n = line, math.max(1, line - 64), -1 do
    local text = n == line and left or lines[n]:gsub("^%s*", "")
    if #text > 4096 then return end
    for _, block in ipairs(spec.blocks) do
      if text:find(block[2], 1, true) then return end
      if begins(text, block[1]) then
        local prefix = n == line and #block[1] or 0
        local body = left:sub(prefix + 1):gsub(block[3] or "^%s*", "")
        return body, block, n
      end
    end
  end
end

---Stop at the first line outside this comment. Never search the project
---for a callable with a similar name or skip unrelated declarations.
---@param doc core.doc
---@param line integer
---@param format string|table
---@param first integer
local function following(doc, line, format, first)
  local lines = doc.lines
  local notes, last, tail = {}, line, nil
  if type(format) == "string" then
    while first > 1 and line - first < 64 do
      if
        #lines[first - 1] > 4096 or not begins(trim(lines[first - 1]), format)
      then
        break
      end
      first = first - 1
    end
    while
      last - line < 64
      and lines[last + 1]
      and #lines[last + 1] <= 4096
      and begins(trim(lines[last + 1]), format)
    do
      last = last + 1
    end
    for n = first, last do
      if n ~= line then
        notes[#notes + 1] = trim(trim(lines[n]):sub(#format + 1))
      end
    end
  else
    for n = first, line + 64 do
      local text = lines[n]
      if not text or #text > 4096 then return end
      local stop, after = text:find(format[2], 1, true)
      if n ~= line then
        local body = text:sub(1, stop and stop - 1 or -1)
        if n == first then body = trim(body):sub(#format[1] + 1) end
        notes[#notes + 1] = trim(trim(body):gsub(format[3] or "^%s*", ""))
      end
      if stop then
        last, tail = n, text:sub(after + 1)
        break
      end
    end
    if not tail then return end
  end
  if tail and tail:find("%S") then return last, notes, tail end
  return last + 1, notes
end

---Decide whether this line can occur between the comment and its declaration.
---@param spec table
---@param line string
local function skip(spec, line)
  for _, pattern in ipairs(spec.skip or {}) do
    if line:match(pattern) then return true end
  end
end

---Scan a bounded slice using the package's normal signature parser. No
---cache entries are mutated and this also works in projected documents.
---@param spec table
---@param language string
---@param doc core.doc
---@param start integer
---@param tail? string
local function declaration(spec, language, doc, start, tail)
  local source, size, first_line = {}, 0, 1
  for n = start, start + 16 do
    local text = n == start and tail or doc.lines[n]
    if not text then break end
    size = size + #text
    if size > 8192 then break end
    source[#source + 1] = text
    if #source == first_line and skip(spec, text) then
      first_line = first_line + 1
    end
  end
  if not source[first_line] or not source[first_line]:find("%S") then return end
  local tags, _, locals = Scanner.scan(language, source)
  local first
  for _, list in ipairs { tags, locals } do
    for _, tag in ipairs(list) do
      if tag.line == first_line and (not first or tag.col < first.col) then
        first = tag
      end
    end
  end
  -- Bare methods and anonymous functions assigned to names can require
  -- surrounding scope in the normal scanner. Packages opt into these forms.
  if not (first and first.signature) and spec.heads then
    local text = table.concat(source, "", first_line)
    for _, pattern in ipairs(spec.heads) do
      local name, signature = text:match(pattern)
      if signature then
        first = {
          name = name,
          signature = signature,
          declaration = name .. signature,
          parameters = {},
        }
        Locals.parameters(signature, function(arg)
          local id = arg:match(spec.argument)
          if id then table.insert(first.parameters, { name = id }) end
        end)
        break
      end
    end
  end
  return first, tags, source
end

---Separate the active tag keyword from its argument text.
---@param spec table
---@param body string
local function keyword(spec, body)
  for _, marker in ipairs(spec.markers) do
    local pos = body:find(marker, 1, true)
    if pos and (pos == 1 or spec.inline) then
      if spec.inline then
        while true do
          local next_marker = body:find(marker, pos + #marker, true)
          if not next_marker then break end
          pos = next_marker
        end
      end
      local tail = body:sub(pos + #marker)
      if spec.tags[""] then return "", tail end
      local key, rest = tail:match("^([%w_%-]*)(.*)$")
      return key, rest
    end
  end
end

---Build the remaining tag arguments and attach usage notes to the choices.
---@param spec table
---@param entry table
---@param tag slp.tag
---@param notes table
---@param partial string
---@param language string
---@param tags slp.tag[]
---@param source? string[]
local function choices(spec, entry, tag, notes, partial, language, tags, source)
  local seen, items = {}, {}
  for _, note in ipairs(notes) do
    local key, rest = keyword(spec, note)
    local other = spec.tags[key]
    if other and other.target == entry.target and not entry.repeatable then
      local text = Documentation.slot(other, rest)
      local name = text
        and text:match("^" .. (other.word or spec.word or "[%w_]+"))
      if name then seen[name] = true end
    end
  end
  local code = Documentation.code(
    language,
    tag.declaration or tag.name .. (tag.signature or "")
  )
  ---Add a matching argument that has yet to be documented.
  ---@param name string
  ---@param kind string
  ---@param typeref? string
  local function add(name, kind, typeref)
    if not name or seen[name] then return end
    local match = name
    if entry.sigil and not begins(partial, entry.sigil) then
      match = name:sub(#entry.sigil + 1)
    end
    if not begins(match:lower(), partial:lower()) then return end
    local info = kind .. " of `" .. tag.name .. "`"
    if typeref then info = info .. " · `" .. typeref .. "`" end
    items[name] = { tag = { kind = kind }, desc = code .. "\n\n" .. info }
  end
  if entry.target == "parameter" then
    if tag.signature then
      for i, param in ipairs(tag.parameters or {}) do
        local name = (entry.sigil or "") .. param.name
        add(name, "parameter", param.typeref)
        if items[name] then items[name].rank = 500 - i end
      end
      if spec.vararg and tag.signature:find(spec.vararg, 1, true) then
        add(spec.vararg, "parameter")
      end
    end
  elseif entry.target == "name" then
    add(tag.name, tag.kind)
  elseif entry.target == "result" then
    add(tag.typeref, "type")
  elseif type(entry.target) == "function" then
    entry.target(tag, add, tags, source)
  end
  return items
end

---Describe a tag or documented name at the caret, leaving ordinary prose
---alone.
---@param rules table
---@param language string
---@param doc core.doc
---@param line integer
---@param col integer
function M.site(rules, language, doc, line, col)
  local spec = rules.doc_comments
  if not spec or col > 4096 then return end
  local left = doc.lines[line]:sub(1, col - 1)
  local marker
  for _, value in ipairs(spec.markers) do
    if left:find(value, 1, true) then
      marker = true
      break
    end
  end
  if not marker then return end
  local body, format, first = locate(spec, doc.lines, line, col)
  if not body then return end
  local key, rest = keyword(spec, body)
  if not key then return end
  local role = Scanner.caret(rules, doc, line, col)
  if role ~= "comment" and role ~= "annotation" then return end
  local partial, word, items = key, "[%w_%-]+", {}
  if rest == "" and not spec.tags[""] then
    for name, entry in pairs(spec.tags) do
      if begins(name:lower(), key:lower()) then
        items[name] = {
          tag = { kind = "keyword" },
          desc = entry[1] .. "\n\n" .. Documentation.code(language, entry[2]),
        }
      end
    end
  else
    local entry = spec.tags[key]
    if not entry or not entry.target then return end
    word = entry.word or spec.word or "[%w_]+"
    partial = Documentation.slot(entry, rest)
    if
      not partial or partial ~= "" and not partial:match("^" .. word .. "$")
    then
      return
    end
    local start, notes, tail = following(doc, line, format, first)
    if start then
      local tag, tags, source = declaration(spec, language, doc, start, tail)
      if tag then
        items =
          choices(spec, entry, tag, notes, partial, language, tags, source)
      end
    end
    if entry.fallback and not next(items) then return end
  end
  local _, stop = doc.lines[line]:find("^" .. word, col)
  return { partial = partial, stop = stop and stop + 1 or col, items = items }
end

return M
