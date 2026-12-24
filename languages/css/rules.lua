---Resolve CSS selectors against project markup and complete property values.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local Tree = require "plugins.slp.scanners.structured"

local rules = {
  file_paths = {
    { "@import%s*", fold = true },
    {
      "%f[%w_%-]url%s*%(%s*",
      fold = true,
      bare = "[%w_+./%-]*",
      trailing = "%)%s*;?%s*$",
      reject = "[#?]",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.css.packages",
    literal = true,
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if not spec:find(":") then return spec end
    end,
  },
  imports = {
    ["@"] = Imports.literal(
      "^%s*@import%s*['\"]([^'\"]+)['\"]",
      "^%s*@import%s*url%s*%(%s*['\"]?([^'\")%s]+)"
    ),
  },
  name = "CSS symbols",
  patterns = {
    { pattern = { "/%*", "%*/" }, type = "comment" },
    { pattern = { '"', '"', "\\" }, type = "literal" },
    { pattern = { "'", "'", "\\" }, type = "literal" },
    { pattern = "\\.", type = "literal" },
    { pattern = "%-%-[%w_%-]+%s*%f[:]", type = "custom" },
    { pattern = "%.()[%a_%-][%w_%-]*", type = { "punct", "class" } },
    { pattern = "#()[%a_%-][%w_%-]*", type = { "punct", "id" } },
    {
      pattern = "@keyframes%s+()[%w_%-]+",
      type = { "directive", "keyframes" },
    },
    { pattern = "[%a_%-][%w_%-]*", type = "name" },
    { pattern = "%s+", type = "space" },
    { pattern = "[{};:,()]", type = "punct" },
  },
  symbols = {},
}

-- Each step names an element or one of its attributes. The relationship
-- leads to the next step, or from the last step to the completion site.
local kinds = { ["."] = "class", ["#"] = "id", [""] = "element" }
local relations = { [">"] = "child", ["+"] = "next", ["~"] = "following" }
local word_chars = "%w_%-\128-\255"
local word = "[" .. word_chars .. "]"
local component = "^([.#]?)(" .. word .. "+)()"

---Parse both unfinished attribute tests at the caret and complete ones
---earlier in a selector. Keep positions relative to this source string.
---@param text string
---@param start integer
---@param quote? string
local function end_quote(text, start, quote)
  local pos = start
  while pos <= #text do
    local special = text:find("[" .. quote .. "\\]", pos)
    if not special then break end
    if text:sub(special, special) == quote then return special end
    pos = special + 2
  end
end

---Read an attribute test, retaining incomplete names and values for
---completion.
---@param text string
---@param pos integer
local function attribute(text, pos)
  local first = text:match("^%[%s*()", pos)
  local name, stop = text:match("^(" .. word .. "*)()", first)
  local attr = { first = first, last = stop, name = name:lower() }
  if name == "" then return attr end
  local op, value = text:match("^%s*([~|^$*]?=)%s*()", stop)
  if not op then
    attr.after = text:match("^%s*%]()", stop)
    return attr
  end
  attr.operator = op
  local quote = text:sub(value, value)
  if quote == "'" or quote == '"' then
    attr.quote, attr.start = quote, value + 1
    attr.stop = end_quote(text, attr.start, quote)
    if not attr.stop then
      attr.stop = text:find("[\r\n]", attr.start) or #text + 1
      return attr
    end
    stop = attr.stop + 1
  else
    attr.start = value
    attr.stop = text:match("^" .. word .. "*()", value)
    if value == attr.stop then return attr end
    stop = attr.stop
  end
  attr.value = text:sub(attr.start, attr.stop - 1):gsub("\\([\\'\"])", "%1")
  attr.flags, attr.flag, attr.after = text:match("^%s*()([iIsS]?)%s*%]()", stop)
  if not attr.flags then attr.flags = text:match("^%s+()", stop) end
  return attr
end

-- HTML's default case rules for attribute selectors. An explicit flag
-- overrides this list, including for enumerated values such as input type.
local insensitive = {}
for name in
  ([[
  accept accept-charset align alink axis bgcolor charset checked clear
  codetype color compact declare defer dir direction disabled enctype face
  frame hreflang http-equiv lang language link media method multiple nohref
  noresize noshade nowrap readonly rel rev rules scope scrolling selected
  shape target text type valign valuetype vlink
]]):gmatch("%S+")
do
  insensitive[name] = true
end

---Build a value predicate for the comparison operator and case flag.
---@param attr table
local function matches(attr)
  local wanted, op = attr.value, attr.operator
  if not op then return end
  local fold = attr.flag:lower() == "i"
    or attr.flag == "" and insensitive[attr.name]
  if fold then wanted = wanted:lower() end
  ---@param value string
  return function(value)
    if not value then return false end
    if fold then value = value:lower() end
    if op == "=" then return value == wanted end
    if op == "|=" then
      return value == wanted or value:sub(1, #wanted + 1) == wanted .. "-"
    end
    if wanted == "" then return false end
    if op == "^=" then return value:sub(1, #wanted) == wanted end
    if op == "$=" then return value:sub(-#wanted) == wanted end
    if op == "*=" then return value:find(wanted, 1, true) ~= nil end
    for token in value:gmatch("%S+") do
      if token == wanted then return true end
    end
  end
end

---Delimiters in a quoted value belong to the value, even in a URL.
---@param prefix string
local function selector_head(prefix)
  local statement, first, pos, bracket = 1, 1, 1
  local depth = 0
  while pos <= #prefix do
    pos = prefix:find("[{};,()%[%]'\"\\]", pos)
    if not pos then break end
    local char = prefix:sub(pos, pos)
    if char == "'" or char == '"' then
      pos = end_quote(prefix, pos + 1, char)
      if not pos then break end
    elseif char == "\\" then
      pos = pos + 1
    elseif char == "[" then
      bracket = pos
    elseif char == "]" then
      bracket = nil
    elseif char == "(" then
      depth = depth + 1
    elseif char == ")" then
      depth = math.max(0, depth - 1)
    elseif char ~= "," or depth == 0 then
      first, bracket, depth = pos + 1, nil, 0
      -- A comma separates both selectors and layers of a declaration.
      if char ~= "," then statement = first end
    end
    pos = pos + 1
  end
  return prefix:sub(first),
    bracket and bracket - first + 1,
    prefix:sub(statement, bracket and bracket - 1 or #prefix)
end

---Split a selector into compound steps and the combinators between them.
---@param text string
local function chain(text)
  local pos = text:find("%S")
  if not pos or #text - pos > 1024 then return end
  local steps = {}
  while pos <= #text do
    if #steps == 24 then return end
    local step, after
    if text:sub(pos, pos) == "[" then
      local attr = attribute(text, pos)
      if not attr.after then return end
      step = { kind = "attribute", name = attr.name, matches = matches(attr) }
      after = attr.after
    else
      local marker, name, stop = text:match(component, pos)
      if not name then return end
      step = {
        name = marker == "" and name:lower() or name,
        kind = kinds[marker],
      }
      after = stop
    end
    -- A pseudo-selector modifies the current element. Combinators and
    -- commas in its arguments do not change the outer selector chain.
    while text:sub(after, after) == ":" do
      local next_pos = text:match("^::?" .. word .. "+()", after)
      if not next_pos then return end
      after = text:match("^%b()()", next_pos) or next_pos
    end
    local combinator, stop = text:match("^%s*([>+~]?)%s*()", after)
    local relation = relations[combinator]
      or (stop > after and "descendant" or "same")
    step.relation = relation
    steps[#steps + 1] = step
    pos = stop
  end
  return steps
end

---The scanner stores selector names without their punctuation. Keep the
---marker and any preceding compound selector outside the replacement span.
---@param prefix string
---@param name string
---@param suffix string
---@param marker string
local function selector(prefix, name, suffix, marker)
  if name:find("^%-?%d") or prefix:sub(-1) == "\\" then return false end
  local head, open, statement = selector_head(prefix)
  if open then return false end
  if statement:lower():match("url%s*%([^)]*$") then return false end
  -- A hash in a declaration can start a color, and a dot a decimal.
  if
    statement:match("^%s*[%w_%-]+%s*:")
    and not suffix:match("^[^;}]*{")
    and not statement:match(":[%w%-]+%([^)]*$")
  then
    return false
  end
  local element = marker ~= "." and marker ~= "#"
  if element then head = head .. marker end
  local steps = chain(head)
  return not element or steps ~= nil, steps
end

---Prefer portable spellings when the empty prefix also matches vendor
---extensions. A typed prefix can still reach every entry in the catalog.
---@param tag slp.tag
local function standard_priority(tag)
  return tag.name:sub(1, 1) == "-" and -30 or 0
end

local selector_arguments = {
  [":has"] = true,
  [":is"] = true,
  [":not"] = true,
  [":where"] = true,
  [":host"] = true,
  [":host-context"] = true,
  [":nth-child"] = true,
  [":nth-last-child"] = true,
  [":slotted"] = true,
  [":cue"] = true,
  selector = true,
}

---Offer pseudo-classes or pseudo-elements for the typed colon prefix.
---@param prefix string
---@param name string
---@param suffix string
---@param marker string
---@param library? slp.index
local function pseudo(prefix, name, suffix, marker, library)
  if prefix:sub(-1) == ":" or name:find("^%-?%d") then return false end
  local _, open, statement = selector_head(prefix)
  if open then return false end
  -- An unfinished media feature, URL or value function isn't a selector.
  -- Allow selector lists nested inside :is(), :has(), selector(), etc.
  local outer = statement:sub(-2048):gsub("%b()", "")
  local call = outer:match("(:?[%w_%-]*)%([^()]*$")
  if call and not selector_arguments[call:lower()] then return false end

  local line = statement:match("([^\n]*)$")
  if line:match("^%s*%$") or line:match("^%s*%-%-") then return false end
  if marker == ":" and not suffix:match("^[^;}]*{") then
    -- A bare name can introduce either a declaration or a type selector.
    -- Look up just this spelling, including inside an inline style.
    local bare = line:match("^%s*([%a_%-][%w_%-]*)%s*$")
    if bare then
      if line:find("%s$") or suffix:match("^%s*;") then return false end
      if not library and prefix:find("[{;]") then return false end
      for tag in pairs(library and library.names[bare:lower()] or {}) do
        if tag.kind == "property" then return false end
      end
    end
  end
  return true,
    {
      library = true,
      priority = standard_priority,
      ---Adapt the selected spelling to the surrounding selector syntax.
      ---@param spelling string
      ---@param tag slp.tag
      insert = function(spelling, tag)
        if tag.declaration and tag.declaration:find("(", 1, true) then
          if suffix:sub(1, 1) == "(" then return spelling, #spelling + 1 end
          return spelling .. "()", #spelling + 1
        end
        return spelling
      end,
    }
end

local range = "()" .. word .. "*()"
rules.contexts = {
  {
    pattern = "::" .. range,
    kind = "pseudoElement",
    accept = pseudo,
    keep_literals = true,
  },
  {
    pattern = ":" .. range,
    kind = "pseudoClass",
    accept = pseudo,
    keep_literals = true,
  },
  {
    pattern = "%." .. range,
    kind = "class",
    accept = selector,
    keep_literals = true,
  },
  {
    pattern = "#" .. range,
    kind = "id",
    accept = selector,
    keep_literals = true,
  },
  {
    pattern = "[%s>+~]" .. range,
    kind = "element",
    accept = selector,
    keep_literals = true,
  },
  {
    pattern = "^" .. range,
    kind = "element",
    accept = selector,
    keep_literals = true,
  },
}

---Offer each whitespace-separated word of a project attribute value.
---@param value string
---@param emit function
local function project_words(value, emit)
  for pos, token in value:gmatch("()(%S+)") do
    emit(token, pos - 1)
  end
end

---Select the value spellings appropriate to this attribute operator.
---@param op string
---@param partial string
local function project_value(op, partial)
  if op == "~=" then return project_words end
  local needle = partial:lower()
  ---@param value string
  ---@param emit function
  return function(value, emit)
    emit(value)
    if op == "|=" then
      local language = value:match("^([^-]+)%-")
      if language then emit(language) end
    elseif op == "$=" or op == "*=" then
      -- A suffix or substring can start in the middle of a literal.
      local start
      if needle ~= "" then
        start = value:lower():find(needle, 1, true)
      elseif op == "$=" then
        start = value:find("%.[%w_-]+$")
      end
      if start and start > 1 then emit(value:sub(start), start - 1) end
    end
  end
end

---Quote or escape an attribute value for the current insertion site.
---@param value string
---@param quote? string
local function insert_value(value, quote)
  if
    not quote
    and value:match("^" .. word .. "+$")
    and not value:match("^%-?%d")
    and value ~= "-"
  then
    return value
  end
  local delimiter = quote or '"'
  value = value:gsub("\\", "\\\\"):gsub(delimiter, "\\" .. delimiter)
  if quote then return value end
  return delimiter .. value .. delimiter
end

---Reuse the HTML interfaces when there is no matching project element.
---Never combine unrelated attributes from different elements.
---@param db table
---@param partial string
---@param element? string
---@param key? string
local function defaults(db, partial, element, key)
  if not db then return {} end
  local filter = { phrase = "attribute", imports = {}, preferred = {} }
  local items = {}
  if not key then
    for name, item in pairs(db.index:complete(partial, nil, nil, filter)) do
      if not element or not item.tag.scope then items[name] = item end
    end
    if element then
      for name, item in pairs(db.index:complete(partial, nil, element, filter)) do
        items[name] = item
      end
    end
  else
    for tag in pairs(db.index.names[key] or {}) do
      if
        tag.kind == "attribute"
        and (not element or not tag.scope or tag.scope == element)
      then
        for _, choice in ipairs(tag.values or {}) do
          if choice:sub(1, #partial):lower() == partial:lower() then
            items[choice] = {
              tag = { kind = "value" },
              desc = tag.documentation or key,
            }
          end
        end
      end
    end
  end
  return items
end

local operators = {
  ["="] = "Match the entire attribute value.",
  ["~="] = "Match one word in a whitespace-separated list.",
  ["|="] = "Match this value alone or followed by a hyphen, as in a language tag.",
  ["^="] = "Match the beginning of the attribute value.",
  ["$="] = "Match the end of the attribute value.",
  ["*="] = "Match a substring anywhere in the attribute value.",
}
local flags = {
  i = "Match ASCII letters without regard to case.",
  s = "Match the attribute value case-sensitively.",
}

rules.context_library = "HTML"

---The host editor may split a CSS identifier at every hyphen. Use the
---guest spelling on both sides of the caret, including in markup.
---@param text string
---@param col integer
local function identifier(text, col)
  local first = text:sub(1, col - 1):match("^.*[^" .. word_chars .. "]()") or 1
  local last = text:match("^" .. word .. "*()", col)
  return first, last
end

---Locate the start of a declaration in the current rule.
---@param code string
local function declaration_start(code) return code:match("^.*[{};]()") or 1 end

local properties = { library = true, priority = standard_priority }

---Return the byte range to replace for this selector or property.
---@param text string
---@param col integer
---@param doc core.doc
---@param line integer
---@param syntax table
function rules.word_range(text, col, doc, line, syntax)
  local inline = doc.slp_region == "declarations"
  local first, last = identifier(text, col)
  if inline or text:sub(first, last - 1):find("-", 1, true) then
    local prefix =
      require("plugins.slp.scanners.scanner").prefix(syntax, doc, line, col)
    local pos = prefix and declaration_start(prefix)
    if
      pos
      and prefix:match("^%s*" .. word .. "*$", pos)
      and (
        inline
        or pos > 1
          and prefix:sub(pos - 1, pos - 1) ~= "}"
          and not text:sub(last):match("^[^;}]*{")
      )
    then
      local custom = text:sub(first, first + 1) == "--"
      return first, last, "property", not custom and properties or nil
    end
    if inline then return false end
  end
  if
    not text:sub(1, col - 1):find("[", 1, true)
    and (line == 1 or not doc.lines[line - 1]:find("[", 1, true))
  then
    return
  end
  local scanner = require "plugins.slp.scanners.scanner"
  local prefix = scanner.prefix(syntax, doc, line, col, false, true)
  if not prefix then return end
  local head, open, statement = selector_head(prefix)
  if not open then return end
  if #head - head:find("%S") > 1024 then return end
  local before = head:sub(1, open - 1)
  if statement:lower():match("url%s*%([^)]*$") or before:sub(-1) == "\\" then
    return
  end
  if
    statement:match("^%s*[%w_%-]+%s*:%s*$")
    or statement:match("^%s*[%w_%-]+%s*:%s+")
  then
    return
  end
  local suffix = text:sub(col):match("^[^\r\n]*")
  -- A following space can belong to the next part of the selector, or
  -- to a masked closing tag in an embedded stylesheet.
  if suffix:match("^%s") and (head:match("%[%s*$") or head:match("=%s*$")) then
    suffix = ""
  end
  local attr = attribute(head .. suffix, open)
  local caret = #head + 1
  local steps = chain(before) or {}
  local element
  for i = #steps, 1, -1 do
    local step = steps[i]
    if step.relation ~= "same" then break end
    if step.kind == "element" then
      element = step.name
      break
    end
  end
  ---Capture the selector span with its semantic kind.
  ---@param first integer
  ---@param last integer
  ---@param kind? string
  local function range(first, last, kind)
    if first and first <= caret and caret <= last and col > caret - first then
      return col + first - caret, col + last - caret, kind, steps
    end
  end
  if caret <= attr.last then
    ---Supply known attribute names when the project has no matching tags.
    ---@param db table
    ---@param partial string
    steps.fallback = function(db, partial) return defaults(db, partial, element) end
    return range(attr.first, attr.last, "attribute")
  elseif head:match("^%s*[~|^$*]?$", attr.last) then
    local first = head:match("^%s*()", attr.last)
    local stop = (head .. suffix):match("^[~|^$*]?=?()", first)
    steps = { choices = operators }
    return range(first, stop, "operator")
  elseif attr.start and caret <= attr.stop then
    steps.source = {
      kind = "attribute",
      name = attr.name,
      project = project_value(attr.operator, head:sub(attr.start)),
    }
    ---@param name string
    steps.insert = function(name) return insert_value(name, attr.quote) end
    ---Fall back to values declared for this element and attribute.
    ---@param db table
    ---@param partial string
    steps.fallback = function(db, partial)
      return defaults(db, partial, element, attr.name)
    end
    -- Without a closing quote the rest of this line may already belong
    -- to a different language (for example, the end of a style block).
    local stop = attr.quote and not attr.value and caret or attr.stop
    return range(attr.start, stop, "value")
  elseif attr.flags and caret >= attr.flags then
    steps = { choices = flags }
    local stop = (head .. suffix):match("^[iIsS]?()", attr.flags)
    return range(attr.flags, stop, "modifier")
  end
end

rules.context_only = {
  class = true,
  id = true,
  element = true,
  pseudoClass = true,
  pseudoElement = true,
}
rules.properties = { custom = "property" }

---Keep identifiers searchable at their exact byte columns. A rule gets
---one display row for its entire selector list, including bare elements,
---combinators and pseudo-classes that have no individual project symbol.
---@param s slp.scanner
function rules.extract(s)
  local stack, skipped, group = {}, 0, 0
  local parent, first, previous, names, pieces, size, property
  ---Start a fresh selector after completing the previous rule.
  local function reset()
    first, previous, names, pieces, size, property = nil, nil, nil, nil, 0, nil
    group = 0
  end
  ---Append a token to the current selector.
  ---@param t slp.token
  local function append(t)
    if not first then
      first, pieces, size = t, {}, 0
    end
    -- Long/minified lists still contribute all their individual names.
    if size < 1024 then
      local gap = previous and previous.col + #previous.text
      if
        previous
        and (
          t.line ~= previous.line
          or t.col > gap
            and s.lines[t.line]
              :sub(gap, t.col - 1)
              :gsub("/%*.-%*/", "")
              :find("%s")
        )
      then
        pieces[#pieces + 1] = " "
        size = size + 1
      end
      size = size + #t.text
      pieces[#pieces + 1] = size <= 1024 and t.text or "…"
    end
    previous = t
    if
      t.role == "keyframes"
      or t.role == "mixin"
      or (t.role == "class" or t.role == "id") and first.text ~= "@"
    then
      names = names or {}
      names[#names + 1] = t
    end
  end
  ---Emit a selector symbol at its original source coordinates.
  ---@param t slp.token
  ---@param kind string
  ---@param structural? boolean
  local function emit(t, kind, structural)
    local tag = Tree.emit(s, parent, t, kind, structural)
    if tag then
      -- A heading such as @media groups rows, but is not a namespace.
      if parent and parent.indexed then
        tag.scope, tag.scope_kind = parent.scope, parent.scope_kind
      end
      tag.last, tag.stop = t.line, #s.lines[t.line] + 1
    end
    return tag
  end
  ---Open a nested declaration block for this selector.
  ---@param indent? integer
  local function open(indent)
    if #stack >= Tree.limit then
      skipped = skipped + 1
      return
    end
    local tag
    if first and not property then
      local label = table.concat(pieces)
      if names then
        for _, token in ipairs(names) do
          local symbol = emit(token, token.role)
          if symbol then
            if tag then
              symbol.outline = false
            else
              tag = symbol
              tag.outline = { name = label, line = first.line, col = first.col }
            end
          end
        end
      else
        local kind = first.text == "@" and "group" or "selector"
        tag =
          emit({ text = label, line = first.line, col = first.col }, kind, true)
      end
    end
    stack[#stack + 1] = { tag = tag, parent = parent, indent = indent }
    parent = tag or parent
  end
  ---Finish the current rule at its closing token.
  ---@param t slp.token
  local function close(t)
    if skipped > 0 then
      skipped = skipped - 1
      return
    end
    local top = stack[#stack]
    if not top then return end
    if top.indent then
      Tree.finish(s, top.tag, t)
    elseif top.tag then
      top.tag.last, top.tag.stop = t.line, t.col + 1
    end
    stack[#stack], parent = nil, top.parent
  end
  while s:peek() ~= s.eof do
    local t = s:take()
    local text = t.text
    -- Sass also handles SCSS. A brace on the next line and a selector
    -- list continued after a comma still belong to the pending header.
    if
      s.rules.indented
      and first
      and t.line ~= previous.line
      and group == 0
      and text ~= "{"
      and previous.text ~= ","
      and (#stack == 0 or stack[#stack].indent)
    then
      if
        t.col > first.col
        or names and (first.text == "." or first.text == "#")
      then
        open(first.col)
      end
      reset()
    end
    if s.rules.indented and not first then
      while
        #stack > 0
        and stack[#stack].indent
        and stack[#stack].indent >= t.col
      do
        close(t)
      end
    end
    if group == 0 and text == "{" then
      open()
      reset()
    -- Recover at the block boundary even while a function call is incomplete.
    elseif group == 0 and text == ";" or text == "}" then
      if text == "}" then close(t) end
      reset()
    else
      if text == "(" or text == "[" then
        group = group + 1
      elseif text == ")" or text == "]" then
        group = math.max(0, group - 1)
      end
      if
        s.rules.properties[t.role]
        and group == 0
        and (not first or first.text == s.rules.property_prefix)
      then
        t.text = text:gsub("%s+$", "")
        emit(t, s.rules.properties[t.role])
        property = true
      end
      append(t)
    end
  end
  if
    s.rules.indented
    and first
    and names
    and (first.text == "." or first.text == "#")
    and (#stack == 0 or stack[#stack].indent)
  then
    open(first.col)
  end
  for _, frame in ipairs(stack) do
    Tree.finish(s, frame.tag)
  end
end

---Identify the property and the value fragment being edited.
---@param doc core.doc
---@param line integer
---@param col integer
---@param values table
---@param syntax table
function rules.value_context(doc, line, col, values, syntax)
  local code = require("plugins.slp.scanners.scanner").prefix(
    syntax or rules,
    doc,
    line,
    col
  )
  if not code then return end
  local declaration = code:sub(declaration_start(code))
  if syntax and syntax.indented then
    local current = declaration:match("([^\n]*)$")
    if current:match("^%s*[%a%-][%w%-]*%s*:") then declaration = current end
  end
  local property, value = declaration:match("^%s*([%a%-][%w%-]*)%s*:%s*(.*)$")
  if not property or value:gsub("%b()", ""):find("[:!()]") then return end
  -- A selector (including a nested selector) can also contain colons.
  if doc.lines[line]:sub(col):match("^[^;}]*{") then return end
  return property:lower(), value, identifier(doc.lines[line], col)
end

local global = {
  inherit = true,
  initial = true,
  unset = true,
  revert = true,
  ["revert-layer"] = true,
}
local boxes = {
  margin = true,
  padding = true,
  inset = true,
  ["border-color"] = true,
  ["border-style"] = true,
  ["border-width"] = true,
  ["scroll-margin"] = true,
  ["scroll-padding"] = true,
}
local box_forms = {
  { "all" },
  { "vertical", "horizontal" },
  { "top", "horizontal", "bottom" },
  { "top", "right", "bottom", "left" },
}

---Build a shorthand signature with the active component selected.
---@param property string
---@param parts string[]
---@param current integer|false
local function form(property, parts, current)
  local text = property .. ": "
  local start
  for i, part in ipairs(parts) do
    if i > 1 then text = text .. " " end
    if i == current then start = #text + 1 end
    text = text .. part
  end
  return { text = text, start = start, parameter = parts[current] }
end

---Restrict a value list without modifying the shared catalog.
---@param values table
---@param accept function
local function filter(values, accept)
  local result = {}
  for _, value in ipairs(values) do
    if accept(value) then result[#result + 1] = value end
  end
  return result
end

local background_parts = {
  image = "none url() linear-gradient() radial-gradient() conic-gradient() image-set() repeating-linear-gradient() repeating-radial-gradient() repeating-conic-gradient()",
  horizontal = "left right",
  vertical = "top bottom",
  position = "center",
  size = "cover contain auto",
  length = "0 calc() min() max() clamp()",
  attachment = "scroll local fixed",
  repeat_mode = "repeat no-repeat round space",
  repeat_pair = "repeat-x repeat-y",
  box = "padding-box border-box content-box",
}
local roles = {}
for kind, words in pairs(background_parts) do
  for word in words:gmatch("%S+") do
    roles[word] = kind
  end
end

---Identify which component of a background layer a token can fill.
---@param token string
local function classify(token)
  if token:find("^[%+%-%.%d]") then return "length" end
  if token == "var()" or token == "env()" then return "unknown" end
  return roles[token] or "color"
end

---A position and its optional size are one component of an unordered
---layer. A comma resets all component counts except the final color.
---@param text string
---@param values table
local function background(text, values)
  local used, position, size = {}, {}, {}
  local after_slash, closed, previous, invalid = false, false
  for token in text:gsub("([/,])", " %1 "):gmatch("%S+") do
    local role = classify(token)
    if token == "," then
      if used.color then invalid = true end
      used, position, size, after_slash, closed = {}, {}, {}, false, false
    elseif token == "/" then
      if #position == 0 or closed or after_slash then invalid = true end
      after_slash = true
    elseif
      role == "size"
      or after_slash
        and not closed
        and (role == "length" or role == "unknown")
    then
      size[#size + 1] = token
      if token == "cover" or token == "contain" or #size == 2 then
        closed = true
      end
    elseif
      role == "horizontal"
      or role == "vertical"
      or role == "position"
      or role == "length"
    then
      position[#position + 1] = role
      used[role] = true
    else
      if #position > 0 then closed = true end
      if role == "box" or role == "repeat_mode" then
        used[role] = (used[role] or 0) + 1
      else
        used[role] = true
      end
    end
    previous = role
  end
  local size_required = after_slash and #size == 0
  local allow_size = after_slash and not closed
  local allow_position = not after_slash and not closed and #position < 4
  local allow_repeat = not used.repeat_pair
    and (
      not used.repeat_mode
      or used.repeat_mode == 1 and previous == "repeat_mode"
    )
  local allow_box = not used.box or used.box == 1 and previous == "box"
  local components = {
    "image",
    "position",
    "/ size",
    "repeat",
    "attachment",
    "origin",
    "clip",
    "color",
  }
  ---Check whether another component of this kind fits the current layer.
  ---@param value string
  local function available(value)
    if invalid then return false end
    if global[value] then return text:match("^%s*$") end
    local role = classify(value:lower())
    if role == "size" then
      return allow_size and (#size == 0 or value == "auto")
    end
    if role == "length" then return allow_size or allow_position end
    if size_required then return false end
    if role == "position" then return allow_position and #position < 2 end
    if role == "horizontal" or role == "vertical" then
      return allow_position and not used[role]
    end
    if role == "repeat_mode" then return allow_repeat end
    if role == "repeat_pair" then
      return allow_repeat and not used.repeat_mode
    end
    if role == "box" then return allow_box end
    return not used[role]
  end
  local next_parts = {}
  ---Advance through compatible components of a shorthand.
  ---@param i integer
  ---@param allowed boolean
  local function next_part(i, allowed)
    if allowed then next_parts[#next_parts + 1] = components[i] end
  end
  next_part(1, not used.image and not size_required)
  next_part(2, allow_position)
  next_part(3, allow_size or allow_position and #position > 0)
  next_part(4, allow_repeat and not size_required)
  next_part(5, not used.attachment and not size_required)
  next_part(6, not used.box and not size_required)
  next_part(7, allow_box and not size_required)
  next_part(8, not used.color and not size_required)
  local help
  if allow_size then
    help = size_required
        and "Size after / takes cover, contain, or width and optional height."
      or "Add a height or continue with another component."
  elseif invalid then
    help =
      "Use / immediately after a position. Only the last layer accepts a color."
  elseif #next_parts > 0 then
    help = "Next choices include " .. table.concat(next_parts, ", ") .. "."
  end
  if not used.color and not size_required and not invalid then
    help = (help and help .. " " or "") .. "Use a comma to start another layer."
  end
  local active = allow_size and 3 or allow_position and #position > 0 and 2
  return {
    rows = { form("background", components, active) },
    help = help,
    choices = filter(values, available),
  }
end

---Select the signature and remaining choices for a property value.
---@param property string
---@param text string
---@param partial string
---@param values table
function rules.value_signature(property, text, partial, values)
  if not boxes[property] and property ~= "background" then return end
  -- Ignore separators in URLs, gradients, calc() and other nested functions.
  local before = text:sub(1, #text - #partial):lower():gsub("%b()", "()")
  if global[before:match("^%s*(%S+)%s*$")] then
    return { choices = {}, rows = {} }
  end
  if property == "background" then return background(before, values) end
  local slot = 1
  for _ in before:gmatch("%S+") do
    slot = slot + 1
  end
  local rows = {}
  for n = slot, #box_forms do
    rows[#rows + 1] = form(property, box_forms[n], slot)
  end
  local choices = slot > 4 and {}
    or slot == 1 and values
    or filter(values, function(v) return not global[v] end)
  return { rows = rows, choices = choices }
end

return rules
