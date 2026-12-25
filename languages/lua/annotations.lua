---Bind LuaLS annotations to declarations, lexical scopes and call signatures.

local utf8 = require "utf8extra"
local Types = require "plugins.slp.languages.lua.types"

local Doc = {}
local visibility =
  { public = true, private = true, protected = true, package = true }
local notes = {
  async = "Asynchronous",
  deprecated = "Deprecated",
  nodiscard = "Use the return value",
  version = "Lua version",
  see = "See also",
  source = "Source",
}

---Append a repeated annotation to the list stored under its key.
---@param t table
---@param key string
---@param value unknown
local function append(t, key, value)
  t[key] = t[key] or {}
  table.insert(t[key], value)
end

---Collect the declared labels of function arguments.
---@param args? table
local function labels(args)
  if not args then return end
  local names = {}
  for i, v in ipairs(args) do
    names[i] = v.label or v.name
  end
  return names
end

---Locate the short name within a qualified annotation type.
---@param token slp.token
---@param name string
---@param col integer
local function declared_type(token, name, col)
  local short = name:match("([%w_\128-\255]+)$")
  if not short then return end
  return {
    text = short,
    line = token.line,
    col = token.col + col - 1 + #name - #short,
  }
end

---Parse a field's name, visibility, type and documentation.
---@param doc table
---@param s slp.scanner
---@param token slp.token
---@param pos integer
local function field(doc, s, token, pos)
  local text = token.text
  local name, first, start, access, key, optional = Types.field(text, pos)
  local value = start and Types.read(text, start)
  if not value then return end
  if key then
    append(doc.info, "indexers", { key = name, value = value.text })
    local literal = name:match("^['\"]([%a_][%w_]*)['\"]$")
    if not literal then return end
    first, name = first + 2, literal
  end
  local description = Types.detail(text, value.stop)
  if not description and doc.line and token.line > doc.line + 1 then
    description = utf8.clean(
      table
        .concat(
          s.comments,
          "\n",
          math.max(doc.line + 1, token.line - 12),
          token.line - 1
        )
        :sub(1, 1600)
    )
  end
  local item = {
    text = name,
    line = token.line,
    col = token.col + first - 1,
    access = access,
    typeref = value.text,
    optional = optional,
    documentation = description,
    type_col = token.col + value.start - 1,
  }
  append(doc, "fields", item)
  doc.continuation = item
end

---Extend the previous annotation with another alternative or description.
---@param doc table
---@param text string
local function continuation(doc, text)
  local item = doc.continuation
  if not item then return end
  local value = Types.read(text)
  if not value then return end
  local literal = value.text
  if value.kind == "literal" and value.name:match("^['\"].*['\"]$") then
    literal = value.name
  end
  item.typeref = item.typeref and (item.typeref .. " | " .. literal) or literal
  local detail = Types.detail(text, value.stop)
  if detail then
    item.details = item.details or {}
    item.details[literal] = detail
  end
end

---Casts introduce a new binding from this line until the end of its block.
---@param s slp.scanner
---@param token slp.token
---@param text string
---@param start integer
local function cast(s, token, text, start)
  local name, pos = text:match("^([%w_]+)%s+()", start)
  if not name then return end
  local previous
  for n = #s.locals, 1, -1 do
    local tag = s.locals[n]
    if tag.name == name and not tag.last then
      previous = tag
      break
    end
  end
  local types, excluded = {}, {}
  ---Apply one addition or removal to the cast type.
  ---@param value? table
  ---@param remove? boolean
  local function change(value, remove)
    if not value then return end
    if value.kind == "union" then
      for _, option in ipairs(value.items) do
        change(option, remove)
      end
    elseif value.kind == "optional" or value.kind == "group" then
      change(value.inner, remove)
      if value.kind == "optional" then change({ text = "nil" }, remove) end
    else
      excluded[value.text] = remove or nil
      for i, v in ipairs(types) do
        if value.text == v then
          if remove then table.remove(types, i) end
          return
        end
      end
      if not remove then types[#types + 1] = value.text end
    end
  end
  if previous then
    change(Types.read(previous.typeref))
    local prior = previous.extra and previous.extra.annotation
    for key in pairs(prior and prior.excluded or {}) do
      excluded[key] = true
    end
  end
  while pos do
    local mode, first = text:match("^([+-]?)%s*()", pos)
    local v = text:sub(first, first) == "?"
        and { text = "nil", stop = first + 1 }
      or Types.read(text, first)
    if not v then return end
    if mode == "" then
      types, excluded = {}, {}
    end
    change(v, mode == "-")
    pos = text:match("^%s*,%s*()", v.stop)
  end
  local tag = s:emit(
    { text = name, line = token.line, col = token.col + start - 1 },
    "local"
  )
  tag.typeref = table.concat(types, " | ")
  if next(excluded) then
    tag.extra = { annotation = { excluded = excluded } }
  end
end

---Apply a documentation token to the pending annotations for this scope.
---@param doc table
---@param s slp.scanner
---@param token slp.token
function Doc.consume(doc, s, token)
  local text = token.text
  if #text > 4096 then return doc end
  local kind, start = text:match("^%-%-%-%s*@(%w+)%s*()")
  local choice = text:match("^%-%-%-%s*|%s*(.+)")
  if choice then
    continuation(doc, choice)
    doc.line = token.line
    return doc
  end
  if not kind then return doc end
  if
    doc.class
      and (kind == "class" or kind == "enum" or kind == "alias" or kind == "param" or kind == "type" or kind == "return")
    or doc.alias
  then
    Doc.finish(doc, s)
    doc = {}
  end
  doc.info = doc.info or {}
  doc.continuation = nil
  local value = text:sub(start):gsub("%s+$", "")
  if kind == "class" or kind == "alias" or kind == "enum" then
    local name, col, flag, args, rest = Types.header(text, start)
    if name then
      doc.token = declared_type(token, name, col)
      doc.info.generics = labels(args)
      if kind == "alias" then
        local alias = Types.read(text, rest)
        doc.alias = name
        doc.typeref = alias and alias.text
        doc.description = alias and Types.detail(text, alias.stop)
        if alias and alias.text:find("{", 1, true) then
          doc.info.location =
            { line = token.line, col = token.col + alias.start - 1 }
        end
        doc.continuation = doc
      else
        doc.class = name
        doc.enum = kind == "enum"
        if flag == "key" then doc.info.keys_only = true end
        if flag == "exact" then doc.info.exact = true end
        local parents = {}
        for _, parent in ipairs(Types.list(text, rest)) do
          if parent.kind == "record" then
            append(doc.info, "shapes", parent.text)
          elseif parent.kind == "name" then
            parents[#parents + 1] = parent.text
          end
        end
        if #parents > 0 then doc.base = table.concat(parents, ",") end
      end
    end
  elseif kind == "field" and doc.class then
    field(doc, s, token, start)
  elseif kind == "param" or kind == "vararg" then
    local name, optional, pos = value:match("^([%w_.]+)(%??)%s+()")
    if kind == "vararg" then
      name, optional, pos = "...", "", 1
    end
    local v = pos and Types.read(value, pos)
    if v then
      doc.params = doc.params or {}
      local param = {
        typeref = v.text,
        optional = optional == "?",
        documentation = Types.detail(value, v.stop),
      }
      doc.params[name], doc.continuation = param, param
    end
  elseif kind == "type" or kind == "return" then
    local key = kind == "type" and "types" or "results"
    local values, stop = Types.list(value)
    for _, v in ipairs(values) do
      local entry = {
        typeref = v.text,
        line = token.line,
        col = token.col + start + v.start - 2,
      }
      append(doc, key, entry)
      doc.continuation = entry
    end
    if kind == "return" and stop then
      local detail = Types.detail(value, stop)
      if detail then append(doc, "returns", detail) end
    end
  elseif kind == "generic" then
    local args = Types.list(value, 1, "generic")
    for _, key in ipairs(labels(args)) do
      append(doc.info, "generics", key)
    end
    for _, v in ipairs(args) do
      if v.label and v.text ~= v.label then
        doc.info.constraints = doc.info.constraints or {}
        doc.info.constraints[v.label] = v.text
      end
    end
  elseif kind == "operator" then
    local name, arg, result = value:match("^(%w+)%s*(%b())%s*:%s*(.+)")
    if not name then
      name, result = value:match("^(%w+)%s*:%s*(.+)")
    end
    local v = Types.read(result)
    if v then
      append(
        doc.info,
        "operators",
        { name = name, param = arg and arg:sub(2, -2), typeref = v.text }
      )
    end
  elseif kind == "overload" then
    local fn = Types.read(value)
    if fn and fn.kind == "function" then
      append(doc.info, "overloads", fn.text)
    end
  elseif kind == "cast" then
    cast(s, token, text, start)
    return {}
  elseif kind == "meta" and not s.interface and value:match("^[%w_.%-]+$") then
    -- A named meta file declares its own require path, independent of
    -- the filename. Keep the declaration searchable through the type index.
    local tag = s:emit(
      { text = value, col = token.col + start - 1, line = token.line },
      "module"
    )
    tag.extra = { annotation = { meta = true } }
    tag.type_name = value
    tag.exported = false
  elseif kind == "module" then
    doc.module = value:match("^['\"]([^'\"]+)['\"]")
  elseif visibility[kind] then
    doc.access = kind
  elseif notes[kind] then
    if kind == "source" then doc.info.source = value end
    append(
      doc,
      "notes",
      "**" .. notes[kind] .. "**" .. (value ~= "" and " " .. value or "")
    )
  end
  doc.line = token.line
  return doc
end

---Store annotation data on a symbol for later lookup.
---@param tag slp.tag
---@param info table
local function metadata(tag, info)
  if info and next(info) then
    tag.extra = tag.extra or {}
    local old = tag.extra.annotation
    if old then
      for k, v in pairs(info) do
        old[k] = v
      end
    else
      tag.extra.annotation = info
    end
  end
end

---Attach prose and parameter documentation to a declaration.
---@param tag slp.tag
---@param doc table
local function document(tag, doc)
  tag.access = doc.access or tag.access
  if doc.notes then
    tag.documentation = (
      tag.documentation and tag.documentation .. "\n\n" or ""
    ) .. table.concat(doc.notes, "\n\n")
  end
  metadata(tag, doc.info)
end

---Convert a function type into signature and return information.
---@param tag slp.tag
---@param fn table
function Doc.function_type(tag, fn)
  tag.signature = fn.signature
  tag.parameters = {}
  local info = {}
  info.generics = labels(fn.args)
  for i, param in ipairs(fn.params) do
    tag.parameters[i] =
      { name = param.label or param.name or "...", typeref = param.text }
  end
  for _, result in ipairs(fn.results) do
    append(info, "results", result.text)
  end
  tag.typeref = fn.results[1] and fn.results[1].text
  metadata(tag, info)
end

---Attach pending annotations to the corresponding declared name.
---@param doc table
---@param s slp.scanner
---@param tag slp.tag
---@param i? integer
function Doc.bind(doc, s, tag, i)
  local entry = doc.types and doc.types[i]
  if entry then
    tag.typeref = entry.typeref
    local fn = Types.read(tag.typeref)
    if fn and fn.kind == "function" then Doc.function_type(tag, fn) end
    if entry.typeref:find("{", 1, true) then
      doc.info.location = { line = entry.line, col = entry.col }
    end
  end
  if i == 1 then
    if doc.module then
      s:import(tag.line, doc.module, tag.name)
      doc.module = nil
    end
    document(tag, doc)
  end
end

---Record an annotated class and its fields in the enclosing scope.
---@param doc table
---@param s slp.scanner
---@param tag slp.tag
---@param scope? string
function Doc.class(doc, s, tag, scope)
  tag.type_name, tag.inherits = doc.class, doc.base or tag.inherits
  if doc.enum then tag.kind = "enum" end
  document(tag, doc)
  local fields = {}
  for _, field in ipairs(doc.fields or {}) do
    local fn = Types.read(field.typeref)
    local callable = fn and fn.kind == "function"
    local member = s:emit(field, callable and "method" or "field", scope)
    member.typeref, member.scope_kind = field.typeref, "class"
    member.access, member.documentation = field.access, field.documentation
    if callable then Doc.function_type(member, fn) end
    if field.typeref:find("{", 1, true) and not callable then
      metadata(
        member,
        { location = { line = field.line, col = field.type_col } }
      )
    end
    if
      field.optional
      and not callable
      and member.typeref
      and not member.typeref:find("%?$")
    then
      member.typeref = member.typeref .. "?"
    end
    fields[field.text] = member
  end
  doc.class = nil
  return fields
end

---Flush declarations still pending at the end of the source.
---@param doc table
---@param s slp.scanner
function Doc.finish(doc, s)
  local name = doc.class or doc.alias
  if name and doc.token then
    doc.info.type_only = true
    local scope = name:match("^(.+)%.[^.]+$")
    local tag = s:emit(doc.token, doc.alias and "type" or "class", scope)
    tag.type_name, tag.container = name, name
    if doc.alias then
      tag.typeref = doc.typeref
      tag.documentation = doc.description or tag.documentation
      doc.info.details = doc.details
      document(tag, doc)
    else
      Doc.class(doc, s, tag, name)
    end
  end
  if doc.module then s:import(doc.line, doc.module) end
end

---Apply callable annotations to the function's arguments and results.
---@param doc table
---@param s slp.scanner
---@param tag slp.tag
function Doc.callable(doc, s, tag)
  if doc.results then
    tag.typeref = doc.results[1].typeref
    if doc.results[1].details then
      doc.info.result_details = doc.results[1].details
    end
    if tag.typeref:find("{", 1, true) then
      doc.info.location =
        { line = doc.results[1].line, col = doc.results[1].col }
    end
    if #doc.results > 1 then
      for _, v in ipairs(doc.results) do
        append(doc.info, "results", v.typeref)
      end
    end
    if doc.returns then
      tag.documentation = (
        tag.documentation and tag.documentation .. "\n\n" or ""
      )
        .. "**Returns** "
        .. table.concat(doc.returns, "\n")
    end
  end
  local params = doc.params or {}
  ---Associate documentation with the matching parameter slot.
  ---@param name string
  ---@param i? integer
  local function parameter(name, i)
    local param = params[name]
    if not param then return name end
    local item = {
      name = name,
      typeref = param.typeref,
      documentation = param.documentation,
    }
    if i then
      local token = s.params[tag][i]
      local bounds = doc.info.constraints
      token.typeref = bounds and bounds[item.typeref] or item.typeref
      token.documentation = item.documentation
      tag.parameters[i] = item
    else
      append(tag, "parameters", item)
    end
    if param.details then
      doc.info.details = doc.info.details or {}
      for k, v in pairs(param.details) do
        doc.info.details[k] = v
      end
    end
    return name .. (param.optional and "?" or "") .. ": " .. param.typeref
  end
  local labels = {}
  for i, token in ipairs(s.params[tag] or {}) do
    labels[token.text] = parameter(token.text, i)
  end
  if params["..."] then labels["..."] = parameter("...") end
  if tag.signature and next(params) then
    tag.signature = tag.signature:gsub("[%w_.]+", labels)
  end
  document(tag, doc)
  if s.interface then
    for _, copy in ipairs(Doc.overloads(tag) or {}) do
      s.tags[#s.tags + 1] = copy
    end
  end
end

---An overload describes the same source location. Keep one project
---declaration and materialize the other signatures only for call hints.
---@param tag slp.tag
function Doc.overloads(tag)
  local data = tag.extra and tag.extra.annotation
  if not data or not data.overloads or tag.interface then return end
  local variants = {}
  for _, variant in ipairs(data.overloads) do
    local copy = {}
    for k, v in pairs(tag) do
      copy[k] = v
    end
    copy.extra, copy.declaration = nil, nil
    Doc.function_type(copy, Types.read(variant))
    variants[#variants + 1] = copy
  end
  return variants
end

return Doc
