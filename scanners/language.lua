---Shared lexical builder. Packages specify declaration words and scope
---delimiters independently from the editor's highlighting grammars.

local Construction = require "plugins.slp.analysis.construction"
local braces = require "plugins.slp.scanners.braces"
local records = require "plugins.slp.scanners.records"
local structured = require "plugins.slp.scanners.structured"
local markup = require "plugins.slp.scanners.markup"
local languages = require "plugins.slp.protocol.languages"

local M = {}

---Collect the words in a whitespace-delimited vocabulary.
---@param text string
local function words(text)
  local result = {}
  for word in (text or ""):gmatch("%S+") do
    result[word] = true
  end
  return result
end

---Quote a literal for use in a Lua token pattern.
---@param text string
local function escape(text) return (text:gsub("(%W)", "%%%1")) end

---Append string patterns for the delimiters supported by the package.
---@param spec table
---@param patterns table
local function quotes(spec, patterns)
  for _, pair in ipairs(spec.quotes or {}) do
    local pattern = { escape(pair[1]), escape(pair[2]), pair[3] }
    patterns[#patterns + 1] = { pattern = pattern, type = "literal" }
  end
  return patterns
end

---Build the token patterns and role map for this language.
---@param spec table
local function lexical(spec)
  local p = {}
  ---Append a tokenizer pattern with its assigned lexical role.
  ---@param pattern string|table
  ---@param role string|table
  local function add(pattern, role)
    p[#p + 1] = { pattern = pattern, type = role }
  end
  if spec.block then
    add({ escape(spec.block[1]), escape(spec.block[2]) }, "comment")
  end
  if spec.comment then add(escape(spec.comment) .. ".*", "comment") end
  for _, pair in ipairs(spec.opaque or {}) do
    add({ escape(pair[1]), escape(pair[2]), pair[3] }, "space")
  end
  quotes(spec, p)
  if spec.markup then
    -- Only attribute values are quoted. Apostrophes in element text
    -- must not swallow the closing tag or the following elements.
    add('=%s*()"[^"]*"', { "punct", "literal" })
    add("=%s*()'[^']*'", { "punct", "literal" })
  elseif spec.style ~= "tape" and not spec.prose then
    add({ '"', '"', "\\" }, "literal")
    if spec.single_quotes ~= false and spec.style ~= "lisp" then
      add({ "'", "'", "\\" }, "literal")
    end
    if spec.raw_strings then add({ "\x60", "\x60" }, "literal") end
  end
  if spec.structure and spec.structure.number then
    add(spec.structure.number, "number")
  end
  add(
    spec.identifier
      or spec.style == "lisp" and "[%a_][%w_/%-!?*]*"
      or "[%a_][%w_]*",
    "name"
  )
  add("%s+", "space")
  add("[{}%[%]();,=*:.]", "punct")
  return p
end

---Apply the selected declaration and block policies to the scanner stream.
---@param s slp.scanner
---@param spec table
local function extract(s, spec)
  local funcs = words(spec.functions)
  local types = words(
    spec.types
      or "class struct enum interface object namespace trait protocol module type union record actor extension"
  )
  local vars = words(
    spec.variables or "let var val const static local global def mut final"
  )
  local skip = words(
    "if else for foreach while match switch return catch do try assert sizeof"
  )
  local pending, previous, line, indent, bound, in_import, file_class, file_base
  ---Read the callable's signature and associated scope.
  ---@param token slp.token
  ---@param scope? string
  local function callable(token, scope)
    local method = scope
      or s.owner and s.owner.kind ~= "namespace" and not s.func
    if scope and s.owner and s.owner.kind == "namespace" then
      scope = s.scope .. "." .. scope
    end
    local tag = s:emit(token, method and "method" or "function", scope)
    if scope then tag.scope_kind = "class" end
    if spec.generics then s:skip_group("<", ">") end
    if
      spec.receiver_group
      and s:skip_group(spec.receiver_group[1], spec.receiver_group[2])
    then
      tag.receiver, tag.implicit = spec.receiver_group[3], true
    end
    if not s:signature(tag) and spec.signature_pattern then
      local tail = s.lines[token.line]:sub(
        token.col + #token.text,
        token.col + #token.text + 512
      )
      local parameters = tail:match(spec.signature_pattern)
      tag.signature = "(" .. (parameters or ""):gsub("%s+$", "") .. ")"
    end
    if s:peek().text == "-" and s:peek(2).text == ">" then
      s:take()
      s:take()
    elseif spec.result_marker and s:peek().text == spec.result_marker then
      s:take()
    elseif s:peek().text == ":" then
      s:take()
    elseif not spec.trailing_types then
      return tag
    end
    if s:peek().role == "name" then tag.typeref = s:take().text end
    return tag
  end
  ---Open the declaration's lexical block.
  ---@param tag? slp.tag
  local function open(tag)
    s:open(tag)
    s.blocks[#s.blocks].indent = indent
  end
  ---Check whether this token can introduce a binding.
  ---@param token slp.token
  local function binding_name(token)
    if token.role ~= "name" then return false end
    -- In "static function f()" and "static var count" the second
    -- keyword introduces the declaration. Leave it for the next pass.
    local word = token.word or token.text
    return not (
      (funcs[word] or types[word] or vars[word]) and s:peek(2).role == "name"
    )
  end
  while s:peek() ~= s.eof do
    local t = s:peek()
    local first = line ~= t.line
    if first then
      indent = #s.lines[t.line]:match("^[ \t]*")
      if spec.blocks == "indent" then
        while #s.blocks > 0 and s.blocks[#s.blocks].indent >= indent do
          s:close({ line = t.line, col = 1 })
        end
      end
      line, bound = t.line, nil
    end
    s:take()
    local w = t.word or t.text
    if
      (funcs[w] or vars[w] or types[w])
      and languages.is_sigil(s.language, s:peek().text)
    then
      s:take()
    end
    if types[w] and spec.type_separator then
      local ok = true
      for i = 1, #spec.type_separator do
        if s:peek(i).text ~= spec.type_separator:sub(i, i) then
          ok = false
          break
        end
      end
      if ok then
        for _ = 1, #spec.type_separator do
          s:take()
        end
      end
    end
    local next_token = s:peek()
    local current, declared
    if
      first
      and spec.typed_lines
      and t.role == "name"
      and #s.lines[t.line] < 2048
      and not (types[w] and next_token.role == "name")
    then
      local text = s.lines[t.line]:sub(t.col)
      for _, pattern in ipairs(spec.typed_lines) do
        local typeref, pos, name = text:match(pattern)
        if name then
          local kind = s.owner
              and not s.func
              and s.owner.kind ~= "namespace"
              and "field"
            or "variable"
          local tag =
            s:emit({ text = name, line = t.line, col = t.col + pos - 1 }, kind)
          tag.typeref = typeref
          declared = true
          break
        end
      end
    end
    if declared then
      while s:peek().line == line do
        s:take()
      end
    elseif
      spec.type_block
      and s.owner
      and not s.func
      and spec.type_block(w, s)
    then
      -- Members belong to the enclosing type. Keep its original path
      -- while recording the block's role on each declaration.
      current = { name = s.owner.name, scope = s.owner.scope, kind = "object" }
    elseif
      w == spec.file_class
      and next_token.role == "name"
      and not file_class
    then
      file_class = s:emit(s:take(), "class")
      file_class.inherits = file_base
      open(file_class)
      s.blocks[#s.blocks].indent = -1
    elseif w == spec.file_base and first and indent == 0 then
      file_base = s:qualified()
      if file_class then file_class.inherits = file_base end
    elseif w == spec.package_keyword and not s.func then
      pending = s:namespace(t)
    elseif
      spec.import_group
      and w == spec.import_group
      and next_token.text == "("
    then
      in_import = true
    elseif in_import and w == ")" then
      in_import = nil
    elseif in_import and t.role == "literal" then
      s:import(t.line, t.text:sub(2, -2), t.text:match('([%w_]+)["\x60]$'))
    elseif spec.blocks == "braces" and w == "{" then
      open(pending)
      pending = nil
    elseif
      spec.blocks == "braces" and w == "}"
      or spec.blocks == "end" and w == "end"
    then
      s:close(t)
      if spec.end_labels and next_token.line == line then
        while s:peek().line == line do
          s:take()
        end
      end
      pending = nil
    elseif w == ";" then
      pending = nil
    elseif s:instance_field(t) then
      pending = nil
    elseif spec.impl and w == spec.impl and next_token.role == "name" then
      local owner = s:take()
      if s:peek().text == "for" and s:peek(2).role == "name" then
        s:take()
        owner = s:take()
      end
      pending = { name = owner.text, kind = "class" }
    elseif
      funcs[w] and (next_token.role == "name" or next_token.text == "(")
    then
      local scope, receiver
      if spec.receiver_list and next_token.text == "(" then
        s:take()
        for _ = 1, 16 do
          local part = s:take()
          if part == s.eof or part.text == ")" then break end
          if part.role == "name" then
            receiver, scope = scope, part.text
          end
        end
      end
      if s:peek().role == "name" then
        local name = s:take()
        if s:peek().text == "." and s:peek(2).role == "name" then
          s:take()
          scope, name = name.text, s:take()
          if spec.type_receiver == scope and s.owner then scope = s.scope end
        end
        current = callable(name, scope)
        if receiver then
          current.receiver, current.implicit = receiver, true
        end
      end
    elseif types[w] and next_token.role == "name" then
      local name = s:take()
      local kind = w
      if w == "type" and types[s:peek().text] then kind = s:take().text end
      current = s:emit(name, kind)
      if spec.generics then s:skip_group("<", ">") end
      if
        spec.constructor_params
        and Construction.is_type(spec.construction, current)
      then
        s:signature(current)
      end
      local base = s:peek()
      local delimiter = base.word or base.text
      if spec.bases and spec.bases[delimiter] then
        s:take()
        s:bases(current, delimiter)
      end
    elseif vars[w] and binding_name(next_token) then
      local name = s:take()
      local field = s.owner and not s.func and s.owner.kind ~= "namespace"
      local tag = s:emit(
        name,
        field and "field" or w == "const" and "constant" or "variable"
      )
      if
        spec.type_bindings
        and s:peek().text == "="
        and spec.type_bindings[s:peek(2).text]
      then
        s:take()
        tag.kind = s:take().text
        current = tag
      elseif s:peek().text == ":" and s:peek(2).role == "name" then
        tag.typeref = s:peek(2).text
      elseif spec.trailing_types and s:peek().role == "name" then
        tag.typeref = s:peek().text
      end
    elseif t.role == "name" and not skip[w] then
      local op, rhs = next_token.text, s:peek(2)
      if
        (
          op == ":" and (rhs.text == "=" or rhs.text == ":")
          or op == "<" and rhs.text == "-"
        )
        -- A separator can be a binding in a different grammar. Do not
        -- create a local that shadows the receiver at the completion site.
        and languages.accessor(s.language, op .. rhs.text) ~= 0
      then
        op, rhs = "=", s:peek(3)
      end
      if op == "=" and spec.type_bindings and spec.type_bindings[rhs.text] then
        repeat
          s:take()
        until s:peek() == rhs
        current = s:emit(t, s:take().text)
      elseif
        spec.arrow_binding
        and (op == ":" or op == "=")
        and rhs.text == "("
      then
        s:take()
        current = callable(t)
        if spec.arrow_receiver then
          local receiver = spec.arrow_receiver(s, current)
          if receiver then
            current.receiver, current.implicit = receiver, true
          end
        end
      elseif op == "=" and spec.binding and rhs.text == spec.binding then
        repeat
          s:take()
        until s:peek() == rhs
        s:take()
        current = callable(t)
      elseif op == "(" then
        local class = s.owner and not s.func and previous
        if
          class and Construction.declaration(spec.construction, s.owner, t)
        then
          current = callable(t)
          current.kind = "constructor"
        elseif
          (
            spec.method_line
            and class
            and s.lines[t.line]:find(spec.method_line)
          )
          or first
            and (spec.function_line and s.lines[t.line]:find(spec.function_line) or class and (previous.text == "{" or previous.text == "}"))
        then
          current = callable(t)
        else
          s:reference(t)
        end
      elseif
        (first or spec.inline_assignments)
        and op == "="
        and rhs.text ~= "="
      then
        s:emit(t, "variable").write = true
      elseif
        s.owner
        and s.owner.kind ~= "namespace"
        and not s.func
        and (op == ":" or spec.trailing_types)
      then
        local type_token = op == ":" and rhs or next_token
        if
          type_token.role == "name"
          and type_token.line == line
          and not bound
        then
          s:emit(t, "field").typeref = type_token.text
          bound = true
        end
      end
    end
    if w == "," or w == ";" then bound = nil end
    if current then
      if spec.blocks == "braces" then
        pending = current
      elseif spec.blocks and s:peek().text ~= spec.expression_body then
        open(current)
      end
    end
    previous = t
  end
  while #s.blocks > 0 do
    s:close({ line = #s.lines, col = #s.lines[#s.lines] + 1 })
  end
end

---Build the complete rules table for a package using a shared scanner family.
---@param spec table
function M.build(spec)
  local rules
  if spec.style == "typed" then
    local extra = {}
    for _, pattern in ipairs(spec.extra_patterns or {}) do
      extra[#extra + 1] = pattern
    end
    rules = braces.build(spec.name, quotes(spec, extra), {
      type = spec.types or "class struct enum interface namespace union record",
      modifier = "public protected private",
      control = spec.control
        or "return if else do switch while for sizeof case new throw catch",
    })
    rules.declaration_heads = spec.declaration_heads
    rules.type_first = true
    ---Scan type-first declarations and their managed scopes.
    ---@param s slp.scanner
    function rules.extract(s)
      braces.extract(s, { type_first = true, managed = true })
    end
  else
    rules =
      { name = spec.name .. " symbols", patterns = lexical(spec), symbols = {} }
    if spec.style == "code" then
      ---Apply the package's code declaration patterns.
      ---@param s slp.scanner
      function rules.extract(s) extract(s, spec) end
    elseif spec.structure then
      ---Track container depth and nested keys.
      ---@param s slp.scanner
      function rules.extract(s) structured.extract(s, spec.structure) end
    else
      if spec.markup then
        rules.markup = spec.markup
        ---Match elements against their closing tags.
        ---@param s slp.scanner
        function rules.extract(s) markup.extract(s, spec.markup) end
        rules.value_contexts = {
          {
            scope = "<([%w_%-]+)%s+([^<>]*)$",
            pattern = "([%w_:%-]+)%s*=%s*[\"']?[%w_%-]*$",
            lower = true,
            quoted = true,
          },
        }
      else
        ---Collect line-oriented declarations with their section levels.
        ---@param s slp.scanner
        function rules.extract(s) records.extract(s, spec) end
      end
    end
  end
  for _, field in ipairs {
    "revision",
    "embeddings",
    "exports",
    "inheritance",
    "factories",
    "returns",
    "contexts",
    "file_paths",
    "word_range",
    "commands",
    "loops",
    "construction",
    "constructor_params",
    "header_extensions",
    "import_search",
    "source_extensions",
    "source_local_modifiers",
    "grouped_declarator",
    "signature_key",
    "callable_scope",
    "compatible",
    "type_alias",
    "forward_types",
    "type_suffixes",
    "type_modifier",
    "comment_types",
    "doc_comments",
    "parameter_labels",
    "property_accessors",
    "inferred_types",
    "auto_keywords",
    "conditionals",
    "reference_roles",
    "reference_imports",
    "enum_kind",
    "enum_modifiers",
    "interpolation",
    "string_context",
    "accessors",
    "display",
    "module_namespace",
    "namespace_completion",
    "allow_bare",
    "import_context",
    "code_fence",
    "receiver_kind",
    "receiver_kinds",
    "receiver_identifier",
    "receiver_union",
    "callable_bindings",
    "callable_members",
    "argument_type",
    "sigil_bindings",
    "sigil_variables",
    "receiver_expression",
    "qualify",
    "attached_namespace",
    "import_context",
    "static_modifiers",
    "static_scopes",
    "is_static",
    "library_static",
    "interface",
    "value_context",
    "value_signature",
  } do
    rules[field] = spec[field]
  end
  -- Non-brace scanners can reuse a preprocessor without interpreting
  -- branch expressions as calls or changing their own block rules.
  if spec.conditionals and spec.style ~= "typed" then
    rules.conditionals = {}
    for name, action in pairs(spec.conditionals) do
      if action == "open" or action == "branch" or action == "close" then
        action = "skip"
      end
      rules.conditionals[name] = action
    end
  end
  rules.receivers, rules.constructors = spec.receivers, spec.constructors
  rules.branches = spec.branches
  rules.dynamic_returns = spec.dynamic_returns
  rules.receiver_parameters, rules.instance_fields =
    spec.receiver_parameters, spec.instance_fields
  rules.directory_modules = spec.directory_modules
  rules.literals = spec.literals
  rules.bases = spec.bases
  rules.base_arguments = spec.base_arguments
    or (spec.style == "code" and { "(", ")" })
  rules.fold, rules.generics = spec.fold, spec.generics
  rules.member_keywords, rules.qualified_keywords =
    spec.member_keywords, spec.qualified_keywords
  rules.declaration = spec.declaration
  rules.keyword_separator = spec.keyword_separator
  rules.keyword_suffix, rules.keyword_name =
    spec.keyword_suffix, spec.keyword_name
  rules.value_contexts = spec.value_contexts
    or spec.value_pattern and { { pattern = spec.value_pattern } }
    or rules.value_contexts
  rules.package_keyword = spec.package_keyword
  rules.imports = spec.imports
  return rules
end

return M
