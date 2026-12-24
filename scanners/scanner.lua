---Private syntax tables are passed straight to the native tokenizer.
---Never register them with core.syntax or mutate the document highlighter.

local tokenizer = require "tokenizer"
local utf8 = require "utf8extra"
local languages = require "plugins.slp.protocol.languages"
local Commands = require "plugins.slp.completion.commands"
local Construction = require "plugins.slp.analysis.construction"
local Semantics = require "plugins.slp.analysis.semantics"
local Locals = require "plugins.slp.analysis.locals"
local Imports = require "plugins.slp.analysis.imports"
local Loops = require "plugins.slp.scanners.loops"
local Documentation = require "plugins.slp.protocol.documentation"

---A source token carries one-based line and byte coordinates. The end
---sentinel has only a role and empty text.
---@class slp.token
---@field arms? table Conditional branch boundaries, when collected by the lexer
---@field loop_locals? table
---@field declared? boolean
---@field text string
---@field role string
---@field line? integer
---@field col? integer
---@field word? string Normalized spelling for case-insensitive grammars

---@class slp.scanner
---@field language string
---@field lines string[] Original source for the current pass
---@field rules table
---@field tags slp.tag[] Declarations in source order
---@field locals slp.tag[] Lexical declarations for the live document
---@field references slp.tag[]
---@field imports table[]
---@field comments table
---@field blocks table[] Open lexical scopes
---@field branch? table
---@field params table
---@field param_docs table
---@field queue slp.token[] Buffered lookahead
---@field next_token function
---@field eof slp.token Shared sentinel used for lookahead beyond the input
---@field checkpoint? function
---@field boundaries? table
---@field range? table
---@field skipped table
---@field file_role? string
---@field interface? boolean
---@field owner? slp.tag
---@field scope? string
---@field line? integer
---@field func? boolean
---@field callable? table
---@field loop_body? slp.token
---@field done? boolean
---@field file_namespace? slp.tag
---@field export_scope? string
---@field default_name? string
---@field ["public"]? table
local Scanner = {}
Scanner.__index = Scanner
local M = { cache_limit = 16384 }

-- Folded rules classify identifiers in stream(). The native symbol table
-- would also reclassify captures such as the name in a sigiled variable.
local folded = setmetatable({}, { __mode = "k" })

---A directive is recognized only at a leading punctuation token, never
---inside a continued string or block comment.
---@param syntax table
---@param text string
---@param tokens string[]
local function skip_directive(syntax, text, tokens)
  local rules = syntax.conditionals
  if not rules then return end
  local first = 1
  while tokens[first] == "space" do
    first = first + 2
  end
  if tokens[first] ~= "punct" and tokens[first] ~= "normal" then return end
  local marker, name = text:match("^%s*(%S)%s*([%w_]+)")
  if not marker or marker ~= rules.marker and marker ~= rules.alternate then
    return
  end
  if syntax.fold then name = name:lower() end
  return rules[name] == "skip"
end

---Check whether a preprocessor directive continues on the next physical line.
---@param syntax table
---@param text string
local function continued_directive(syntax, text)
  local marker = syntax.conditionals.continuation
  return marker and text:match("(%S)%s*$") == marker
end

---Tokenize one line while carrying lexical state and honoring cancellation.
---@param syntax table
---@param text string
---@param state? string
---@param first? boolean
---@param checkpoint? function
local function tokenize(syntax, text, state, first, checkpoint)
  local rules = syntax
  if syntax.fold and next(syntax.symbols) then
    if not folded[syntax] then
      folded[syntax] = {
        name = syntax.name,
        patterns = syntax.patterns,
        symbols = {},
      }
    end
    syntax = folded[syntax]
  end
  local tokens, next_state, resume
  repeat
    tokens, next_state, resume = tokenizer.tokenize(
      syntax,
      text,
      state,
      resume or (first and { first_line = true } or nil)
    )
    if resume and checkpoint then checkpoint() end
  until not resume
  if skip_directive(rules, text, tokens) then
    tokens.directive = true
    -- A quote in a diagnostic or region title ends with the directive.
    -- Preserve the lexer state for a quoted message split across lines.
    if
      tokens[#tokens - 1] == "literal" and not continued_directive(rules, text)
    then
      next_state = state
    end
  end
  return tokens, next_state
end

local identifier_roles = { name = true, variable = true }

---Check whether a token role and spelling can represent a name in these rules.
---@param rules table
---@param role string
---@param text string
local function identifier(rules, role, text)
  if not (rules.reference_roles or identifier_roles)[role] then return end
  if rules.fold and rules.symbols[text:lower()] then return end
  return #text <= 512 and not text:find("%s")
end

---The tokenizer may join adjacent punctuation and fold leading whitespace
---into the following token. Keep exact byte columns for editor selections.
---@param syntax table
---@param lines string[]
---@param cache? table
---@param comments table
---@param occurrences? table
---@param commands? table
---@param skipped? table
---@param range? table
local function stream(
  syntax,
  lines,
  cache,
  comments,
  occurrences,
  commands,
  skipped,
  range
)
  ---Yield at a tokenization boundary when the caller requests it.
  local function checkpoint() coroutine.yield(false) end
  local state, continued = range and range.incoming
  -- Use the tokenizer's neutral state for the first cached row too. When
  -- lines are inserted above it, nil and the encoded state compare unequal.
  if cache and not range then
    local _, initial = tokenize(syntax, "")
    state = initial
  end
  -- For very large documents retain lexer states for caret queries, but
  -- don't pin every token of every language projection in the editor.
  -- Consecutive lines usually share the same incoming state.
  local compact = cache and #lines > M.cache_limit
  local restart
  for n = range and range.first or 1, range and range.last or #lines do
    local text = lines[n]
    local slot = range and n - range.first + 1 or n
    local row = cache and cache[slot]
    local tokens
    if row and row.text == text and row.incoming == state then
      tokens, state = row.tokens, row.outgoing
    else
      local incoming = state
      tokens, state = tokenize(syntax, text, state, n == 1, checkpoint)
      if compact then
        if not restart or restart.incoming ~= incoming then
          restart = { incoming = incoming }
        end
        cache[slot] = restart
      elseif cache then
        cache[slot] = {
          text = text,
          incoming = incoming,
          tokens = tokens,
          outgoing = state,
        }
      end
    end
    -- Keep identifiers for reference search (for example, an undefined
    -- macro), but hide the directive even from parameter lookahead.
    local skip = tokens.directive or continued
    if skip then
      if skipped then skipped[n] = true end
      continued = continued_directive(syntax, text)
    end
    local col, first, limit = 1, nil, nil
    for i = 1, #tokens, 2 do
      local role, raw = tokens[i], tokens[i + 1]
      if commands and raw:find("%S") then
        first = first or role
        if role == "comment" and not limit then limit = col - 1 end
      end
      if
        (role == "comment" or role == "annotation")
        and not text:sub(1, col - 1):find("%S")
      then
        Documentation.record(comments, n, raw)
      end
      if role == "punct" or role == "normal" then
        if not skip then
          for offset, word in raw:gmatch("()(%S)") do
            coroutine.yield({
              role = "punct",
              text = word,
              line = n,
              col = col + offset - 1,
            })
          end
        end
      elseif role ~= "comment" and role ~= "space" then
        local offset = raw:find("%S")
        if offset then
          local token = {
            role = role,
            text = raw:sub(offset),
            line = n,
            col = col + offset - 1,
          }
          -- The native symbol table matches exact spellings. Fold only
          -- identifier tokens, keeping their source text for declarations.
          if syntax.fold and role == "name" then
            token.word = token.text:lower()
            token.role = syntax.symbols[token.word] or role
          end
          if occurrences and identifier(syntax, token.role, token.text) then
            local positions = occurrences[token.text]
            if not positions then
              positions = {}
              occurrences[token.text] = positions
            end
            positions[#positions + 1] = n .. ":" .. token.col
          end
          if not skip then coroutine.yield(token) end
        end
      end
      col = col + #raw
    end
    if commands and first and first ~= "literal" and first ~= "comment" then
      Commands.observe(
        syntax.commands,
        limit and text:sub(1, limit) or text,
        n,
        commands
      )
    end
    if n % 64 == 0 then checkpoint() end
  end
  if range then
    range.outgoing = state
  elseif cache then
    for i = #cache, #lines + 1, -1 do
      cache[i] = nil
    end
  end
end

---Inspect a token at the requested lookahead without consuming it.
---@param n? integer One-based lookahead distance, default 1
---@return table token The shared end token past the final input token
function Scanner:peek(n)
  n = n or 1
  while #self.queue < n and not self.done do
    local token = self.next_token()
    if token == nil then
      self.done = true
      break
    end
    if token then
      self.queue[#self.queue + 1] = token
    elseif self.checkpoint and self.checkpoint() == false then
      error("cancelled", 0)
    end
  end
  return self.queue[n] or self.eof
end

---Consume the next token and update the scanner's lexical and scope state.
---@return table token
function Scanner:take()
  local token = self:peek()
  if token == self.eof then return token end
  table.remove(self.queue, 1)
  local rules = self.rules
  local word = token.word or token.text
  if rules.loops then
    self.loop_body = token.loop_locals and token
    local block = self.blocks[#self.blocks]
    if token.loop_open then
      self:open()
    elseif token.loop_kind then
      local tag = self:emit(token, token.loop_kind)
      if token.loop_kind == "variable" then tag.write = true end
    elseif block and block.loop_end == word and token.role ~= "literal" then
      self:close(token)
    elseif
      (token.role == "name" or token.role == "control") and rules.loops[word]
    then
      Loops.prepare(self, token, rules.loops[word])
    end
  end
  if
    rules.returns
    and word == rules.returns.keyword
    and token.role ~= "literal"
  then
    Semantics.returned(self, rules.returns, token)
  end
  if
    rules.exports
    and #self.blocks == 0
    and token.role ~= "literal"
    and (token.line ~= self.line or token.text == rules.exports.returned)
  then
    Semantics.exports(self, rules.exports, token)
  end
  if token.line ~= self.line then
    self.line = token.line
    if rules.branches then Locals.track_branch(self, token) end
    local text = self.lines[token.line]
    local imports = self.rules.imports
    local parser = imports and (imports[word] or imports[token.role])
    if token.role ~= "literal" and #text < 2048 and parser then
      if parser == true then parser = Imports.parse end
      parser(
        text,
        function(spec, alias, name, default, forward)
          self:import(token.line, spec, alias, name, default, forward)
        end
      )
    end
    if self.rules.declaration and #text < 2048 then
      self.rules.declaration(self, token, text)
    end
  end
  return token
end

---Record an import with its optional local alias, original name and forwarding
---policy.
---@param line integer
---@param spec string
---@param alias? string
---@param name? string
---@param default? boolean
---@param forward? boolean
function Scanner:import(line, spec, alias, name, default, forward)
  if not spec or spec == "" then return end
  local ref = {
    line = line,
    spec = spec,
    alias = alias,
    name = name,
    default = default,
    forward = forward,
  }
  self.imports[#self.imports + 1] = ref
  local block = self.blocks[#self.blocks]
  if block then block.locals[#block.locals + 1] = ref end
end

---Record the source position, enclosing scope and use of a referenced token.
---@param token slp.token
---@param kind? string
---@param roles? string
function Scanner:reference(token, kind, roles)
  local left =
    self.lines[token.line]:sub(math.max(1, token.col - 160), token.col - 1)
  local stop = languages.accessor(self.language, left)
  self.references[#self.references + 1] = {
    name = token.text,
    kind = kind or "call",
    roles = roles or "call",
    receiver = stop and left:sub(1, stop):match("([%w_]+)%s*$"),
    scope = self.scope,
    line = token.line,
    col = token.col,
  }
end

---Keep a bounded, single-line spelling of an initializer when the call
---spans lines. Look ahead without consuming tokens needed by the grammar.
---The native lexer already separates literals and drops comments.
---@param s slp.scanner
---@param line integer
---@param start integer
---@param rhs string
local function call_initializer(s, line, start, rhs)
  local first = rhs:find("(", 1, true)
  if
    not first
    or rhs:match("^%b()%s*;?%s*$", first)
    or not rhs:sub(1, first - 1):match("[%w_\128-\255]%s*$")
  then
    return
  end
  local open = start + first - 1
  local pieces, length, depth, last, started = {}, 0, 0
  for i = 1, 256 do
    local t = s:peek(i)
    if t == s.eof or t.line > line + 64 then return end
    if not started and (t.line > line or t.col > open) then return end
    if t.line > line or t.line == line and t.col >= start then
      if
        not last and t.col ~= start
        or depth == 0 and last and t.line ~= last.line
      then
        return
      end
      if last and (t.line ~= last.line or t.col > last.col + #last.text) then
        pieces[#pieces + 1] = " "
        length = length + 1
      end
      length = length + #t.text
      if length > 1536 then return end
      pieces[#pieces + 1] = t.text
      last = t
      if t.role ~= "literal" and t.text == "(" then
        started = true
        depth = depth + 1
      elseif t.role ~= "literal" and t.text == ")" then
        depth = depth - 1
        if depth == 0 then
          local next_token = s:peek(i + 1)
          if next_token.line ~= t.line or next_token.text == ";" then
            return table.concat(pieces)
          end
          if
            not languages.accessor_at(
              s.language,
              s.lines[t.line],
              next_token.col
            )
          then
            return
          end
        end
      elseif depth == 0 and (t.text == ";" or t.text == "=") then
        return
      end
    end
  end
end

---Create a symbol from an identifier and attach its declaration context.
---@param token table Token carrying the declaration's spelling and coordinates
---@param kind string
---@param scope? string
---@param doc_line? integer
---@return slp.tag
function Scanner:emit(token, kind, scope, doc_line)
  local owner = self.owner
  local tag = {
    name = token.text,
    line = token.line,
    col = token.col,
    kind = kind,
    scope = scope or self.scope,
    scope_kind = scope and "module" or (owner and owner.kind),
  }
  if kind == "variable" then tag.branch = self.branch end
  local line = self.lines[token.line]
  if #line < 1024 and kind ~= "parameter" then
    local declaration = line
    if tag.scope and self.rules.static_modifiers then
      -- Keep the modifiers of this declarator, even for compact classes
      -- and declarations split just after a modifier.
      local prefix = line:sub(1, token.col - 1)
      local start = prefix:match("^.*[;{}]()")
      if start then
        declaration = line:sub(start)
      else
        local previous = self.lines[token.line - 1]
        if previous and #previous < 256 and previous:match("^%s*[%w_%s]+$") then
          for word in previous:gmatch("[%w_]+") do
            if
              self.rules.static_modifiers[self.rules.fold and word:lower() or word]
            then
              declaration = previous:gsub("%s+$", "")
                .. " "
                .. line:gsub("^%s+", "")
              break
            end
          end
        end
      end
    end
    tag.declaration = declaration:match("^%s*(.-)%s*$")
  end
  if token.role == "loop_target" then
    -- The separator can resemble assignment even when the expression
    -- on the right describes the collection rather than the element.
    tag.typeref = token.loop_type
  elseif
    kind == "variable"
    or kind == "local"
    or kind == "constant"
    or kind == "property"
    or kind == "field"
    or kind == "class" and self.rules.inheritance
  then
    local tail =
      line:sub(token.col + #token.text, token.col + #token.text + 512)
    local offset, rhs = tail:match("^%s*:?=%s*()(.*)")
    if rhs then
      local start = token.col + #token.text + offset - 1
      local call = call_initializer(self, token.line, start, rhs)
      if call then
        rhs = call
        if start < 512 then
          tag.declaration = line:sub(1, start - 1):gsub("^%s+", "") .. call
        end
      end
      if not self.func and not tag.scope then
        tag.inherits = Semantics.capture(self.rules.inheritance, rhs)
        if tag.inherits then
          kind, tag.kind = "class", "class"
        end
      end
      if kind ~= "class" then
        local value, import = Semantics.expression(self.rules, rhs)
        tag.typeref = value
        if import then self:import(token.line, value, token.text) end
      end
    end
    if not tag.typeref then
      tag.alias = tail:match("^%s*:?=%s*%$?([%a_][%w_]*)%s*;?%s*$")
    end
  end
  Documentation.attach(
    tag,
    self.comments,
    self.param_docs,
    doc_line,
    self.rules.doc_comments
  )
  local private = kind == "local"
    or kind == "parameter"
    or (
      self.func
      and (kind == "variable" or kind == "constant" or kind == "function")
    )
  if private then
    local block = self.blocks[#self.blocks]
    self.locals[#self.locals + 1] = tag
    if block then block.locals[#block.locals + 1] = tag end
  else
    self.tags[#self.tags + 1] = tag
  end
  return tag
end

---Enter a named or anonymous scope and remember the current owner.
---@param tag? slp.tag
---@param anonymous_function? boolean
function Scanner:open(tag, anonymous_function)
  self.blocks[#self.blocks + 1] = {
    scope = self.scope,
    owner = self.owner,
    func = self.func,
    callable = self.callable,
    tag = tag,
    locals = {},
  }
  if anonymous_function then
    self.func, self.callable = true, nil
  end
  if self.loop_body then
    local body = self.loop_body
    for _, binding in ipairs(body.loop_locals) do
      local item = self:emit(binding, "local")
      item.body_line, item.body_col = body.line, body.col
    end
    self.loop_body = nil
  end
  if tag then
    self.owner = tag
    self.scope = tag.scope and tag.scope .. "." .. tag.name or tag.name
    if
      tag.signature
      and not (
        self.rules.constructor_params
        and Construction.is_type(self.rules.construction, tag)
      )
    then
      self.func, self.callable = true, self.blocks[#self.blocks]
    end
    for i, param in ipairs(self.params[tag] or {}) do
      if
        i == 1
        and tag.scope
        and self.rules.receiver_parameters
        and self.rules.receiver_parameters[param.text]
      then
        param.typeref = param.typeref or tag.scope
        if tag.parameters then tag.parameters[i].typeref = param.typeref end
        tag.receiver = param.text
      end
      local item = self:emit(param, "parameter")
      item.typeref, item.documentation = param.typeref, param.documentation
    end
  end
end

---Lexical closures can capture an outer receiver. A new local or parameter
---of the same name shadows it, even in an anonymous function.
---@param name string
function Scanner:instance_scope(name)
  for i = #self.blocks, 1, -1 do
    local block = self.blocks[i]
    for j = #block.locals, 1, -1 do
      local item = block.locals[j]
      if item.name == name and item.kind then
        if
          item.kind == "parameter"
          and block.tag
          and block.tag.receiver == name
        then
          return block.tag.scope
        end
        return
      end
    end
    if
      block.tag
      and block.tag.scope
      and block.tag.signature
      and (
        block.tag.receiver == name
        or self.rules.receivers and self.rules.receivers[name] == "owner"
      )
    then
      return block.tag.scope
    end
  end
end

---Record a field assigned through an instance receiver.
---@param token slp.token
function Scanner:instance_field(token)
  local field_op = self.rules.instance_fields
  if
    not field_op
    or not self.func
    or not (
      self.rules.receivers and self.rules.receivers[token.text]
      or self.rules.receiver_parameters
        and self.rules.receiver_parameters[token.text]
    )
  then
    return
  end
  for i = 1, #field_op do
    if self:peek(i).text ~= field_op:sub(i, i) then return end
  end
  local n = #field_op + 1
  if
    self:peek(n).role ~= "name"
    or self:peek(n + 1).text ~= "="
    or self:peek(n + 2).text == "="
  then
    return
  end
  local scope = self:instance_scope(token.text)
  if not scope then return end
  for _ = 1, #field_op do
    self:take()
  end
  local tag = self:emit(self:take(), "field", scope)
  tag.scope_kind = "class"
  return true
end

---Close the current block and finalize the affected symbol ranges.
---@param token slp.token
function Scanner:close(token)
  local block = table.remove(self.blocks)
  if not block then return end
  if block.tag then
    block.tag.last, block.tag.stop = token.line, token.col
    if block.result and not block.tag.typeref then
      block.tag.typeref = block.result
    end
  end
  self.callable = block.callable
  for _, tag in ipairs(block.locals) do
    tag.last, tag.stop = token.line, token.col
  end
  self.scope, self.owner, self.func = block.scope, block.owner, block.func
end

---Match a tokenized path separator with the same operators as the popup.
function Scanner:separator()
  local match
  for _, op in
    ipairs(languages.settings(self.language).namespace_operators or {})
  do
    local ok = true
    for i = 1, #op do
      if self:peek(i).text ~= op:sub(i, i) then
        ok = false
        break
      end
    end
    if ok and (not match or #match < #op) then match = op end
  end
  if match then
    for _ = 1, #match do
      self:take()
    end
  end
  return match
end

---Contextual keywords may be legal as members or namespace segments.
---@param allow_keywords? boolean
function Scanner:is_name(allow_keywords)
  local t = self:peek()
  return t.role == "name"
    or allow_keywords and self.rules.symbols[t.word or t.text] ~= nil
end

---Read a qualified identifier and preserve its source position.
function Scanner:qualified()
  local parts, absolute = {}, self:separator()
  local separator = "."
  while self:is_name(self.rules.qualified_keywords) do
    parts[#parts + 1] = self:take().text
    local op = self:separator()
    if not op then break end
    if self.rules.qualify then separator = op end
  end
  if #parts > 0 then
    return (absolute or "") .. table.concat(parts, separator)
  end
end

---Look ahead before consuming, so an incomplete generic argument list
---cannot eat the following declaration while the user is typing.
---@param first string
---@param last string
function Scanner:skip_group(first, last)
  if self:peek().text ~= first then return end
  local depth = 0
  for i = 1, 128 do
    local token = self:peek(i)
    if token == self.eof or token.text == ";" then return end
    if token.text == first then depth = depth + 1 end
    if token.text == last then depth = depth - 1 end
    if depth == 0 then
      for _ = 1, i do
        self:take()
      end
      return true
    end
  end
end

---A delimiter may introduce an open list (extends, colon) or a
---delimited one (parenthesized bases). Do not consume a named argument.
---@param tag slp.tag
---@param delimiter string
function Scanner:bases(tag, delimiter)
  local closing = self.rules.bases[delimiter]
  local bases = { tag.inherits }
  repeat
    while self:peek().role == "modifier" do
      self:take()
    end
    if self:peek(2).text == "=" then break end
    local name = self:qualified()
    if not name then break end
    bases[#bases + 1] = name
    if self.rules.generics then self:skip_group("<", ">") end
    if self.rules.base_arguments then
      self:skip_group(
        self.rules.base_arguments[1],
        self.rules.base_arguments[2]
      )
    end
    local next_token = self:peek()
    if
      next_token.text ~= ","
      and not self.rules.bases[next_token.word or next_token.text]
    then
      break
    end
    self:take()
  until false
  if self:peek().text == closing then self:take() end
  if #bases > 0 then tag.inherits = table.concat(bases, ",") end
end

---Emit one navigable declaration per segment, but open a single lexical
---block. A file-scoped namespace ends at the next declaration or EOF.
---@param keyword slp.token
function Scanner:namespace(keyword)
  if self.rules.attached_namespace then
    local after = self.lines[keyword.line]:sub(keyword.col + #keyword.text)
    if
      after:match("^%S") and languages.accessor_at(self.language, after, 1)
    then
      return
    end
  end
  if self.file_namespace and self.owner == self.file_namespace then
    self:close(keyword)
    self.file_namespace = nil
  end
  local scope, tag = self.scope
  while self:is_name(self.rules.qualified_keywords) do
    tag = self:emit(self:take(), "namespace", scope)
    if scope then tag.scope_kind = "namespace" end
    if not self:separator() then break end
    tag.segment = true
    scope = scope and scope .. "." .. tag.name or tag.name
  end
  if self:peek().text == "{" then return tag end
  if tag then
    self:open(tag)
    self.file_namespace = tag
  end
end

---Recover a type written before a declaration name.
---@param token slp.token
function Scanner:type_before(token)
  local left =
    self.lines[token.line]:sub(math.max(1, token.col - 256), token.col - 1)
  if self.rules.type_suffixes then
    local last = left:find("%s*$") - 1
    while last > 0 and self.rules.type_suffixes[left:sub(last, last)] do
      last = last - 1
    end
    left = left:sub(1, last)
  end
  return left:match("([%w_:\\.]+%b<>)%s*[%*&$%s]*$")
    or left:match("([%w_:\\.]+)%s*[%*&$%s]*$")
end

---Autocomplete shows the source declaration, while signature help uses a
---compact parameter list. Keep the prefix from emit (including modifiers)
---and the relative indentation of the following lines.
---@param lines string[]
---@param tag slp.tag
---@param close slp.token
---@param skipped table
local function extend_declaration(lines, tag, close, skipped)
  if
    not tag.declaration
    or tag.line == close.line
    or close.line - tag.line > 16
  then
    return
  end
  local indent = lines[tag.line]:match("^[ \t]*")
  local parts, size = { tag.declaration }, #tag.declaration
  for n = tag.line + 1, close.line do
    local text = lines[n]
    if n == close.line then
      -- Keep a trailing return annotation, stopping before an inline body
      -- or a second declaration on the same line.
      local stop = text:find("[{;]", close.col + 1)
      if stop then
        text = text:sub(1, text:sub(stop, stop) == ";" and stop or stop - 1)
      end
    end
    size = size + #text
    if size > 2048 then return end
    if text:sub(1, #indent) == indent then text = text:sub(#indent + 1) end
    if not skipped[n] then parts[#parts + 1] = text:gsub("%s+$", "") end
  end
  tag.declaration = table.concat(parts, "\n")
end

---Read a balanced parameter list. Ignore quoted delimiters and stop before
---consuming the next declaration if input is incomplete.
---@param tag slp.tag
function Scanner:signature(tag)
  if self:peek().text ~= "(" then return end
  local start = self:take()
  local depth, params = 1, {}
  local first, last, var, default
  ---Finish the pending signature using the current delimiter positions.
  local function finish()
    local name = var or first
    if self.rules.type_first then
      name = var or last
      if name and first then
        name.typeref = self:type_before(name) or (var and last or first).text
      end
    elseif name and last then
      name.typeref = last.text
    end
    if name then params[#params + 1] = name end
    first, last, var, default = nil, nil, nil, nil
  end
  for _ = 1, 256 do
    local token = self:peek()
    if token == self.eof or token.line > start.line + 16 then return end
    if token.text == ";" and depth == 1 then return end
    self:take()
    if
      token.text == "("
      or token.text == "["
      or token.text == "{"
      or self.rules.generics and token.text == "<" and not default
    then
      depth = depth + 1
    end
    if depth == 1 then
      if token.text == "," or token.text == ")" then
        finish()
      elseif token.text == "=" then
        default = true
      elseif
        self.rules.parameter_labels
        and token.text == ":"
        and last
        and not default
      then
        first, last = last, nil
      elseif not default and token.role == "variable" then
        var = token
      elseif not default and token.role == "name" then
        if first then
          last = token
        else
          first = token
        end
      end
    end
    if
      token.text == ")"
      or token.text == "]"
      or token.text == "}"
      or self.rules.generics
        and token.text == ">"
        and not default
        and depth > 1
    then
      depth = depth - 1
    end
    if depth == 0 then
      self.params[tag] = params
      local parts = {}
      for n = start.line, token.line do
        local text = self.skipped[n] and "" or self.lines[n]
        parts[#parts + 1] = text:sub(
          n == start.line and start.col or 1,
          n == token.line and token.col or -1
        )
      end
      tag.signature =
        utf8.clean(table.concat(parts):gsub("%s+", " "):sub(1, 512))
      extend_declaration(self.lines, tag, token, self.skipped)
      if #params > 0 then
        tag.parameters = {}
        for i, param in ipairs(params) do
          local doc = self.param_docs[tag] and self.param_docs[tag][param.text]
          if doc then
            param.typeref = param.typeref or doc.typeref
            param.documentation = doc.documentation ~= "" and doc.documentation
              or nil
          end
          tag.parameters[i] = {
            name = param.text,
            typeref = param.typeref,
            documentation = param.documentation,
          }
        end
      end
      return true
    end
  end
end

---Restart from the last usable token row. Interpolation needs the
---opening delimiter of a continued literal as well as the lexer state.
---@param doc core.doc
---@param line integer
---@param literal? string
local function token_start(doc, line, literal)
  local cache, first = doc.slp_rows, math.max(1, line - 32)
  local state = cache and cache[first] and cache[first].incoming
  if cache then
    for n = line - 1, first, -1 do
      local row = cache[n]
      if
        row
        and row.text == doc.lines[n]
        and (not literal or row.tokens[#row.tokens - 1] ~= "literal")
      then
        first, state = n + 1, row.outgoing
        break
      end
    end
  end
  return cache, first, state
end

---Get tokens for a document line using the preceding lexical state.
---@param rules table
---@param doc core.doc
---@param line integer
local function line_tokens(rules, doc, line)
  if not rules.patterns then return end
  local cache, first, state = token_start(doc, line)
  local tokens
  for n = first, line do
    local text, row = doc.lines[n], cache and cache[n]
    if row and row.text == text and row.incoming == state then
      tokens, state = row.tokens, row.outgoing
    elseif #text > 16384 then
      return
    else
      tokens, state = tokenize(rules, text, state, n == 1)
    end
  end
  return tokens
end

---Use the same token boundaries for the caret, unsaved occurrences and
---the worker's inverted index. Sigils and member operators stay in place.
---@param rules table
---@param tokens string[]
---@param visit function
local function visit_identifiers(rules, tokens, visit)
  local offset = 0
  for i = 1, #tokens, 2 do
    local raw = tokens[i + 1]
    local start = raw:find("%S")
    if start then
      local text = raw:sub(start)
      if identifier(rules, tokens[i], text) then
        visit(text, offset + start, tokens[i])
      end
    end
    offset = offset + #raw
  end
end

---Locate the identifier covering a byte column in a live document.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer One-based byte column
---@return string? name
---@return integer? first Byte column of the identifier
---@return string? role
function M.identifier(rules, doc, line, col)
  local name, first, role
  visit_identifiers(
    rules,
    line_tokens(rules, doc, line) or {},
    function(text, pos, kind)
      if pos <= col and col <= pos + #text then
        name, first, role = text, pos, kind
      end
    end
  )
  return name, first, role
end

---Visit the matching identifier positions without scanning comment prose.
---@param rules table
---@param doc core.doc
---@param name string
---@param visit function
---@param checkpoint? function
function M.occurrences(rules, doc, name, visit, checkpoint)
  local state
  for n, text in ipairs(doc.lines) do
    local row = doc.slp_rows and doc.slp_rows[n]
    local tokens
    if row and row.incoming == state and row.text == text then
      tokens, state = row.tokens, row.outgoing
    else
      tokens, state = tokenize(rules, text, state, n == 1, checkpoint)
    end
    if text:find(name, 1, true) then
      visit_identifiers(rules, tokens, function(word, col)
        if word == name then visit(n, col) end
      end)
    end
    if n % 64 == 0 and checkpoint then checkpoint() end
  end
end

---A binding can have the same spelling as its module. Prefer the path
---in a literal over a match inside a binding or keyword. Keep the first
---spelling for unquoted imports, including paths spanning several tokens.
---@param rules table
---@param doc core.doc
---@param line integer
---@param spec string
function M.import_column(rules, doc, line, spec)
  local text = doc.lines[line]
  local first = text:find(spec, 1, true)
  if not first or not text:find(spec, first + 1, true) then return first end
  local tokens = line_tokens(rules, doc, line)
  if not tokens then return first end
  local offset = 0
  for i = 1, #tokens, 2 do
    local raw = tokens[i + 1]
    if tokens[i] == "literal" then
      local pos = raw:find(spec, 1, true)
      if pos then return offset + pos end
    end
    offset = offset + #raw
  end
  return first
end

---Inspect an existing character, including the first character of a word.
---Unlike caret(), this keeps the whole token for documentation type ranges.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
function M.comment_at(rules, doc, line, col)
  local tokens = line_tokens(rules, doc, line)
  if not tokens then return end
  for i = 1, #tokens, 2 do
    local raw = tokens[i + 1]
    if col <= #raw then
      if tokens[i] == "comment" or tokens[i] == "annotation" then
        return raw, col
      end
      return
    end
    col = col - #raw
  end
end

---A small, read-only token window for language callbacks that need the
---initializer of a binding. Never truncate the document's token cache.
---@param rules table
---@param doc core.doc
---@param first integer
---@param line integer
---@param col integer
function M.window(rules, doc, first, line, col)
  local lines, size = {}, 0
  for n = math.max(first, line - 96), line do
    local text = doc.lines[n]
    if n == line then text = text:sub(1, col - 1) end
    size = size + #text
    if size > 32768 then return {} end
    lines[#lines + 1] = text
  end
  local tokens = {}
  for token in coroutine.wrap(function() stream(rules, lines, nil, {}) end) do
    if token then tokens[#tokens + 1] = token end
    if #tokens > 4096 then return {} end
  end
  return tokens
end

---Inspect the token at the insertion point. A sentinel after a closing
---delimiter belongs to the next token. Keep the prefix of a multiline
---literal so a package can distinguish e.g. raw and formatted strings.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
function M.caret(rules, doc, line, col)
  if not rules.patterns then return end
  local cache, first, state = token_start(doc, line, rules.interpolation)
  local before, parts, size
  for n = first, line do
    local text, row = doc.lines[n], cache and cache[n]
    if n == line then text = text:sub(1, col - 1) .. "x" end
    if #text > 16384 then return "literal" end
    local tokens
    if row and row.text == text and row.incoming == state then
      tokens, state = row.tokens, row.outgoing
    else
      tokens, state = tokenize(rules, text, state, n == 1)
    end
    local role, raw = tokens[#tokens - 1], tokens[#tokens]
    if role == "literal" and rules.interpolation then
      if not parts or #tokens > 2 then
        local offset = #text - #raw + (raw:find("%S") or 1)
        before, parts, size = text:sub(1, offset - 1), {}, 0
        raw = text:sub(offset)
      end
      size = size + #raw
      if size <= 16384 then parts[#parts + 1] = raw end
      if n == line and size <= 16384 then
        return role, before, table.concat(parts):sub(1, -2)
      end
    else
      parts = nil
    end
    if n == line then
      -- A quote inside a field can have the same spelling as the outer
      -- delimiter. Give the field parser a chance to recover that context.
      if rules.interpolation and role ~= "literal" then
        local stop = #text
        for i = #tokens - 1, 1, -2 do
          local token = tokens[i + 1]
          if tokens[i] == "literal" then
            local offset = stop - #token + (token:find("%S") or 1)
            return role, text:sub(1, offset - 1), text:sub(offset, -2)
          end
          stop = stop - #token
        end
      end
      return role
    end
  end
end

---Preserve byte positions so the resolver can pass the original arguments
---to language rules even when a string contains unmatched parentheses.
---@param language string
---@param text string
function M.call_mask(language, text)
  local rules = languages.rules_for(language)
  if not rules.patterns then return text end
  local tokens = tokenize(rules, text)
  local pieces = {}
  for i = 1, #tokens, 2 do
    local role, token = tokens[i], tokens[i + 1]
    pieces[#pieces + 1] = role == "literal" and token:gsub("[()]", " ") or token
  end
  return table.concat(pieces)
end

---A bounded view of the tokens before the caret for context-sensitive
---completions. Use the current line, even during the buffer debounce.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
---@param allow_attribute? boolean
---@param keep_literals? boolean|"closed"
function M.prefix(rules, doc, line, col, allow_attribute, keep_literals)
  local cache, start = doc.slp_rows, math.max(1, line - 48)
  local state = cache and cache[start] and cache[start].incoming
  local pieces = {}
  for n = start, line do
    local text = doc.lines[n]
    local row = cache and cache[n]
    local tokens
    if n == line then text = text:sub(1, col - 1) .. "x" end
    if #text > 16384 then return end
    if row and row.text == text and row.incoming == state then
      tokens, state = row.tokens, row.outgoing
    else
      tokens, state = tokenize(rules, text, state, n == 1)
    end
    for i = 1, #tokens, 2 do
      local role, token = tokens[i], tokens[i + 1]
      local at_caret = n == line and i == #tokens - 1
      if
        role == "comment"
        or role == "literal"
          and (not keep_literals or keep_literals == "closed" and at_caret)
      then
        if at_caret then
          if not allow_attribute or role ~= "literal" then return end
          token = token:match("^%s*([\"'])")
          if not token then return end
          token = token .. "x"
        else
          token = " "
        end
      end
      pieces[#pieces + 1] = token
    end
  end
  return table.concat(pieces):sub(1, -2)
end

---Scan a document and return its declarations, references, locals, imports and
---command examples.
---@param language string Registered language name
---@param lines string[] One entry per source line, including line endings
---@param cache? table Reusable token rows for this document
---@param checkpoint? fun():boolean? Return false to cancel the scan
---@param options? table Interface, occurrence collection and scan range settings
---@return slp.tag[] declarations
---@return slp.tag[] references
---@return slp.tag[] locals
---@return table[] imports
---@return table? commands Observed command usage for packages that collect it
function M.scan(language, lines, cache, checkpoint, options)
  local rules = languages.rules(language)
  local interface = options and options.interface
  local occurrences = options and options.occurrences
  local commands = not interface
      and rules.commands
      and rules.commands.observe
      and {}
    or nil
  local comments, skipped = {}, {}
  if interface and rules.prepare_interface then
    rules.prepare_interface(lines, comments)
  end
  local s = setmetatable({
    comments = comments,
    boundaries = options and options.boundaries,
    range = options and options.range,
    skipped = skipped,
    param_docs = {},
    interface = interface,
    file_role = languages.file_role(language, options and options.path),
    language = language,
    lines = lines,
    tags = {},
    references = {},
    locals = {},
    imports = {},
    rules = rules,
    params = {},
    checkpoint = checkpoint,
    blocks = {},
    queue = {},
    eof = { role = "eof", text = "" },
    next_token = coroutine.wrap(
      function()
        stream(
          rules,
          lines,
          cache,
          comments,
          occurrences,
          commands,
          skipped,
          options and options.range
        )
      end
    ),
  }, Scanner)
  rules.extract(s)
  -- Incomplete blocks still own their locals. Leave only file bindings
  -- without an end position, including while typing a new function.
  for _, block in ipairs(s.blocks) do
    for _, tag in ipairs(block.locals) do
      if tag.kind == "local" and not tag.last then tag.last = #lines + 1 end
    end
  end
  if rules.exports then Semantics.finish(s, rules.exports) end
  if interface and rules.finish_interface then rules.finish_interface(s) end
  return s.tags, s.references, s.locals, s.imports, commands
end

---Split source text into the line representation used by the editor.
---@param text string
---@return string[] lines
function M.lines(text)
  local lines = {}
  local start = 1
  while start <= #text do
    local stop = text:find("\n", start, true)
    if not stop then
      lines[#lines + 1] = text:sub(start) .. "\n"
      break
    end
    lines[#lines + 1] = text:sub(start, stop)
    start = stop + 1
  end
  return lines
end

return M
