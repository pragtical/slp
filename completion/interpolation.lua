---Completion inside a literal is opt-in. The native scanner identifies the
---outer token. Only its unfinished interpolation needs to be parsed here.

local Scanner = require "plugins.slp.scanners.scanner"
local Documentation = require "plugins.slp.protocol.documentation"
local Access = require "plugins.slp.analysis.access"

local M = {}

local pairs_of = { ["("] = ")", ["["] = "]", ["{"] = "}" }

---Test for a literal marker at a byte position.
---@param text string
---@param pos integer
---@param needle string
local function starts(text, pos, needle)
  return needle and #needle > 0 and text:sub(pos, pos + #needle - 1) == needle
end

---Return the offset after a closed field, or the lexical context inside
---an unfinished one. Ignore delimiters in quoted subscripts and arguments.
---@param text string
---@param pos integer
---@param form table
local function field(text, pos, form)
  local stack, quote, format = { form[2] }
  while pos <= #text do
    local ch = text:sub(pos, pos)
    if quote then
      if ch == "\\" then
        pos = pos + 1
      elseif ch == quote then
        quote = nil
      end
    elseif starts(text, pos, stack[#stack]) then
      pos = pos + #stack[#stack] - 1
      if #stack == 1 then return pos + 1 end
      stack[#stack] = nil
    elseif (form.strings or "'\"`"):find(ch, 1, true) then
      quote = ch
    elseif pairs_of[ch] then
      stack[#stack + 1] = pairs_of[ch]
    elseif #stack == 1 and form.format and ch:find(form.format) then
      format = true
    end
    pos = pos + 1
  end
  return nil, quote or (format and not (form.nested and #stack > 1))
end

---Classify the unfinished field and apply any restrictions on visible symbols.
---@param form table
---@param body string
---@param blocked? boolean|string
local function classify(form, body, blocked)
  if form.context then return form.context(body, blocked) or false end
  if blocked then return false end
  if form.names then
    if not body:match(form.identifier or "^[%w_\128-\255]*$") then
      return false
    end
    return {
      names = form.names,
      partial = body,
      library = form.library,
      accept = form.accept,
    }
  end
  return { expression = true, body = body, commands = form.commands }
end

local empty = {}

---Walk interpolation markers and escapes up to the caret.
---@param spec table
---@param text string
---@param quote? string
local function parse(spec, text, quote)
  local pos, pending = 1
  while pos <= #text do
    local skip
    for _, value in ipairs(spec.escapes or empty) do
      if starts(text, pos, value) then
        skip = #value
        break
      end
    end
    if not skip then
      for _, form in ipairs(spec) do
        if starts(text, pos, form[1]) then
          local first = pos + #form[1]
          if form[2] then
            local after, blocked = field(text, first, form)
            if not after then
              return classify(form, text:sub(first), blocked)
            end
            skip, pending = after - pos, nil
          else
            pending, skip = { form, first }, #form[1]
          end
          break
        end
      end
    end
    if not skip and starts(text, pos, spec.escape) then
      skip = #spec.escape + 1
    end
    if not skip and starts(text, pos, quote) then return nil end
    pos = pos + (skip or 1)
  end
  if pending then return classify(pending[1], text:sub(pending[2])) end
  return false
end

---Choose the configured string form using the token and its opening delimiter.
---@param rules table
---@param role string
---@param before string
---@param literal? string
local function quoted(rules, role, before, literal)
  for _, spec in ipairs(rules.interpolation) do
    for _, quote in ipairs(spec.quotes or empty) do
      if
        starts(literal, 1, quote)
        and (not spec.prefix or before:match(spec.prefix))
        and (not spec.exclude or not before:match(spec.exclude))
      then
        local active = true
        if spec.select then active = spec.select(before, quote) end
        if active then
          if spec.embedded then
            if role == "literal" then return parse(spec, literal) end
            return
          end
          local close = spec.closing and spec.closing[quote] or quote
          return parse(
            type(active) == "table" and active or spec,
            literal:sub(#quote + 1),
            close
          )
        end
        break
      end
    end
  end
end

---nil is ordinary code, false suppresses code completion, a table narrows
---lookup to the kinds of symbol the active field can contain.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
local function lookup(rules, doc, line, col)
  local role, before, literal = Scanner.caret(rules, doc, line, col)
  if rules.string_context then
    local site, text =
      rules.string_context(doc, line, col, role, before, literal)
    if site ~= nil then
      if not site then return false end
      if site.keys then return site end
      return parse(site, text)
    end
  end
  if role == "comment" or role == "annotation" then return false end
  if rules.markup then
    -- The markup tokenizer only recognizes complete quoted attributes.
    local attr = doc.lines[line]:sub(1, col - 1)
    local value = attr:match('=%s*("[^"]*)$') or attr:match("=%s*('[^']*)$")
    if value then
      if not rules.interpolation then return false end
      role, before, literal = "literal", attr:sub(1, -#value - 1), value
    end
  end
  if literal then
    local site = quoted(rules, role, before, literal)
    if site ~= nil then return site end
  end
  if role == "literal" then return false end
  for _, spec in ipairs(rules.interpolation or empty) do
    if spec.unquoted then
      local site = parse(spec, doc.lines[line]:sub(1, col - 1))
      if site then return site end
    end
  end
end

---Return completion rules for a field, false for blocked text or nil for
---ordinary code.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
function M.at(rules, doc, line, col)
  local site = lookup(rules, doc, line, col)
  -- The outer lexer sees a single literal. Check the expression with the
  -- same package's comment syntax before allowing normal symbol lookup.
  if site and site.body and site.body:find("%p") then
    local lines = Scanner.lines(site.body)
    local role = Scanner.caret(rules, { lines = lines }, #lines, #lines[#lines])
    if role == "comment" or role == "annotation" then return false end
  end
  return site
end

---Check a symbol kind against the allowed set for the active field.
---@param kinds? table
---@param kind string
local function allowed(kinds, kind)
  return kinds == true
      and (kind == "variable" or kind == "local" or kind == "parameter" or kind == "constant")
    or type(kinds) == "table" and kinds[kind]
end

---A shorthand such as a bare name can only refer to a binding. Never
---fill the popup with unrelated project-wide variables or built-in calls.
---@param site table
---@param file? slp.file
---@param query slp.query
---@param partial string
function M.bindings(site, file, query, partial)
  local items, needle = {}, partial:lower()
  ---Select a visible binding permitted by this interpolation form.
  ---@param tag slp.tag
  ---@param rank integer
  local function add(tag, rank)
    local name = tag.name
    if
      (tag.line ~= query.line or (tag.col or 0) < query.col)
      and allowed(site.names, tag.kind)
      and name:sub(1, #needle):lower() == needle
      and (not site.accept or site.accept(tag, query))
    then
      items[name] = {
        tag = tag,
        rank = rank,
        desc = Documentation.code(
          query.language,
          tag.declaration or Access.qualified(tag, query)
        ) .. (tag.line and "\n\nLine " .. tag.line or ""),
      }
    end
  end
  if site.library and query.library then
    local context = require("plugins.slp.analysis.context").library_query(query)
    -- Filter before SQLite's prefix limit, especially for a bare sigil.
    if type(site.library) == "string" then context.phrase = site.library end
    for name, item in pairs(query.library:complete(partial, nil, nil, context)) do
      if
        allowed(site.names, item.tag.kind)
        and (not site.accept or site.accept(item.tag, query))
      then
        items[name] = item
      end
    end
  end
  if file and not (site.local_only and query.owner) then
    local scope = site.scope or query.namespace
    if site.container and not site.scope then
      for _, tag in ipairs(file.tags) do
        if tag.line > query.line then break end
        if
          tag.kind == site.container
          and (not tag.last or tag.last >= query.line)
        then
          scope = tag.scope and tag.scope .. "." .. tag.name or tag.name
        end
      end
    end
    for _, tag in ipairs(file.tags) do
      if tag.line > query.line then break end
      if not tag.scope or tag.scope == scope then add(tag, 200) end
    end
  end
  for _, tag in pairs(query.visible) do
    add(tag, 300)
  end
  if site.receiver and query.scope then
    add(
      { name = site.receiver, kind = "parameter", typeref = query.scope },
      300
    )
  end
  return items
end

---Remove candidates that cannot be used in this interpolation form.
---@param items table
---@param kinds? table
function M.filter(items, kinds)
  for name, item in pairs(items) do
    if not allowed(kinds, item.tag.kind) then items[name] = nil end
  end
end

return M
