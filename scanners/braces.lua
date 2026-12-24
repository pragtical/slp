---Common lexical rules for the brace-delimited languages. A syntax can
---prepend its own patterns and assign declaration roles to keywords.

local utf8 = require "utf8extra"
local Construction = require "plugins.slp.analysis.construction"
local Languages = require "plugins.slp.protocol.languages"

---Assemble a tokenizer specification with package-specific keywords and
---patterns.
---@param name string
---@param extra table[]
---@param keywords table
local function build(name, extra, keywords)
  local patterns = {}
  for _, p in ipairs(extra) do
    patterns[#patterns + 1] = p
  end
  for _, p in ipairs {
    { pattern = "//.*", type = "comment" },
    { pattern = { "/%*", "%*/" }, type = "comment" },
    { pattern = { '"', '"', "\\" }, type = "literal" },
    { pattern = { "'", "'", "\\" }, type = "literal" },
    { pattern = "[%a_][%w_]*", type = "name" },
    { pattern = "=>", type = "arrow" },
    { pattern = "%s+", type = "space" },
    { pattern = "[{}%[%]();,=*:.]", type = "punct" },
  } do
    patterns[#patterns + 1] = p
  end
  local symbols = {}
  keywords.control = keywords.control
    or "if else switch while do return for catch"
  for kind, names in pairs(keywords) do
    for word in names:gmatch("%S+") do
      symbols[word] = kind
    end
  end
  return { name = name .. " symbols", patterns = patterns, symbols = symbols }
end

---Read a declaration's type annotation into its symbol record.
---@param s slp.scanner
---@param tag slp.tag
local function annotation(s, tag)
  if s:peek().text == ":" then
    s:take()
    if s:peek().text == "?" then s:take() end
    local first = s:peek()
    local word = first.word or first.text
    if s.rules.dynamic_returns and s.rules.dynamic_returns[word] then
      tag.typeref = word
      s:take()
    else
      tag.typeref = s:qualified()
    end
  end
end

local directive_actions = {
  open = true,
  branch = true,
  close = true,
  skip = true,
}

---Record a header reference at the first byte inside its delimiters.
---@param s slp.scanner
---@param token slp.token
local function header(s, token)
  local name = token.text:sub(2, -2)
  s:reference(
    { text = name, col = token.col + 1, line = token.line },
    "header",
    token.text:sub(1, 1) == '"' and "local" or "system"
  )
end

---Consume a directive at the start of a line without treating its arguments as
---declarations.
---@param s slp.scanner
---@param token slp.token
---@param rules table
local function directive(s, token, rules)
  local keyword = s:peek()
  if
    keyword.line ~= token.line
    or s.lines[token.line]:sub(1, token.col - 1):find("%S")
  then
    return
  end
  local action = rules[keyword.word or keyword.text]
  local import = s.imports[#s.imports]
  if token.role == "directive" and keyword.role == "macro" then
    s:emit(s:take(), "macro")
    action = "macro"
  elseif token.role == "directive" and keyword.role == "header" then
    header(s, s:take())
    action = "import"
  elseif import and import.line == token.line then
    action = "import"
  elseif not directive_actions[action] then
    return
  end
  -- Consume the whole directive, including continued lines. A "skip"
  -- directive leaves the pending declaration and branch stack untouched.
  local line = token.line
  while
    rules.continuation
    and s.lines[line]
    and s.lines[line]:match("(%S)%s*$") == rules.continuation
  do
    line = line + 1
  end
  while s:peek() ~= s.eof and s:peek().line <= line do
    -- Replacement text can contain calls, modifiers or unmatched braces.
    -- Record the calls without changing the surrounding declaration.
    local part = s:take()
    if
      action == "macro"
      and part.role == "name"
      and s:peek().text == "("
      and s:peek().line <= line
    then
      s:reference(part)
    end
  end
  return action
end

---Mutually exclusive declarations may represent one binding. Inner groups
---are already complete here. Two independent definitions in the same arm
---make the outer group ambiguous, even if another arm defines the name.
---@param s slp.scanner
---@param start slp.token
local function group_alternatives(s, start)
  local arms = start.arms
  if not arms or #arms < 2 then return end
  local groups = {}
  for arm, first in ipairs(arms) do
    local last = arms[arm + 1] or #s.tags + 1
    for i = first, last - 1 do
      if i % 512 == 0 and s.checkpoint and s.checkpoint() == false then
        error("cancelled", 0)
      end
      local tag = s.tags[i]
      if s.rules.conditionals.reference_kinds[tag.kind] then
        local key = tag.kind .. "\0" .. (tag.scope or "") .. "\0" .. tag.name
        local group = groups[key] or { first = arm }
        groups[key] = group
        local identity = tag.extra and tag.extra.reference_group or tag
        if group.arm == arm and group.identity ~= identity then
          group.ambiguous = true
        end
        group.arm, group.identity = arm, identity
        group[#group + 1] = tag
      end
    end
  end
  for _, group in pairs(groups) do
    if not group.ambiguous and group.first ~= group.arm then
      for _, tag in ipairs(group) do
        tag.extra = tag.extra or {}
        tag.extra.reference_group = start.line
      end
    end
  end
end

---An inline destructor uses the constructor's name. An out-of-line one
---gets its owner from the same qualifier as an ordinary method.
---@param s slp.scanner
---@param prefix slp.token
local function destructor(s, prefix)
  local name = s:peek()
  if
    name.role ~= "name"
    or name.line ~= prefix.line
    or name.col ~= prefix.col + #prefix.text
    or s:peek(2).text ~= "("
  then
    return
  end
  local qualify = s.rules.callable_scope
  local scope = qualify
    and qualify(s.lines[prefix.line], prefix.col, s.scope, s.owner)
  if scope then
    if scope:match("([^.]+)$") ~= name.text then return end
  elseif not Construction.declaration(s.rules.construction, s.owner, name) then
    return
  end
  s:take()
  return {
    text = prefix.text .. name.text,
    line = prefix.line,
    col = prefix.col,
    role = "name",
  },
    scope
end

---Prototypes and abstract declarations must never become the parent of the
---following definition. Only attach a pending declaration to its own body.
---@param s slp.scanner
---@param options table
local function extract(s, options)
  local pending, previous, before, owner, access, return_type
  -- File-wide exports and flow state need a complete pass. Other grammars
  -- can restart between declarations once the entire stack is empty.
  local boundaries = not (
      s.rules.exports
      or s.rules.branches
      or s.rules.commands
      or s.rules.declaration and not s.rules.incremental_declarations
    ) and s.boundaries
  ---Recognize modifiers that extend a type before the declared name.
  ---@param token slp.token
  local function type_suffix(token)
    return token.text == "*"
      or token.text == "&"
      or s.rules.type_suffixes and s.rules.type_suffixes[token.text]
  end
  local conditionals, branches = s.rules.conditionals, {}
  ---A restart inside a conditional inherits the enclosing arm. Identity
  ---matters here, since two separate guards can have identical spelling.
  local function guards()
    local current = branches[#branches]
    local outer = s.range and s.range.guards
    if not current then return outer end
    if not current.guards then
      local list = outer and { table.unpack(outer) } or {}
      for _, branch in ipairs(branches) do
        if #list == 8 then break end
        local text = s.lines[branch.guard]:match("^%s*(.-)%s*$")
        list[#list + 1] = utf8.clean(text:sub(1, 120))
      end
      current.guards = list
    end
    return current.guards
  end
  local source_locals = s.file_role == "source"
    and s.rules.source_local_modifiers
  ---Emit the declaration with access inherited from its block.
  ---@param token slp.token
  ---@param kind string
  ---@param scope? string
  local function declare(token, kind, scope)
    local tag = s:emit(token, kind, scope)
    local block = s.blocks[#s.blocks]
    tag.access = access or (block and block.access)
    access = nil
    return tag
  end
  ---Link a distinct alias to the declared record type.
  ---@param record table
  ---@param name slp.token
  local function alias(record, name)
    if name.text == record.name then return end
    record.type_name = name.text
    s:emit(name, "type").typeref = record.name
  end
  ---Record a callable with its owner and optional result type.
  ---@param token slp.token
  ---@param scope? string
  ---@param result? string|table
  local function callable(token, scope, result)
    local method = scope
      or (s.owner and not s.func and s.owner.kind ~= "namespace")
    pending = declare(token, method and "method" or "function", scope)
    local conditions = guards()
    if conditions then
      pending.extra = pending.extra or {}
      pending.extra.condition = table.concat(conditions, " / ")
    end
    if scope then
      pending.scope_kind = scope == s.scope and s.owner and s.owner.kind
        or "class"
    end
    if options.type_first then
      local typeref = result
        or scope and return_type
        or s:type_before(token)
        or return_type
      if
        typeref
        and not (s.rules.inferred_types and s.rules.inferred_types[typeref])
      then
        pending.typeref = typeref
      end
    end
    if s:signature(pending) and options.return_annotations then
      annotation(s, pending)
    end
  end
  while s:peek() ~= s.eof do
    local t = s:take()
    local word = t.word or t.text
    local block = s.blocks[#s.blocks]
    local class = block
      and block.tag
      and not s.func
      and block.tag.kind ~= "namespace"
    -- A contextual keyword can be the name of a field or method. Keep
    -- its ordinary role as a modifier when followed by another name.
    if
      options.property_methods
      and class
      and s.rules.member_keywords
      and s.rules.symbols[word]
      and not pending
    then
      local next_text = s:peek().text
      if
        next_text == "("
        or next_text == "="
        or options.annotations and next_text == ":"
      then
        t = { role = "name", text = t.text, line = t.line, col = t.col }
      end
    end
    local action = conditionals
      and (t.text == conditionals.marker or t.role == "directive")
      and directive(s, t, conditionals)
    if t.role == "attribute" then
      s:skip_group("(", ")")
      action = "skip"
    end
    local grouped, grouped_kind
    if
      s.rules.grouped_declarator
      and not s.func
      and not pending
      and (t.role == "name" or type_suffix(t))
      and s:peek().text == "("
    then
      grouped, grouped_kind = s.rules.grouped_declarator(s, t, previous, class)
    end
    if action then
      if
        s.range
        and #branches == 0
        and (action == "branch" or action == "close")
      then
        s.range.invalid = true
      end
      -- Index declarations in every alternative. Restore the entry stack
      -- before each sibling so they can share opening or closing braces.
      if action == "open" then
        local blocks = {}
        for i, frame in ipairs(s.blocks) do
          blocks[i] = frame
        end
        branches[#branches + 1] = {
          line = t.line,
          guard = t.line,
          arms = conditionals.reference_kinds and { #s.tags + 1 },
          blocks = blocks,
          scope = s.scope,
          owner = s.owner,
          func = s.func,
          callable = s.callable,
          pending = pending,
          previous = previous,
          before = before,
          qualifier = owner,
          access = access,
          return_type = return_type,
          block_access = block and block.access,
          enum_value = block and block.enum_value,
          nesting = block and block.nesting,
        }
      elseif action == "branch" and #branches > 0 then
        local start = branches[#branches]
        start.guard, start.guards = t.line, nil
        if start.arms then start.arms[#start.arms + 1] = #s.tags + 1 end
        while
          #s.blocks > 0 and s.blocks[#s.blocks] ~= start.blocks[#s.blocks]
        do
          s:close(t)
        end
        for i = #s.blocks + 1, #start.blocks do
          s.blocks[i] = start.blocks[i]
        end
        local parent = s.blocks[#s.blocks]
        if parent then
          parent.access, parent.enum_value, parent.nesting =
            start.block_access, start.enum_value, start.nesting
        end
        s.scope, s.owner, s.func, s.callable =
          start.scope, start.owner, start.func, start.callable
        pending, previous, before = start.pending, start.previous, start.before
        owner, access, return_type =
          start.qualifier, start.access, start.return_type
      elseif action == "close" then
        local start = table.remove(branches)
        if start then group_alternatives(s, start) end
      end
    elseif
      source_locals
      and source_locals[word]
      and not class
      and not s.func
      and not pending
    then
      access = "local"
    elseif
      s.rules.construction
      and s.rules.construction.destructor_prefix == t.text
      and not s.func
      and not pending
    then
      local name, scope = destructor(s, t)
      if name then
        pending = declare(name, "destructor", scope)
        if scope then pending.scope_kind = "class" end
        s:signature(pending)
      end
    elseif grouped then
      if grouped_kind then
        declare(grouped, grouped_kind)
      else
        callable(grouped, nil, t.role == "name" and t.text or return_type)
      end
      return_type = nil
    elseif
      s.rules.declaration_heads
      and s.rules.declaration_heads[word]
      and not s.func
    then
      local name, receiver, result, kind = s.rules.declaration_heads[word](s, t)
      if name and kind then
        declare(name, kind, receiver).typeref = result
      elseif name then
        callable(name, receiver)
        pending.typeref = result
      end
    elseif s:instance_field(t) then
      pending, access, return_type = nil, nil, nil
    elseif
      (
        word == "namespace" and t.role == "type"
        or word == s.rules.package_keyword
      )
      and not s.func
      and not (previous and (previous.word or previous.text) == "using")
    then
      pending, access, return_type = s:namespace(t), nil, nil
    elseif s.rules.mixin and word == s.rules.mixin and class then
      local owner_tag = block.tag
      repeat
        local name = s:qualified()
        if not name then break end
        owner_tag.inherits = owner_tag.inherits
            and owner_tag.inherits .. "," .. name
          or name
        if s:peek().text ~= "," then break end
        s:take()
      until false
    elseif
      s.rules.group_import
      and word == s.rules.group_import
      and not s.func
      and not class
    then
      -- A group import can span lines and braces do not create scopes here.
      local parts = {}
      while
        #parts < 512
        and s:peek() ~= s.eof
        and s:peek().text ~= ";"
        and s:peek().line < t.line + 32
      do
        local part = s:take()
        local key = part.word or part.text
        if key == "as" then
          parts[#parts + 1] = " as "
        elseif key == "function" or key == "const" then
          parts[#parts + 1] = key .. " "
        else
          parts[#parts + 1] = part.text
        end
      end
      require("plugins.slp.analysis.imports").group(
        table.concat(parts),
        function(spec, alias, name) s:import(t.line, spec, alias, name) end
      )
    elseif
      s.rules.imports
      and s.rules.imports[word]
      and options.type_first
      and not s.func
      and not class
      and s:peek().text ~= "("
    then
      while
        s:peek() ~= s.eof
        and s:peek().line == t.line
        and s:peek().text ~= ";"
      do
        s:take()
      end
      pending, access, return_type = nil, nil, nil
    elseif
      word == s.rules.type_alias
      and s:peek().role == "type"
      and s:peek(2).role == "name"
      and s:peek(3).role == "name"
      and s:peek(4).text == ";"
    then
      -- A forward declaration introduces a type, even when the trailing
      -- alias repeats the tag name. Neither identifier is a variable write.
      local keyword = s:take()
      local record = declare(s:take(), keyword.word or keyword.text)
      alias(record, s:take())
      pending, access, return_type = nil, nil, nil
    elseif
      word == s.rules.type_alias
      and s:peek().role == "type"
      and (
        s:peek(2).text == "{"
        or s:peek(2).role == "name" and s:peek(3).text == "{"
      )
    then
      -- A trailing alias names a record only after its body. Remember
      -- the range of declarations instead of looking ahead through it.
      local keyword = s:take()
      local named = s:peek().role == "name"
      local kind = keyword.word or keyword.text
      local record = named and declare(s:take(), kind)
        or { name = "__anon" .. t.line, kind = kind }
      s:take()
      s:open(record)
      local body = s.blocks[#s.blocks]
      body.alias, body.named, body.first = t, named, #s.tags + 1
      pending, access, return_type = nil, nil, nil
    elseif t.text == "{" then
      s:open(pending)
      if
        options.type_first
        and not options.managed
        and pending
        and pending.kind == "class"
      then
        s.blocks[#s.blocks].access = "private"
      end
      pending, access, return_type = nil, nil, nil
    elseif t.text == "}" then
      if s.range and not block then s.range.invalid = true end
      local scope = s.scope
      s:close(t)
      if block and block.alias and s:peek().role == "name" then
        local name, record = s:take(), block.tag
        if not block.named then
          local tag = s:emit(name, record.kind, nil, block.alias.line)
          tag.last, tag.stop = name.line, name.col + #name.text
          tag.declaration = block.alias.text
            .. " "
            .. record.kind
            .. " { … } "
            .. name.text
          local full = tag.scope and tag.scope .. "." .. tag.name or tag.name
          for i = block.first, #s.tags - 1 do
            local child = s.tags[i]
            if child.scope == scope then
              child.scope = full
            elseif
              child.scope and child.scope:sub(1, #scope + 1) == scope .. "."
            then
              child.scope = full .. child.scope:sub(#scope + 1)
            end
          end
        else
          alias(record, name)
        end
      end
      pending, access, return_type = nil, nil, nil
    elseif t.text == ";" then
      if
        pending
        and options.type_first
        and pending.signature
        and (pending.kind == "method" or pending.kind == "function")
      then
        if pending.extra and pending.extra.declaration_scope then
          -- An explicit implementation may have an expression body.
          pending.last, pending.stop = t.line, t.col
        else
          pending.kind = "prototype"
        end
      end
      pending, access, return_type = nil, nil, nil
    elseif t.role == "header" then
      header(s, t)
    elseif t.role == "macro" then
      s:emit(t, "macro")
    elseif block and block.tag and block.tag.kind == s.rules.enum_kind then
      -- Commas inside initializers such as FLAG(1, 2) do not start a member.
      if t.text == "(" or t.text == "[" then
        block.nesting = (block.nesting or 0) + 1
      elseif t.text == ")" or t.text == "]" then
        block.nesting = math.max(0, (block.nesting or 0) - 1)
      elseif t.text == "," and (block.nesting or 0) == 0 then
        block.enum_value = nil
      elseif
        not block.enum_value
        and t.role == "name"
        and (block.nesting or 0) == 0
      then
        declare(t, "enumerator")
        block.enum_value = true
      end
    elseif
      t.role == "modifier"
      and (word == "private" or word == "protected" or word == "public")
    then
      if options.type_first and block and s:peek().text == ":" then
        block.access = word
        s:take()
      else
        access = word
      end
    elseif
      t.role == "type"
      and word == s.rules.enum_kind
      and s.rules.enum_modifiers
      and s.rules.enum_modifiers[s:peek().text]
      and s:peek(2).role == "name"
    then
      s:take()
      pending = declare(s:take(), word)
    elseif t.role == "type" and s:peek().role == "name" then
      local name = s:take()
      while s.rules.type_modifier and s:peek().role == "name" do
        local modifier =
          s.rules.type_modifier(word, name.text, s:peek().text, s:peek(2).text)
        if modifier == "prefix" then
          name = s:take()
        elseif modifier == "suffix" then
          s:take()
        else
          break
        end
      end
      if
        options.managed
          and not (s.rules.forward_types and s.rules.forward_types[word])
        or not options.type_first
        or s:peek().text == "{"
        or s:peek().text == ":"
        or s:peek().text == ";"
      then
        pending = declare(name, word)
        if
          s.rules.constructor_params
          and Construction.is_type(s.rules.construction, pending)
        then
          s:signature(pending)
        end
      else
        -- The next declarator follows the consumed name, as in "struct Point p".
        return_type, t = name.text, name
      end
    elseif
      s.rules.bases
      and s.rules.bases[word]
      and pending
      and (
        not pending.signature
        or Construction.is_type(s.rules.construction, pending)
      )
    then
      s:bases(pending, word)
    elseif t.role == "function" then
      if s:peek().text == "&" then s:take() end
      if s:is_name(class and s.rules.member_keywords) then
        callable(s:take())
      end
    elseif
      t.role == "binding" and s:is_name(class and s.rules.member_keywords)
    then
      local name = s:take()
      local value = s:peek(2)
      if s:peek().text == "=" and value.role == "function" then
        s:take()
        s:take()
        if s:peek().role == "name" then s:take() end
        callable(name)
      elseif
        options.property_methods
        and s:peek().text == "="
        and (
          value.text == "("
          or (value.role == "name" and s:peek(3).role == "arrow")
        )
      then
        s:take()
        local tag = declare(name, "variable")
        if value.text == "(" then
          s:signature(tag)
        else
          local param = s:take()
          tag.signature, tag.parameters =
            "(" .. param.text .. ")", { { name = param.text } }
          s.params[tag] = { param }
        end
        if options.annotations then annotation(s, tag) end
        if s:peek().role == "arrow" then
          s:take()
          tag.kind = "function"
          if s:peek().text == "{" then pending = tag end
        else
          tag.signature, tag.parameters = nil, nil
        end
      else
        local tag = declare(name, word == "const" and "constant" or "variable")
        if options.annotations then annotation(s, tag) end
      end
    elseif t.role == "variable" then
      if class then
        local tag = declare(t, "property")
        if before and before.role == "name" then
          tag.typeref = s:type_before(t) or before.text
        end
      elseif
        s.func
        and s.rules.local_declaration
        and s.rules.local_declaration(s, t, previous, before)
      then
        declare(t, "variable")
      elseif s:peek().text == "=" and s:peek(2).text ~= "=" then
        declare(t, "variable").write = true
      end
    elseif
      (t.role == "name" or (options.property_methods and t.role == "modifier"))
      and s:peek().text == "("
      and not pending
    then
      if
        class
        and Construction.declaration(s.rules.construction, block.tag, t)
        and previous
        and (
          previous.role == "modifier"
          or previous.text == "{"
          or previous.text == "}"
          or previous.text == ":"
          or previous.text == ";"
          or previous.line < t.line
        )
      then
        pending = declare(t, "constructor")
        s:signature(pending)
      elseif
        options.property_methods
        and class
        and previous
        and (
          previous.text == "{"
          or previous.text == "}"
          or previous.text == ";"
          or previous.role == "modifier"
        )
      then
        callable(t)
      elseif options.type_first and previous and not s.func then
        if previous.role == "name" or type_suffix(previous) then
          callable(t)
        else
          local scope, contract
          local qualify = s.rules.callable_scope
          local line = s.lines[t.line]
          if qualify and Languages.accessor(s.language, line, t.col - 1) then
            scope, contract = qualify(line, t.col, s.scope, s.owner)
          end
          if scope then
            callable(t, scope)
            if contract then
              pending.extra = pending.extra or {}
              pending.extra.declaration_scope = contract
            end
          elseif previous.text == ":" and before and before.text == ":" then
            callable(t, owner)
          end
        end
      end
      if not pending then s:reference(t) end
    elseif
      t.role == "name"
      and options.property_methods
      and class
      and not pending
      and (s:peek().text == "=" or options.annotations and s:peek().text == ":")
    then
      local tag = declare(t, "property")
      if options.annotations then annotation(s, tag) end
    elseif options.type_first and t.role == "name" and not pending then
      if s:peek().text == ":" and s:peek(2).text == ":" then
        owner = t.text
      elseif
        class
        and s.rules.property_accessors
        and s:peek().text == "{"
        and s.rules.property_accessors[s:peek(2).text]
      then
        declare(t, "property").typeref = s:type_before(t) or return_type
        return_type = nil
      elseif
        previous
        and (previous.role == "name" or type_suffix(previous) or previous.text == ">")
        and (
          s:peek().text == ";"
          or s:peek().text == "="
          or s:peek().text == "["
        )
      then
        local typeref = s:type_before(t) or return_type
        if typeref then
          local tag = declare(t, class and "field" or "variable")
          if
            not (s.rules.inferred_types and s.rules.inferred_types[typeref])
          then
            tag.typeref = typeref
          end
        end
        return_type = nil
      elseif s:peek().role == "name" or type_suffix(s:peek()) then
        return_type = t.text
      end
    end
    local edge
    if not action then
      before, previous = previous, t
      edge = boundaries
        -- A record alias can start on the next line after its closing brace.
        and (t.text == ";" or t.text == "}" and not (block and block.alias))
        and not s.lines[t.line]:find("%S", t.col + 1)
    elseif
      boundaries
      and action ~= "skip"
      and (not previous or previous.text == "}" or previous.text == ";")
      and not (
        conditionals.continuation
        and s.lines[t.line]:match("(%S)%s*$") == conditionals.continuation
      )
    then
      -- The next declaration may be the only one in this arm.
      edge = true
    end
    if
      edge
      and s.line == t.line
      and not pending
      and not s.scope
      and #s.blocks == 0
    then
      boundaries[#boundaries + 1] = { line = t.line, guards = guards() }
    end
  end
end

return { build = build, extract = extract }
