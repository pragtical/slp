---Construction sites use ordinary scope resolution, with a narrower set
---of declarations and a replacement range confined to the last identifier.

local Access = require "plugins.slp.analysis.access"
local Languages = require "plugins.slp.protocol.languages"

local Construction = {}

---Match a construction prefix and the qualified name being typed.
---@param spec table
---@param rules table
---@param language string
---@param text string
local function matches(spec, rules, language, text)
  if rules.fold then text = text:lower() end
  for _, pattern in ipairs(spec.patterns) do
    local at = text:find(pattern .. "$")
    if
      at
      and not Languages.is_sigil(language, text:sub(at - 1, at - 1))
      and not Languages.accessor(language, text, at - 1)
    then
      return true
    end
  end
end

---Describe the constructor name at the caret, including its namespace prefix.
---@param language string
---@param rules table
---@param doc core.doc
---@param line integer
---@param caret integer
function Construction.site(language, rules, doc, line, caret)
  local spec = rules.construction
  if not spec or not spec.patterns then return end
  local text = doc.lines[line]
  local left = text:sub(math.max(1, caret - 512), caret - 1)
  local identifier = spec.identifier or "[%w_\128-\255]"
  local partial = left:match(identifier .. "*$")
  local prefix = left:sub(1, #left - #partial)
  local stop = #prefix
  -- Walk back over qualification without consuming the introducer. The
  -- same accessor matcher handles overlapping spellings at the caret.
  for _ = 1, 12 do
    if stop == 0 or prefix:sub(stop, stop):match("%s") then break end
    local pos, operator = Languages.accessor(language, prefix, stop)
    if not pos or not spec.separators or not spec.separators[operator] then
      break
    end
    local name = prefix:sub(1, pos):match(identifier .. "*$")
    stop = pos - #name
    if name == "" then break end
  end
  local before = prefix:sub(1, stop)
  if line > 1 and before:match("^%s*$") then
    before = doc.lines[line - 1]:sub(-512) .. before
  end
  if not matches(spec, rules, language, before) then return end
  return {
    partial = partial,
    stop = text:match("^" .. identifier .. "*()", caret),
    qualifier = prefix:sub(stop + 1),
    construction = spec,
  }
end

---Check whether this policy allows construction of the declared kind.
---@param spec? table
---@param tag slp.tag
function Construction.is_type(spec, tag)
  if not spec or not tag then return false end
  for _, kind in ipairs(spec.kinds) do
    if tag.kind == kind then return true end
  end
  return false
end

---Some grammars omit a function keyword and return type for initializers.
---@param spec? table
---@param owner? slp.tag
---@param token slp.token
function Construction.declaration(spec, owner, token)
  if not spec or not spec.declare or not owner then return false end
  local name = spec.method == true and owner.name or spec.method
  return token.text == name and Construction.is_type(spec, owner)
end

---A namespace can lead to a type, but can never supply its signature.
---Use the package's declared path operators for both discovery and display.
---@param spec? table
---@param language string
function Construction.separator(spec, language)
  if not spec or not spec.separators then return end
  for _, op in ipairs(Languages.settings(language).namespace_operators or {}) do
    if spec.separators[op] then return op end
  end
end

---Filter types and intermediate namespace segments at a construction site.
---@param tag slp.tag
---@param query? slp.query
function Construction.accepts(tag, query)
  local spec = query and query.construction
  if not spec then return true end
  if
    tag.kind == "namespace"
    and Construction.separator(spec, query.language)
    and (
      query.namespace_path ~= nil
      or not query.operator and tag.scope == query.namespace
    )
  then
    return true
  end
  if tag.constructible == false or not Construction.is_type(spec, tag) then
    return false
  end
  if spec.exclude and tag.declaration then
    local text = tag.declaration
    if Languages.rules_for(query.language).fold then text = text:lower() end
    for _, pattern in ipairs(spec.exclude) do
      if text:find(pattern) then return false end
    end
  end
  return not spec.allow or spec.allow(tag, query)
end

---Keep aliases and an already typed qualifier. Otherwise a package may
---need to insert the complete path to an out-of-scope declaration.
---@param name string
---@param tag slp.tag
---@param query slp.query
function Construction.insert(name, tag, query)
  local spec = query.construction
  if
    name ~= tag.name
    or query.operator
    or query.imports[name]
    or not spec.qualify
  then
    return name
  end
  if
    tag.scope == query.namespace
    or tag.scope and query.opened and query.opened[tag.scope]
  then
    return name
  end
  return spec.qualify(name, tag, query) or name
end

---Resolve the class with ordinary namespace and import rules first. Then
---look up only its initializer overloads, independently of the operator
---used to reach the class (which may require a static member).
---@param index slp.index
---@param query slp.query
---@param name string
---@param receiver? string
---@param results slp.tag[]
function Construction.signatures(index, query, name, receiver, results)
  local spec = query.invocation
  if not spec then return end
  local member = receiver and spec.member_call == name
  if member then
    if query.invalid_access or query.receiver_kind == "instance" then return end
    if results[1] and results[1].signature then return end
  elseif not query.constructing and not spec.direct then
    return
  end

  local target
  if not member then
    for _, tag in ipairs(results) do
      if Construction.is_type(spec, tag) then
        target = tag
        break
      end
      if
        not query.constructing
        and tag.signature
        and tag.kind ~= "constructor"
      then
        return
      end
    end
    if not target then return end
    if target.signature then
      return { Access.present(target, { access = spec }) }
    end
  end

  if not spec.method then return end
  local class = member and receiver or target.name
  local full = member and (query.qualified or receiver)
    or (target.scope and target.scope .. "." .. class or class)
  local source = target and target.library and query.library or index
  local method = spec.method == true and class or spec.method
  local lookup = {
    qualified = full,
    target = member and query.target
      or (
        target
        and target.path
        and (not target.library or target.user)
        and { [target.path] = true }
      ),
    scope = query.scope,
    line = query.line,
    language = query.language,
    library = query.library,
    imports = {},
    preferred = {},
  }
  local tags = source:definitions(method, query.path, class, lookup)
  if member and #tags == 0 and query.library then
    tags = query.library:definitions(method, nil, class, lookup)
  end
  if #tags == 0 and Languages.rules_for(query.language).fold then
    local prefix = method:lower()
    local methods = source:member_names(class, query.path, lookup, nil, prefix)
    for spelling in pairs(methods) do
      if spelling:lower() == prefix then
        tags = source:definitions(spelling, query.path, class, lookup)
        break
      end
    end
  end
  local signatures = {}
  for _, tag in ipairs(tags) do
    if tag.signature then
      local presented = Access.present(tag, { access = spec })
      signatures[#signatures + 1] = setmetatable({
        name = name,
        kind = "constructor",
        scope = member and receiver or false,
        operator = query.operator,
      }, { __index = presented })
    end
  end
  return signatures
end

return Construction
