---Receiver policies are chosen at the use site. Never alter a tag shared
---by another completion, the outline, or the SQLite reader cache.

local Languages = require "plugins.slp.protocol.languages"
local Locals = require "plugins.slp.analysis.locals"
local Imports = require "plugins.slp.analysis.imports"

local Access = {}

local type_kinds = {
  class = true,
  struct = true,
  enum = true,
  interface = true,
  trait = true,
  type = true,
  object = true,
  record = true,
  protocol = true,
  union = true,
}
local member_kinds =
  { method = true, property = true, field = true, prototype = true }

---Keep a member visible on its own declaration without offering its name
---at unrelated positions. Symbol lookups use the end of the identifier.
---@param tag slp.tag
---@param query slp.query
function Access.at_declaration(tag, query)
  return tag.path == query.path
    and tag.line == query.line
    and tag.col ~= nil
    and tag.col + #tag.name == query.col
end

---Some scanners retain the source kind for fields of a record or object.
---@param tag slp.tag
local function scoped_member(tag)
  return tag.scope
    and (
      member_kinds[tag.kind]
      or tag.scope_kind == "type" and (tag.kind == "object" or tag.kind == "record")
      or tag.scope_kind == "struct" and tag.kind == "variable"
    )
end

---A named import can introduce a member under a local alias. Inspecting
---the original declaration also works without a receiver.
---@param tag slp.tag
---@param query slp.query
---@param binding? slp.binding|false
local function directly_visible(tag, query, binding)
  if binding then
    return binding.qualified == Imports.qualified_name(tag)
      or binding.name ~= nil
        and binding.paths[tag.path]
        and tag.scope_kind == "module"
  end
  return Access.at_declaration(tag, query)
end

---Restrict unqualified lookup to declarations usable without a receiver.
---@param tag slp.tag
---@param query slp.query
---@param binding? slp.binding|false
function Access.explicit_members(tag, query, binding)
  return not scoped_member(tag) or directly_visible(tag, query, binding)
end

---A free name can also refer to the current type or an inherited member.
---Leave module declarations to the package's namespace and import rules.
---@param tag slp.tag
---@param query slp.query
---@param binding? slp.binding|false
function Access.implicit_members(tag, query, binding)
  if not scoped_member(tag) then return true end
  if tag.scope_kind == "namespace" or tag.scope_kind == "module" then
    return true
  end
  if query.scope == tag.scope or query.opened and query.opened[tag.scope] then
    return true
  end
  if
    query.scope
    and query.index
    and query.index:can_access_protected(query, tag.scope)
  then
    return true
  end
  return directly_visible(tag, query, binding)
end

---The declaration can share a line with earlier methods. Inspect only
---modifiers preceding this identifier, never a return type or method body.
---@param tag slp.tag
---@param rules table
function Access.static(tag, rules)
  if tag.static ~= nil then return tag.static end
  if
    tag.kind == "constant"
    or tag.kind == "enumerator"
    or type_kinds[tag.kind]
  then
    return true
  end
  if not member_kinds[tag.kind] then return end
  if rules.static_scopes and rules.static_scopes[tag.scope_kind] ~= nil then
    return rules.static_scopes[tag.scope_kind]
  end
  if rules.is_static then
    local value = rules.is_static(tag)
    if value ~= nil then return value end
  end
  if tag.library and (not tag.interface or tag.annotated) then
    return rules.library_static
  end
  if not rules.static_modifiers or not tag.declaration then return end
  local prefix = tag.declaration:match(
    "^(.-)%f[%w_]" .. tag.name:gsub("(%W)", "%%%1") .. "%f[^%w_]"
  )
  if not prefix then return end
  if rules.fold then prefix = prefix:lower() end
  for word in prefix:gmatch("[%w_]+") do
    if rules.static_modifiers[word] then return true end
  end
  return false
end

---The index joins scope components with dots. Present the owning path
---independently from the operator between that path and its final member.
---@param scope string
---@param display table
---@param namespace? string
---@param member? string
local function display_scope(scope, display, namespace, member)
  local separator = display.scope_separator or namespace or member or "."
  if separator == "." or not scope:find(".", 1, true) then return scope end
  return (scope:gsub("%.", function() return separator end))
end

local empty = {}

---Scanners can also return a canonical path for a type or base class.
---Leave source type expressions, literal values and ellipses intact.
---@param language string
---@param name string
function Access.type_name(language, name)
  if
    not name:find(".", 1, true)
    or not name:match("^[%a_\128-\255][%w_.\128-\255]*[%w_\128-\255]$")
    or name:find("..", 1, true)
  then
    return name
  end
  local operators = Languages.settings(language).namespace_operators
  if not operators or not operators[1] then return name end
  local display = Languages.rules_for(language).display or empty
  return display_scope(name, display, operators[1])
end

---Classify bindings that may carry an instance rather than a declared type.
---@param kind string
function Access.variable_kind(kind)
  return kind == "variable" or kind == "parameter" or kind == "local"
end

---Return the display name without arguments and the formatted owner, if any.
---@param tag slp.tag
---@param query? slp.query
function Access.qualified(tag, query)
  if not tag.scope and not Access.variable_kind(tag.kind) then
    return tag.name
  end
  local language = tag.language or query and query.language
  local settings = Languages.settings(language)
  local rules = Languages.rules_for(language)
  -- A lexical owner records visibility, not an expression that can be
  -- used to access the binding.
  if Access.variable_kind(tag.kind) then
    if rules.sigil_variables then
      local sigils = settings.sigils or empty
      local prefix = query and query.member_sigil or #sigils == 1 and sigils[1]
      if prefix and tag.name:sub(1, #prefix) ~= prefix then
        return prefix .. tag.name
      end
      return tag.name
    end
    if
      tag.kind ~= "variable"
      or tag.scope_kind == "method"
      or tag.scope_kind == "function"
    then
      return tag.name
    end
  end
  if not tag.scope then return tag.name end
  if tag.indexed then return tag.scope .. tag.name, tag.scope end
  local display = rules.display or empty
  local namespace = settings.namespace_operators
    and settings.namespace_operators[1]
  local member = settings.operators and settings.operators[1]
  local scope = display_scope(tag.scope, display, namespace, member)
  local operator = query and query.operator or tag.operator
  if not operator and namespace then
    local owner = tag.scope_kind
    if
      owner == "namespace"
      or owner == "package"
      or owner == "module" and (rules.module_namespace or not member_kinds[tag.kind])
      or tag.kind == "namespace"
      or tag.kind == "module"
      or not owner and (tag.kind == "function" or type_kinds[tag.kind])
    then
      operator = namespace
    end
  end
  if not operator and (display.static or display.instance) then
    local static = Access.static(tag, rules)
    if static == true then operator = display.static end
    if static == false then operator = display.instance end
  end
  operator = operator or member or namespace or "."
  local label = display.format and display.format(tag, scope, operator, query)
  return label or scope .. operator .. tag.name, scope
end

---Distinguish an instance, a type and a namespace before filtering members.
---@param index slp.index
---@param query slp.query
---@param part table
---@param receiver? string
---@param rules table
local function receiver_kind(index, query, part, receiver, rules)
  if rules.receiver_kind then
    local kind = rules.receiver_kind(part, query, receiver)
    if kind then return kind end
  end
  if query.module or query.namespace_path then return end
  if rules.receivers and rules.receivers[part.name] and query.owner_static then
    return "type"
  end
  if
    part.call
    or part.sigil
    or query.visible[part.name]
    or rules.receivers and rules.receivers[part.name]
  then
    return "instance"
  end
  local name = query.imports[part.name] and query.imports[part.name].name
    or part.name
  if name ~= receiver and not query.imports[part.name] then
    return "instance"
  end
  ---A named member scope can itself be a value. Apply the package's
  ---classification to the resolving declaration, after local bindings
  ---and before falling back from project declarations to the library.
  ---@param source slp.index
  local function classify(source)
    local fallback
    for tag in pairs(source.names[receiver] or {}) do
      -- A nested callable can share its short name with a global type.
      -- Only declarations of the resolved owner can classify the receiver.
      if
        not query.qualified or query.qualified == Imports.qualified_name(tag)
      then
        local kind = rules.receiver_kinds and rules.receiver_kinds[tag.kind]
        if kind then return kind end
        if type_kinds[tag.kind] then
          if not rules.receiver_kinds then return "type" end
          fallback = "type"
        end
      end
    end
    return fallback
  end
  return classify(index) or query.library and classify(query.library)
end

---Some qualifiers require a leading namespace alias. Validate the whole
---path before stripping a global alias so a second qualifier cannot pass.
---@param index slp.index
---@param query slp.query
---@param parts table
---@param operator? string
---@param accessors table
function Access.qualify(index, query, parts, operator, accessors)
  local global
  for i = 1, #parts + 1 do
    local op = i > #parts and operator or parts[i].operator
    local spec = accessors[op]
    if spec and spec.alias_root then
      local alias = parts[1]
      if i ~= 2 or alias.call or alias.sigil then return false end
      if alias.name == spec.alias_root then
        global = true
      else
        local binding = query.imports[alias.name]
        local scope = binding and binding.qualified
        if
          not scope
          or not (
            index.namespaces[scope]
            or query.library and query.library.namespaces[scope]
          )
        then
          return false
        end
      end
    end
  end
  if global then table.remove(parts, 1) end
  return true
end

---Record the active accessor and receiver on this lookup.
---@param index slp.index
---@param query slp.query
---@param part? table
---@param operator? string
---@param receiver? string
function Access.bind(index, query, part, operator, receiver)
  query.operator = operator
  query.access_role = Languages.access_role(query.language, operator)
  local rules = Languages.rules_for(query.language)
  local spec = rules.accessors and rules.accessors[operator]
  query.module_namespace = rules.module_namespace
  if spec and query.namespace_path == "" then
    query.root_kinds = spec.root_kinds
  end
  if query.access_role == "namespace" and not query.namespace_path then
    -- A library module can supply a scope without a namespace declaration.
    -- An ordinary value or type cannot stand in for such a module.
    if
      not rules.module_namespace
      or part
        and (part.call or part.sigil or query.visible[part.name])
        and not query.imports[part.name]
    then
      query.invalid_access = true
    end
  end
  if
    spec
    and (
      spec.namespace and query.namespace_path
      or part and not query.namespace_path
    )
  then
    query.access = spec
    query.part = part
    if
      spec.valid_receiver
      and spec.valid_receiver(part, query, index, receiver) == false
    then
      query.invalid_access = true
    end
    if
      query.owner
      and part
      and rules.receivers
      and rules.receivers[part.name]
    then
      query.owner_static = Access.static(query.owner, rules)
    end
    if
      part
      and (
        spec.receiver
        or spec.classify
        or spec.members == "receiver"
        or type(spec.members) == "function"
      )
    then
      query.receiver_kind = receiver_kind(index, query, part, receiver, rules)
      if
        spec.receiver
        and query.receiver_kind
        and spec.receiver ~= query.receiver_kind
      then
        query.invalid_access = true
      end
    end
    if spec.context then
      query.access_context = spec.context(part, query, index, receiver)
    end
  end
  return receiver
end

---Check a candidate against the current operator, receiver and member policy.
---@param tag slp.tag
---@param query? slp.query
---@param depth? integer
function Access.accepts(tag, query, depth)
  if tag.kind == "constructor" and query and query.operator then
    -- A named factory can be an ordinary static member. Initializers
    -- declared with the type's own name are called through the type.
    if tag.scope and tag.name == tag.scope:match("[^.]+$") then return false end
  end
  -- The same fully qualified spelling can name both a namespace and a
  -- type. Use the declaration's owner before ranking or resolving a jump.
  local spec = query and query.access
  local role = query and query.access_role
  if role == "member" and not query.module then
    local modules = query.module_namespace
    if tag.kind == "namespace" or modules and tag.kind == "module" then
      return false
    end
    if
      (tag.scope_kind == "namespace" or modules and tag.scope_kind == "module")
      and not (
        spec
        and spec.namespace_member
        and spec.namespace_member(tag, query)
      )
    then
      return false
    end
  elseif
    role == "namespace"
    and (type_kinds[tag.scope_kind] or member_kinds[tag.kind])
  then
    return false
  end
  if not spec then return true end
  if
    spec.callable
    and not (tag.signature or tag.kind == "method" or tag.kind == "function")
  then
    return false
  end
  if spec.allow and not spec.allow(tag, query, depth) then return false end
  local mode = spec.members == "receiver" and query.receiver_kind
    or spec.members
  if type(mode) == "function" then mode = mode(tag, query) end
  if mode == "type" or mode == "instance" then
    local static = Access.static(tag, Languages.rules_for(query.language))
    if static ~= nil and static ~= (mode == "type") then return false end
  end
  return true
end

---Present the parameters that the caller actually supplies. Use the
---signature for the spelling and move the matching parameter docs with it.
---@param tag slp.tag
---@param query? slp.query
function Access.present(tag, query)
  local spec = query and query.access
  if spec and spec.present then tag = spec.present(tag, query) end
  if not spec or not spec.arguments or not tag.signature then return tag end
  local change, name = spec.arguments(tag, query)
  if not change then return tag end
  local copy = setmetatable({
    operator = query.operator,
    declaration = false,
    parameters = {},
    receiver = false,
    implicit = false,
  }, { __index = tag })
  if change == "insert" then
    local suffix = tag.signature:sub(2)
    copy.signature = "(" .. name .. (suffix == ")" and "" or ", ") .. suffix
    copy.parameters[1] = { name = name }
  elseif change == "remove" then
    local second, count
    Locals.parameters(tag.signature, function(_, start)
      if count then
        second = start
        return true
      end
      count = true
    end)
    copy.signature = second and "(" .. tag.signature:sub(second) or "()"
  end
  for i, param in ipairs(tag.parameters or {}) do
    if change ~= "remove" or i > 1 then
      copy.parameters[#copy.parameters + 1] = param
    end
  end
  return copy
end

return Access
