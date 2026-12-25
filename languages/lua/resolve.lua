---Resolve LuaLS type expressions against the live and persisted indexes.

-- LuaCATS projections for a single expression. A projection may contain
-- several nominal types and anonymous records, each with its own bindings.
local Types = require "plugins.slp.languages.lua.types"
local Doc = require "plugins.slp.languages.lua.annotations"
local Locals = require "plugins.slp.analysis.locals"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"

local Resolve = {}

---Read a symbol's optional annotation metadata.
---@param tag? slp.tag
local function info(tag) return tag and tag.extra and tag.extra.annotation end

---Find the type declaration in the project or the attached library.
---@param index slp.index
---@param query slp.query
---@param name string
local function declaration(index, query, name)
  local bucket = index.types[name]
  if not bucket and query.library then bucket = query.library.types[name] end
  if not bucket then return end
  local first = next(bucket)
  if first and not next(bucket, first) then return first end
  for tag in pairs(bucket) do
    if tag.path == query.path then return tag end
  end
end

---Replace bound generic names in a type expression.
---@param text string
---@param bindings table
local function substitute(text, bindings)
  if not text or not next(bindings) then return text end
  return (
    text:gsub(
      "`?[%a_][%w_.]*`?",
      function(word) return bindings[word] or bindings[word:match("^`(.+)`$")] end
    )
  )
end

---Pair generic parameters with their supplied type arguments.
---@param variables table
---@param names table
---@param args? table
local function bind(variables, names, args)
  if not names then return variables end
  local result = {}
  for k, v in pairs(variables) do
    result[k] = v
  end
  for i, name in ipairs(names) do
    if args and args[i] then
      result[name] = substitute(args[i].text, variables)
    end
  end
  return result
end

---Recover the arguments from a call expression.
---@param call? string
local function arguments(call)
  local args = {}
  Locals.parameters(call, function(text) args[#args + 1] = text end)
  return args
end

---Infer generic substitutions from the arguments at this call site.
---@param query slp.query
---@param part table
---@param tag slp.tag
---@param data table
---@param variables table
local function infer_args(query, part, tag, data, variables)
  if not data.generics then return variables end
  local result = bind(variables, data.generics)
  local args = arguments(part.call)
  for i, param in ipairs(tag.parameters or {}) do
    local formal = param.typeref
    local arg = args[i - (part.operator == ":" and not tag.implicit and 1 or 0)]
    if formal and arg then
      for _, key in ipairs(data.generics) do
        local actual
        if formal == "`" .. key .. "`" then
          actual = arg:match("^['\"]([%w_%.]+)['\"]$")
        elseif formal == key or formal == key .. "[]" then
          local source = query.visible[arg]
          actual = source and (source.typeref or source.container)
          if formal == key .. "[]" and actual then
            actual = actual:match("^(.-)%[%]$")
          end
          if not actual and arg:find("^['\"]") then actual = "string" end
          if not actual and tonumber(arg) then actual = "number" end
        end
        if actual then result[key] = actual end
      end
    end
  end
  for k, v in pairs(data.constraints or {}) do
    result[k] = result[k] or v
  end
  return result
end

---Estimate an argument's type using the current query.
---@param arg string
---@param query slp.query
local function actual_type(arg, query)
  if arg:find("^['\"]") then return "string" end
  if arg == "true" or arg == "false" then return "boolean" end
  if tonumber(arg) then
    return arg:match("^%-?%d+$") and "integer" or "number"
  end
  local local_tag = query.visible[arg]
  return local_tag and local_tag.typeref
end

---Prefer literal matches over named parameter types. With no evidence
---to distinguish two signatures retain the declared return type.
---@param tag slp.tag
---@param data table
---@param part table
---@param slot integer
---@param query slp.query
local function variant(tag, data, part, slot, query)
  local args = arguments(part.call)
  local best, score
  for _, text in ipairs(data.overloads) do
    local fn = Types.read(text)
    if fn and fn.params and fn.results[slot] then
      local rank, ok = 0, #args <= #fn.params
      for i, p in ipairs(fn.params) do
        local arg = args[i]
        if not arg then
          if not p.optional and p.label ~= "..." then ok = false end
        elseif p.kind == "literal" then
          local quoted = p.text:find("^['\"]")
          if
            quoted and not arg:find("^['\"]")
            or arg:gsub("^['\"](.-)['\"]$", "%1") ~= p.name
          then
            ok = false
          end
          rank = rank + 4
        elseif p.kind == "name" and p.name ~= "any" then
          local actual = actual_type(arg, query)
          if actual == p.name or actual == "integer" and p.name == "number" then
            rank = rank + 1
          elseif actual then
            ok = false
          end
        end
      end
      if ok and (not score or rank > score) then
        best, score = fn.results[slot].text, rank
      elseif ok and rank == score and fn.results[slot].text ~= best then
        best = nil
      end
    end
  end
  if
    not tag.typeref
    or not tag.parameters
    or #args ~= #tag.parameters
    or score and score > 0
  then
    return best
  end
end

---Create a navigable field symbol for a structural type.
---@param state table
---@param v table
---@param field table
local function member(state, v, field)
  local source = v.source
  local place = info(source) and info(source).location or source
  local tag = {
    path = source.path,
    language = source.language,
    line = place.line,
    col = (place.col or 1) + field.position - 1,
    kind = "field",
    name = field.label,
    scope = source.name,
    scope_kind = "class",
    typeref = substitute(field.text, v.variables),
    declaration = field.label .. ": " .. field.text,
  }
  if field.kind == "record" then
    tag.extra = {
      annotation = {
        location = {
          line = place.line,
          col = (place.col or 1) + field.start - 1,
        },
      },
    }
  end
  if field.kind == "function" then
    tag.kind = "method"
    Doc.function_type(tag, field)
  end
  state.members = state.members or {}
  state.members[#state.members + 1] = tag
end

---Expand named types and aliases within the query's recursion budget.
---@param state table
---@param value? table
---@param source? slp.tag
---@param variables? table
---@param depth integer
local function expand(state, value, source, variables, depth)
  if not value or depth > 12 or state.budget <= 0 then return end
  state.budget = state.budget - 1
  if state.excluded and state.excluded[value.text] then return end
  if value.kind == "union" then
    for _, v in ipairs(value.items) do
      expand(state, v, source, variables, depth + 1)
    end
    return
  elseif value.kind == "group" or value.kind == "optional" then
    return expand(state, value.inner, source, variables, depth + 1)
  elseif value.kind == "name" or value.kind == "reference" then
    if variables[value.name] and variables[value.name] ~= value.text then
      return expand(
        state,
        Types.read(variables[value.name]),
        source,
        variables,
        depth + 1
      )
    end
    if value.name == "nil" then return end
    local def = declaration(state.index, state.query, value.name)
    local data = info(def)
    if data then variables = bind(variables, data.generics, value.args) end
    if def and def.kind == "type" and def.typeref then
      return expand(state, Types.read(def.typeref), def, variables, depth + 1)
    end
    if def then
      source = def
      for _, shape in ipairs(data and data.shapes or {}) do
        expand(state, Types.read(shape), source, variables, depth + 1)
      end
      -- Bind the parameters of a generic parent for inherited fields.
      if def.inherits and def.inherits:find("<", 1, true) then
        for _, base in ipairs(Types.list(def.inherits)) do
          local base_info = base.name
            and info(declaration(state.index, state.query, base.name))
          if base_info then
            variables = bind(variables, base_info.generics, base.args)
          end
        end
      end
    end
  end
  local item = { value = value, source = source, variables = variables }
  state[#state + 1] = item
  if value.kind == "record" then
    for _, f in ipairs(value.items) do
      if f.label then member(state, item, f) end
    end
  end
end

---Start a bounded expansion for one type query.
---@param index slp.index
---@param query slp.query
local function build(index, query)
  return { index = index, query = query, budget = 64 }
end

---Expose the resolved alternatives and structural members to the lookup.
---@param state table
---@param lookup function
local function publish(state, lookup)
  local query, index = state.query, state.index
  local alternatives, first = {}, nil
  local structural = state.members ~= nil
  query.qualified, query.target, query.alternatives = nil, nil, nil
  query.members, query.structural = state.members, nil
  for _, item in ipairs(state) do
    local v = item.value
    if v.kind == "name" and v.name ~= "table" then
      local branch = setmetatable({}, { __index = query })
      local name = lookup(index, branch, v.name, item.source)
      if name then
        local matched =
          { name = name, qualified = branch.qualified, target = branch.target }
        if first then
          alternatives[#alternatives + 1] = matched
        else
          first = matched
        end
      end
    elseif
      v.kind == "array"
      or v.kind == "tuple"
      or v.kind == "record"
      or v.args
    then
      structural = true
    end
  end
  state.index, state.query = nil, nil
  query.annotation = state
  if first then
    query.qualified, query.target = first.qualified, first.target
    if #alternatives > 0 then query.alternatives = alternatives end
    return first.name
  elseif structural then
    query.members, query.structural = state.members or {}, true
    return state[1].source.name
  end
end

---Apply one expression operation to a candidate type.
---@param next_state table
---@param item table
---@param op string
local function operate(next_state, item, op)
  local data = info(item.source)
  for _, operator in ipairs(data and data.operators or {}) do
    if operator.name == op then
      expand(
        next_state,
        Types.read(operator.typeref),
        item.source,
        item.variables,
        0
      )
    end
  end
end

---Recover generic bindings from the enclosing receiver.
---@param tag slp.tag
---@param parent? table
local function bindings(tag, parent)
  local variables = {}
  for _, item in ipairs(parent or {}) do
    if
      item.source.name == tag.scope
      or item.source.type_name == tag.scope
      or not next(variables)
    then
      variables = item.variables
    end
  end
  return variables
end

---Instantiate only the copy presented at this use site.
---@param tag slp.tag
---@param query slp.query
function Resolve.present(tag, query)
  if not query.annotation then return tag end
  local variables = bindings(tag, query.annotation)
  if not next(variables) then return tag end
  local copy = setmetatable({
    signature = substitute(tag.signature, variables),
    typeref = substitute(tag.typeref, variables),
    declaration = substitute(tag.declaration, variables),
  }, { __index = tag })
  if tag.parameters then
    copy.parameters = {}
    for i, param in ipairs(tag.parameters) do
      copy.parameters[i] = setmetatable(
        { typeref = substitute(param.typeref, variables) },
        { __index = param }
      )
    end
  end
  return copy
end

---Resolve the annotated type of a declaration in this expression.
---@param index slp.index
---@param query slp.query
---@param tag slp.tag
---@param part table
---@param parent? table
---@param lookup function
function Resolve.annotation(index, query, tag, part, parent, lookup)
  local text = tag.typeref
  local data = info(tag)
  local slot = part.position or 1
  local variables = bindings(tag, parent)
  if part.call and data then
    variables = infer_args(query, part, tag, data, variables)
    local overload = data.overloads and variant(tag, data, part, slot, query)
    text = overload
      or data.results and data.results[slot]
      or slot == 1 and text
      or nil
  end
  if part.call and slot > 1 and not (data and text) then return tag.name end
  if not text and part.call and data and data.operators then
    text = tag.type_name
  end
  if not text or text == "table" then return end
  local state = build(index, query)
  state.excluded = data and data.excluded
  expand(state, Types.read(text), tag, variables, 0)
  if part.call and not tag.signature then
    local result = build(index, query)
    for _, item in ipairs(state) do
      operate(result, item, "call")
      if item.value.kind == "function" then
        expand(result, item.value.results[slot], item.source, item.variables, 0)
      end
    end
    if #result > 0 then state = result end
  end
  return publish(state, lookup)
end

---Project the current alternatives through the next part of a chain.
---@param index slp.index
---@param query slp.query
---@param part table
---@param lookup function
function Resolve.project(index, query, part, lookup)
  local state = query.annotation
  if not state then return end
  if part.operation then
    local result = build(index, query)
    for _, item in ipairs(state) do
      operate(result, item, part.operation)
    end
    if #result > 0 then state = result end
  end
  for _, indexer in ipairs(part.indexes or {}) do
    local result = build(index, query)
    local key = indexer:match("^%s*['\"](.-)['\"]%s*$")
    for _, item in ipairs(state) do
      local v = item.value
      ---Add a distinct projected value.
      ---@param value table
      local function add(value)
        expand(result, value, item.source, item.variables, 0)
      end
      if v.kind == "array" then
        add(v.inner)
      elseif v.kind == "tuple" then
        if tonumber(indexer) then
          add(v.items[tonumber(indexer)])
        else
          for _, entry in ipairs(v.items) do
            add(entry)
          end
        end
      elseif v.kind == "record" then
        for _, f in ipairs(v.items) do
          if f.key or (key and f.label == key) then add(f) end
        end
      elseif v.name == "table" and v.args then
        add(v.args[2] or v.args[1])
      else
        local data = info(item.source)
        for _, entry in ipairs(data and data.indexers or {}) do
          if entry.key == indexer or entry.key:match("^[%a_]") then
            add(Types.read(entry.value))
          end
        end
      end
    end
    state = result
  end
  if state.query then return publish(state, lookup) end
end

local operators = {
  ["+"] = "add",
  ["-"] = "sub",
  ["*"] = "mul",
  ["/"] = "div",
  ["//"] = "idiv",
  ["%"] = "mod",
  ["^"] = "pow",
  ["&"] = "band",
  ["|"] = "bor",
  ["~"] = "bxor",
  ["<<"] = "shl",
  [">>"] = "shr",
  [".."] = "concat",
}

---Recognize the operation on the right side of an assignment.
---@param text string
---@param tag slp.tag
---@param rhs string
function Resolve.assignment(text, tag, rhs)
  local names, values = text:match("^%s*local%s+([%w_,%s]+)%s*=%s*(.+)")
  if not names then
    names, values = text:match("^%s*([%w_,%s]+)%s*=%s*(.+)")
  end
  local slot = 1
  if names and names:find(",", 1, true) then
    local count = 0
    for id in names:gmatch("[%w_]+") do
      count = count + 1
      if id == tag.name then
        slot = count
        break
      end
    end
    local expressions = arguments("(" .. values .. ")")
    if #expressions > 0 then
      rhs = expressions[math.min(slot, #expressions)]
      slot = math.max(1, slot - #expressions + 1)
    end
  end
  if not rhs then return end
  rhs = rhs:match("^(.-)%s+or%s+%b{}%s*$") or rhs
  local unary, operand = rhs:match("^([#~%-])%s*([%w_%.]+)%s*$")
  if unary then
    return operand,
      slot,
      ({ ["#"] = "len", ["~"] = "bnot", ["-"] = "unm" })[unary]
  end
  local first, op = rhs:match("^([%w_]+)%s*([%+%-%*/%%%^&|~<>%.]+)%s*[%w_]")
  if operators[op] then return first, slot, operators[op] end
  return rhs, slot
end

---Expand a value type into literal and enum choices, retaining any
---documentation attached to the individual alternatives.
---@param index slp.index
---@param query slp.query
---@param typeref? string
---@param tag slp.tag
---@param offer function
local function literals(index, query, typeref, tag, offer)
  local seen = {}
  ---Follow the type expression within the expansion limit.
  ---@param v? table
  ---@param owner? table
  ---@param depth integer
  local function visit(v, owner, depth)
    if not v or depth > 8 then return end
    local data = info(owner)
    if v.inner and v.kind ~= "array" then
      visit(v.inner, owner, depth + 1)
    elseif v.kind == "union" then
      for _, child in ipairs(v.items) do
        visit(child, owner, depth + 1)
      end
    elseif v.kind == "literal" or v.kind == "reference" then
      offer(
        v.name,
        v.kind == "literal" and v.text:match("^['\"]"),
        data
          and (
            data.details and data.details[v.text]
            or data.result_details and data.result_details[v.text]
          )
      )
    elseif v.kind == "name" and v.name == "nil" then
      offer(v.name, false)
    elseif v.kind == "name" and not seen[v.name] then
      seen[v.name] = true
      local def = declaration(index, query, v.name)
      if def and def.kind == "type" then
        visit(Types.read(def.typeref), def, depth + 1)
      elseif def and def.kind == "enum" then
        local keys = info(def) and info(def).keys_only
        local source = def.library and query.library or index
        local context = {
          qualified = def.container or def.name,
          target = { [def.path] = true },
          language = query.language,
        }
        for key, entries in
          pairs(source:member_names(def.name, query.path, context))
        do
          local member = next(entries)
          if keys then
            offer(key, true, member.documentation)
          else
            offer(
              (def.container or def.name) .. "." .. key,
              false,
              member.documentation
            )
            local text = member.declaration or ""
            local literal = Types.read(
              text:match("%f[%w_]" .. key:gsub("(%W)", "%%%1") .. "%s*=%s*(.+)")
            )
            if literal and literal.kind == "literal" then
              visit(literal, member, depth + 1)
            end
          end
        end
      end
    end
  end
  visit(Types.read(typeref), tag, 0)
end

---Find type names matching the unfinished annotation.
---@param index slp.index
---@param library? slp.index
---@param left string
local function annotation_site(index, library, left)
  local items = {}
  local raw = left .. "X"
  local allowed, first = Types.at(raw, #raw)
  if not allowed or not first then return end
  local key = left:sub(first)
  ---Offer a matching annotation type once.
  ---@param name string
  ---@param tag? slp.tag
  local function add(name, tag)
    items[name] = {
      tag = tag or { kind = "type" },
      rank = tag and 500 or 300,
      desc = tag and tag.documentation or name,
    }
  end
  for name in
    ("nil any boolean string number integer function table thread userdata lightuserdata"):gmatch(
      "%w+"
    )
  do
    if name:sub(1, #key) == key then add(name) end
  end
  if library then library:annotation_names(key, add) end
  index:annotation_names(key, add)
  if next(items) then
    return {
      partial = key,
      ---Offer the types collected for this annotation.
      keys = function() return items end,
    }
  end
end

---Recover a trailing call and the byte just after its callee. Mask
---parentheses in strings before walking backwards through nested calls.
---@param language string
---@param text string
local function operand(language, text)
  local stop = text:match("^.*%S()")
  if not stop then return end
  local call
  if text:sub(stop - 1, stop - 1) == ")" then
    local mask = Scanner.call_mask(language, text:sub(1, stop - 1))
    local first = mask:reverse():match("^%b)(()")
    if not first then return end
    local open = stop - first + 1
    call = text:sub(open, stop - 1)
    stop = text:sub(1, open - 1):match("^.*%S()")
  end
  if stop and text:sub(stop - 1, stop - 1):find("[%w_]") then
    return stop - 1, call
  end
end

---Resolve the expression being compared, including a local initialized
---from a call. Look back through one assignment in the same live document.
---@param index slp.index
---@param doc core.doc
---@param line integer
---@param text string
---@param library? slp.index
---@return slp.tag[]?
---@return slp.query?
---@return string? call
local function compared(index, doc, line, text, library)
  local Context = require "plugins.slp.analysis.context"
  local language = Languages.detect(doc)
  local col, call = operand(language, text)
  if not col then return end
  local name, _, _, receiver, _, query =
    Context.symbol(index, doc, line, col, library)
  if not name or not query then return end
  local tag = not receiver and query.visible[name]
  if tag and not call and not tag.typeref and tag.line and tag.line < line then
    local raw = doc.lines[tag.line] or ""
    if #raw <= 512 and raw:match("^%s*local%s+[%w_]+%s*=") then
      local at, init = operand(query.language, raw)
      if at and init then
        name, _, _, receiver, _, query =
          Context.symbol(index, doc, tag.line, at, library)
        if not name or not query then return end
        tag, call = not receiver and query.visible[name], init
      end
    end
  end
  local tags = tag and { tag }
    or Context.definitions(index, query, name, receiver)
  return tags, query, call
end

---Offer annotation types or literal values for arguments and comparisons.
---@param rules table
---@param index slp.index
---@param doc core.doc
---@param line integer
---@param col integer
---@param library? slp.index
---@param blocked? boolean
function Resolve.completion_site(rules, index, doc, line, col, library, blocked)
  local left = doc.lines[line]:sub(math.max(1, col - 512), col - 1)
  if blocked and left:match("^%s*%-%-%-") and #left == col - 1 then
    local role = Scanner.caret(rules, doc, line, col)
    if role == "annotation" then
      return annotation_site(index, library, left)
    end
    return
  end
  local pos, quote, partial = left:match("()[=~]=%s*(['\"]?)([%w_ %-]*)$")
  if not pos then
    quote, partial = left:match("[(,]%s*(['\"]?)([%w_%-]*)$")
  end
  if not quote or (quote ~= "") ~= blocked then return end
  if quote == "" and partial:find("%s") then return end
  if blocked and Scanner.caret(rules, doc, line, col) ~= "literal" then
    return
  end
  local tags, query, argument, call
  if pos then
    if
      #left ~= col - 1 or Scanner.caret(rules, doc, line, pos) == "literal"
    then
      return
    end
    tags, query, call =
      compared(index, doc, line, left:sub(1, pos - 1), library)
  else
    local Context = require "plugins.slp.analysis.context"
    local name, receiver
    name, receiver, argument, query = Context.call(index, doc, library)
    if name then
      local local_tag = not receiver and query.visible[name]
      tags = local_tag and { local_tag }
        or Context.definitions(index, query, name, receiver)
    end
  end
  if not tags then return end
  local items = {}
  ---Render a literal for the active quote context.
  ---@param value string
  ---@param string_value? boolean
  ---@param detail? string
  local function offer(value, string_value, detail)
    if quote ~= "" and not string_value then return end
    if value:sub(1, #partial):lower() ~= partial:lower() then return end
    if quote == "" and string_value then
      if partial ~= "" then return end
      value = string.format("%q", value)
    end
    items[value] =
      { tag = { kind = "value" }, rank = 500, desc = detail or value }
  end
  ---Select the compared result or the active argument of a signature.
  ---@param tag slp.tag
  local function choices(tag)
    if not argument then
      local data = info(tag)
      local text = tag.typeref
      if call and data then
        local part = { call = call, operator = query.operator }
        local overload = data.overloads and variant(tag, data, part, 1, query)
        text = overload
          or substitute(text, infer_args(query, part, tag, data, {}))
      end
      if text and (call or not tag.signature) then
        literals(index, query, text, tag, offer)
      end
      return
    end
    local params = tag.parameters
    if params then
      local pos = argument
      if query.operator == ":" and not tag.implicit then
        pos = pos + 1
      elseif query.operator == "." and tag.implicit then
        pos = pos - 1
      end
      local param = params[pos]
        or params[#params]
          and params[#params].name == "..."
          and params[#params]
      if param then literals(index, query, param.typeref, tag, offer) end
    end
  end
  for _, tag in ipairs(tags) do
    choices(tag)
    if argument then
      for _, other in ipairs(Doc.overloads(tag) or {}) do
        choices(other)
      end
    end
  end
  if next(items) then
    local suffix = doc.lines[line]:match("^([%w_ %-]*)", col)
    local stop = quote ~= ""
        and suffix
        and doc.lines[line]:sub(col + #suffix, col + #suffix) == quote
        and col + #suffix
      or nil
    return {
      partial = partial,
      stop = stop,
      ---Return the alternatives allowed by this expression.
      keys = function() return items end,
    }
  end
end

return Resolve
