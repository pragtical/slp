---Resolve expressions against the live buffer, project index and library
---catalog.

local Construction = require "plugins.slp.analysis.construction"
local Locals = require "plugins.slp.analysis.locals"
local Access = require "plugins.slp.analysis.access"
local Index = require "plugins.slp.index.symbols"
local Imports = require "plugins.slp.analysis.imports"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"
local Documentation = require "plugins.slp.protocol.documentation"
local Semantics = require "plugins.slp.analysis.semantics"

local Context = {}

---@class slp.query
---@field index? slp.index Project index for resolving the caller's base types
---@field language? string
---@field included? table
---@field path string|core.doc
---@field doc core.doc
---@field line integer
---@field col integer
---@field variables? table<string,slp.tag[]> File variables from an unsaved snapshot
---@field branches? table<string,slp.tag[]> Possible assignments of a local at the caret
---@field alternatives? table[] Additional receiver types after a conditional
---@field flow_budget? table Shared bound for nested alternative lookups
---@field visible table<string,slp.tag>
---@field owner? slp.tag Enclosing callable
---@field declarator? slp.tag Qualified callable defined at the exact cursor token
---@field scope? string Enclosing method's scope
---@field imports table<string,slp.binding>
---@field preferred table<string,integer> Direct (1) and transitive (2) imports
---@field library? table
---@field receiver? string
---@field module? table<string,boolean> Files backing a module receiver
---@field target? table<string,boolean> Files declaring an imported type
---@field qualified? string Fully qualified type name with dot separators
---@field annotation? table State of a language-specific type projection
---@field type_reference? string Exact type selected in a documentation comment
---@field members? slp.tag[] Additional fields of a structural type
---@field structural? boolean Only use the structural fields for this receiver
---@field phrase? string Required kind for a contextual name
---@field priority? fun(tag:slp.tag):number Contextual completion score adjustment
---@field automatic? boolean Interactive completion with deferred documentation
---@field invocation? table Constructor policy for the active call
---@field constructing? boolean Explicit construction prefix at this call
---@field construction? table Allowed types at an instantiation site
---@field groups? table[] Host name constraints, ordered from the first group to the caret
---@field context_only? table<string,boolean> Kinds excluded from ordinary completion
---@field namespace? string Current namespace or package
---@field import_context? boolean Complete an absolute import or declaration path
---@field opened? table<string,boolean> Wildcard imports and using directives
---@field namespace_path? string Explicit namespace receiver
---@field root_kinds? table<string,boolean> Additional declarations at the root
---@field operator? string Member operator before the completion site
---@field access_role? string Exclusive namespace or member separator
---@field module_namespace? boolean Treat module declarations as namespace scopes
---@field access? table Active accessor policy
---@field receiver_kind? string Type or instance, when known
---@field part? table Terminal receiver token, including a call or sigil
---@field owner_static? boolean Static context of a receiver keyword
---@field access_context? any Language-specific context for this lookup
---@field ancestors? table<string,boolean> Cached caller ancestry for visibility
---@field invalid_access? boolean Suppress fallback for an invalid qualified expression
---@field member_sigil? string Sigil typed after the access operator
---@field variable_only? boolean Free name lookup in separate namespaces. True for a variable, false for a bare name
---@field allow_bare? fun(tag:slp.tag, query:slp.query, binding?:slp.binding|false):boolean Visibility of an unqualified declaration
---@field keyword? string Active named argument
---@field supplied? table<string,boolean> Arguments already supplied while completing a name
---@field positional? integer Number of completed positional arguments

---This state belongs to one lookup. Do not put inferred bindings or guesses
---into the shared symbol index.
---@param index slp.index
---@param doc core.doc
---@param line? integer Defaults to the current selection
---@param col? integer One-based byte column
---@param library? slp.index
---@return slp.query
function Context.at(index, doc, line, col, library)
  if not line or not col then
    line, col = doc:get_selection()
  end
  local path = doc.abs_filename or doc.slp_source or doc
  local file = doc.slp_file or Locals.current(index.files[path], doc)
  local visible, owner, branches = Locals.visible(file, doc, line, col)
  visible = visible or {}
  local imports, preferred, included, opened =
    Imports.collect(index, file, line, visible, col, library)
  return {
    index = index,
    doc = doc,
    path = path,
    line = line,
    col = col,
    visible = visible,
    owner = owner,
    scope = owner and owner.scope,
    variables = file and file.variables,
    branches = branches,
    opened = opened,
    namespace = Imports.namespace(file, line, col),
    language = file and file.language or Languages.detect(doc),
    imports = imports,
    preferred = preferred,
    library = library,
    included = included,
  }
end

---Resolve a type spelling in the namespace and imports of its declaration.
---@param index slp.index
---@param query slp.query
---@param text string
---@param source? slp.tag
local function type_name(index, query, text, source)
  local annotated, target, scope = index:annotated_type(text)
  if annotated then
    query.target, query.qualified = target, scope
    return annotated
  end
  if not text then return end
  if query.library then
    local name, paths, qualified = query.library:annotated_type(text)
    if name then
      query.target, query.qualified = paths, qualified
      return name
    end
  end
  local imports, namespace, opened, preferred =
    query.imports, query.namespace, query.opened, query.preferred
  if source and source.library then
    imports, namespace, opened = {}, nil, nil
  elseif
    source
    and index.files[source.path]
    and (source.path ~= query.path or source.signature)
  then
    local file = index.files[source.path]
    local other, nearby, _, wildcards =
      Imports.collect(index, file, source.line, {}, source.col)
    preferred = nearby
    imports, namespace, opened =
      other, Imports.namespace(file, source.line, source.col), wildcards
  end
  local rules = Languages.rules_for(query.language)
  if
    source
    and source.scope
    and rules.receivers
    and rules.receivers[text] == "owner"
  then
    text = source.scope
  end
  local name, full, paths =
    index:resolve_type(text, imports, namespace, opened, rules.qualify)
  if not name then return end
  query.target = paths
    or index:type_paths(
      name,
      full,
      source and source.path or query.path,
      preferred
    )
  if
    index:has_members(name)
    or (query.library and query.library:has_members(name))
  then
    query.qualified = full
    if not full and query.library then
      local _, library_name =
        query.library:resolve_type(text, imports, namespace, opened)
      query.qualified = library_name
    end
    return name
  end
  for tag in pairs(index.names[name] or {}) do
    if
      tag.kind == "class"
      or tag.kind == "struct"
      or tag.kind == "interface"
      or tag.kind == "type"
    then
      return name
    end
  end
end

---Derive a library lookup without transferring project-local restrictions.
---@param query slp.query
function Context.library_query(query)
  local rules = Languages.rules_for(query.language)
  local scoped = query.construction
    or rules.namespace_completion
    or rules.qualify
  return {
    index = query.index,
    doc = rules.commands and query.doc,
    included = query.included,
    phrase = query.phrase,
    automatic = query.automatic,
    construction = query.construction,
    namespace = scoped and query.namespace,
    opened = scoped and query.opened,
    import_context = query.import_context,
    context_only = query.context_only,
    target = query.target,
    module = query.module,
    namespace_path = query.namespace_path,
    root_kinds = query.root_kinds,
    imports = query.imports,
    preferred = query.preferred or {},
    qualified = query.qualified,
    alternatives = query.alternatives,
    annotation = query.annotation,
    type_reference = query.type_reference,
    language = query.language,
    operator = query.operator,
    access = query.access,
    access_role = query.access_role,
    module_namespace = query.module_namespace,
    receiver_kind = query.receiver_kind,
    invalid_access = query.invalid_access,
    member_sigil = query.member_sigil,
    variable_only = query.variable_only,
    allow_bare = query.allow_bare,
    part = query.part,
    access_context = query.access_context,
    scope = query.scope,
    owner_static = query.owner_static,
  }
end

---Collect definitions for a name, preserving distinct receiver alternatives.
---@param index slp.index
---@param query slp.query
---@param name string
---@param receiver? string
---@param alternatives? boolean
local function definitions(index, query, name, receiver, alternatives)
  local lib = query.library
  if lib and not receiver and query.imports[name] then
    local imported =
      lib:imported(query.imports[name], Context.library_query(query))
    if imported then return imported end
  end
  local tags = index:definitions(name, query.path, receiver, query)
  if
    lib
    and lib.names[name]
    and (not query.module or lib.files[next(query.module)])
  then
    local project_scope, library_scope =
      index:has_members(receiver, query), lib:has_members(receiver, query)
    if
      (library_scope and not project_scope)
      or (#tags == 0 and (library_scope or not project_scope))
    then
      return lib:definitions(name, nil, receiver, Context.library_query(query))
    end
    -- Presentation can show both sources. Keep inference and navigation
    -- on the project binding and avoid extra lookups for those callers.
    if alternatives and tags[1] and (not receiver or library_scope) then
      return tags,
        lib:definitions(name, nil, receiver, Context.library_query(query))
    end
  end
  local extra = query.doc and query.doc.slp_supplement
  if extra and not receiver and #tags == 0 then
    for _, tag in
      ipairs(extra:definitions(name, nil, nil, Context.library_query(query)))
    do
      if tag.interface then tags[#tags + 1] = tag end
    end
  end
  return tags
end
Context.definitions = definitions

---Select the result of a call without changing navigation order or the
---signature shown to the user. Never compete across files or owners.
---@param tags slp.tag[]
---@param call? string
---@param rules table
---@param query slp.query
local function call_result(tags, call, rules, query)
  local first = tags[1]
  if not call or not tags[2] or not first.signature or #call > 4096 then
    return first
  end
  local limit = math.min(#tags, 16)
  ---Collect the receiver type and binding supplied by a declaration.
  ---@param tag slp.tag
  local function candidate(tag)
    return tag.signature
      and tag.path == first.path
      and tag.scope == first.scope
      and tag.name == first.name
      and tag.kind == first.kind
      and tag.language == first.language
  end
  -- Avoid loading parameter rows when all overloads have the same result.
  local distinct
  for i = 2, limit do
    if candidate(tags[i]) and tags[i].typeref ~= first.typeref then
      distinct = true
      break
    end
  end
  if not distinct then return first end

  local arguments = {}
  Locals.parameters(call, function(text)
    local kind = rules.argument_type and rules.argument_type(text)
    arguments[#arguments + 1] = kind
      or Semantics.expression(rules, text)
      or false
  end)
  local best, score = first, -1
  for i = 1, limit do
    local tag = tags[i]
    if candidate(tag) then
      local presented = Access.present(tag, query)
      local size = 0
      Locals.parameters(presented.signature, function() size = size + 1 end)
      local rank = Semantics.call_rank(rules, presented, size, arguments)
      if rank and rank > score then
        best, score = tag, rank
      end
    end
  end
  return best
end

---A project-wide name search can find unrelated, untyped functions in
---other files. Only borrow a return type for an otherwise unbound call.
---Keep the original project declarations for navigation and references.
---@param query slp.query
---@param tag slp.tag
---@param rules table
local function library_result(query, tag, rules)
  local library = query.library
  local bindings = rules.callable_bindings
  if
    not library
    or tag.library
    or not (tag.signature or bindings and bindings[tag.kind])
    or tag.alias
    or tag.typeref
    or tag.scope
    or tag.access == "local"
    or tag.path == query.path
    or query.preferred[tag.path]
    or not library.names[tag.name]
  then
    return
  end
  local result
  local lookup = Context.library_query(query)
  for _, item in ipairs(library:definitions(tag.name, nil, nil, lookup)) do
    if item.signature and not item.scope then
      if not item.typeref or result and result.typeref ~= item.typeref then
        return
      end
      result = item
    end
  end
  return result
end

---Walk a short expression backwards, skipping balanced argument lists. Only
---follow identifiers, calls and member operators, never evaluate source text.
---@param text string
---@param language string
local function expression(text, language)
  local parts = {}
  local rules = Languages.rules_for(language)
  local identifier = rules.receiver_identifier or "[%w_\128-\255]"
  local original = text
  if text:find("(", 1, true) then text = Scanner.call_mask(language, text) end
  for _ = 1, 12 do
    text = text:gsub("%s+$", "")
    local call, indexes
    if rules.subscripts then
      for _ = 1, 12 do
        if text:sub(-1) ~= "]" then break end
        local after = text:reverse():match("^%b][()")
        if not after then return parts, true end
        indexes = indexes or {}
        table.insert(indexes, 1, original:sub(#text - after + 3, #text - 1))
        text = text:sub(1, #text - after + 1):gsub("%s+$", "")
      end
    end
    if text:sub(-1) == ")" then
      local after = text:reverse():match("^%b)(()")
      if not after then return parts, true end
      call = original:sub(#text - after + 2, #text)
      text = text:sub(1, #text - after + 1):gsub("%s+$", "")
    end
    local name = text:reverse():match("^(" .. identifier .. "+)")
    if not name then break end
    local stop = #text - #name
    local sigil = text:sub(stop, stop)
    if Languages.is_sigil(language, sigil) then
      stop = stop - 1
    else
      sigil = nil
    end
    local pos, operator, namespace = Languages.accessor(language, text, stop)
    -- Do not attach an unfinished member access from a preceding statement
    -- when the lookback for a multiline call includes that statement.
    if pos and text:sub(pos + 1, stop):find("\n", 1, true) then
      pos, operator = nil, nil
    end
    table.insert(parts, 1, {
      name = name:reverse(),
      call = call,
      indexes = indexes,
      operator = operator,
      namespace = namespace,
      sigil = sigil,
    })
    if
      not pos
      or namespace
        and rules.attached_namespace
        and text:sub(pos, pos):match("%s")
    then
      break
    end
    text = text:sub(1, pos)
  end
  return parts
end

local resolve

---Follow a captured binding at the point of the assignment, before the
---new value takes effect. Later writes must not change an earlier alias.
---@param index slp.index
---@param query slp.query
---@param tag slp.tag
---@param parts table[]
---@param depth integer
local function assigned(index, query, tag, parts, depth)
  if not parts[1].call and tag.path == query.path and tag.col and query.doc then
    local source =
      Context.at(index, query.doc, tag.line, tag.col - 1, query.library)
    source.flow_budget = query.flow_budget
    local value = resolve(index, source, parts, depth + 1)
    query.qualified, query.target, query.module =
      source.qualified, source.target, source.module
    query.structural = source.structural
    query.alternatives, query.annotation, query.members =
      source.alternatives, source.annotation, source.members
    return value
  end
  return resolve(index, query, parts, depth + 1)
end

---Follow assignments and annotations until a concrete receiver type is known.
---@param index slp.index
---@param query slp.query
---@param tag? slp.tag
---@param depth integer
---@param part? table
---@param parent? table
local function inferred(index, query, tag, depth, part, parent)
  if not tag or depth > 5 then return end
  -- A structural value can grow members in several source files. Its
  -- declaration path is independent of import aliases at the use site.
  local rules = Languages.rules_for(query.language)
  if
    part
    and not part.call
    and tag.signature
    and rules.callable_members
    and rules.callable_members[tag.kind]
  then
    query.qualified = Imports.qualified_name(tag)
    return tag.name
  end
  if rules.member_scope then
    local scope, private = rules.member_scope(tag)
    if scope then
      query.qualified = scope
      if private and tag.path then query.target = { [tag.path] = true } end
      return Index.short_type(scope, query.language)
    end
  end
  -- A constructor pattern can capture the name of an imported module.
  -- Resolve the actual calls just as we would for the inline expression.
  local binding = not tag.library and query.imports[tag.typeref]
  if
    binding
    and query.library
    and query.library:imported(binding, Context.library_query(query))
  then
    local text = tag.declaration
    local rhs = text and #text <= 2048 and text:match("=%s*(.+)")
    if rhs and Languages.constructor(query.language, rhs) == tag.typeref then
      local parts = expression(rhs:gsub("[;%s]+$", ""), query.language)
      if #parts >= 2 and parts[1].name == tag.typeref and parts[2].call then
        return assigned(index, query, tag, parts, depth)
      end
    end
  end
  if
    rules.resolve_annotation
    and (tag.typeref or tag.extra or part and part.call)
  then
    local name =
      rules.resolve_annotation(index, query, tag, part or {}, parent, type_name)
    if name then return name end
  end
  local target = Semantics.receiver_type(rules.receiver_union, tag.typeref)
  local name = type_name(index, query, target or tag.container, tag)
  if name then return name end
  -- A shortened alias loses the sigil distinguishing a variable from a
  -- class. For those languages use the original assignment expression below.
  if tag.alias and tag.alias ~= tag.name and not rules.sigil_variables then
    return assigned(index, query, tag, { { name = tag.alias } }, depth)
  end
  local text = tag.declaration
  if not text or #text > 2048 then return end
  local id = tag.name:gsub("(%W)", "%%%1")
  local annotation = rules.annotation and rules.annotation(text, id, tag)
  if annotation then return type_name(index, query, annotation, tag) end
  local binding_name = "%f" .. (rules.receiver_identifier or "[%w_]") .. id
  local rhs = text:match(binding_name .. "%s*:%s*=%s*(.+)")
    or text:match(binding_name .. "%s*=%s*(.+)")
  local position, operation
  if rules.assignment then
    rhs, position, operation = rules.assignment(text, tag, rhs)
  end
  if not rhs then return end
  rhs = rhs:gsub("[;%s]+$", "")
  local constructor = Languages.constructor(query.language, rhs)
  if constructor then
    name = type_name(index, query, constructor, tag)
    if name then return name end
  end
  local parts = expression(rhs, query.language)
  if #parts > 0 then
    parts[#parts].position, parts[#parts].operation = position, operation
    return assigned(index, query, tag, parts, depth)
  end
end

---Follow each possible value separately so the member chain never borrows
---namespace or target information from the previous branch.
---@param index slp.index
---@param query slp.query
---@param parts table[]
---@param tags slp.tag[]
---@param depth integer
local function alternatives(index, query, parts, tags, depth)
  local choices, seen = {}, {}
  ---Retain a distinct assignment path at a conditional join.
  ---@param name string
  ---@param branch table
  local function add(name, branch)
    local key = branch.qualified or name
    if
      key
      and not seen[key]
      and (
        index:has_members(name)
        or query.library and query.library:has_members(name)
      )
    then
      choices[#choices + 1] =
        { name = name, qualified = branch.qualified, target = branch.target }
      seen[key] = true
    end
  end
  -- Aliases can refer to another ambiguous value. Bound the total work
  -- across that entire lookup, including nested conditionals.
  local budget = query.flow_budget or { left = 16 }
  for _, tag in ipairs(tags) do
    if budget.left == 0 then break end
    budget.left = budget.left - 1
    local branch = setmetatable({ flow_budget = budget }, { __index = query })
    add(resolve(index, branch, parts, depth, tag), branch)
    for _, other in ipairs(branch.alternatives or {}) do
      add(other.name, other)
    end
  end
  local first = table.remove(choices, 1)
  if first then
    query.qualified, query.target = first.qualified, first.target
    if #choices > 0 then query.alternatives = choices end
    return first.name
  end
end

---Walk an expression chain and carry the result of each access or call
---forward.
---@param index slp.index
---@param query slp.query
---@param parts table[]
---@param depth integer
---@param selected? slp.tag
resolve = function(index, query, parts, depth, selected)
  local rules = Languages.rules_for(query.language)
  local receiver, start = nil, 1
  local variables = rules.sigil_variables
  local root = parts[1]
  if variables and root and root.sigil then
    -- A variable has its own namespace. Resolve it before considering
    -- imports, type names or declarations in unrelated files.
    local name = root.name
    if variables.implicit and variables.implicit[name] then
      if
        query.owner
        and query.scope
        and not Access.static(query.owner, rules)
      then
        receiver = type_name(index, query, query.scope)
          or Index.short_type(query.scope, query.language)
      end
    else
      local tag = selected or query.visible[name]
      if not selected then
        local writes = query.branches and query.branches[name]
        if not tag and not (variables.local_only and query.owner) then
          local file = Locals.current(index.files[query.path], query.doc)
          writes = Locals.file_writes(file, name, query.line, query.col)
          tag = writes and writes[1]
        end
        if writes and #writes > 1 then
          local choice = alternatives(index, query, parts, writes, depth)
          if not choice then query.invalid_access = true end
          return choice
        end
      end
      receiver = inferred(index, query, tag, depth, root)
    end
    if not receiver then
      query.invalid_access = true
      return
    end
    start = 2
  end
  -- A qualified type is a single receiver. Do not resolve each namespace
  -- component separately and accidentally bind the last one to a short name.
  if rules.qualify and parts[1] and not parts[1].sigil then
    local spelling = (parts[1].operator or "") .. parts[1].name
    local last = 1
    while parts[last + 1] and parts[last + 1].namespace do
      last = last + 1
      spelling = spelling .. parts[last].operator .. parts[last].name
    end
    if last > 1 or parts[1].namespace then
      receiver = type_name(index, query, spelling)
      if not receiver then
        query.invalid_access = true
        return parts[last].name
      end
      start = last + 1
    end
  end
  for i = start, #parts do
    local part = parts[i]
    local name = part.name
    local binding = i == 1 and query.imports[name]
    local role = i == 1 and rules.receivers and rules.receivers[name]
    local local_tag = i == 1
      and not variables
      and (selected or query.visible[name])
    if variables and variables.implicit and variables.implicit[name] then
      role = nil
    end
    if i == 1 and not selected and local_tag and query.branches then
      local writes = query.branches[name]
      if writes and #writes > 1 then
        return alternatives(index, query, parts, writes, depth) or name
      end
    end
    if role and query.scope and not local_tag then
      local scope = query.scope
      if role == "base" then
        for parent in
          pairs(index.bases[Index.short_type(scope, query.language)] or {})
        do
          if
            parent.path == query.path
            and (
                parent.scope and parent.scope .. "." .. parent.name
                or parent.name
              )
              == scope
          then
            scope = parent.inherits:match("^[^,]+")
            break
          end
        end
      end
      receiver = type_name(index, query, scope)
        or Index.short_type(scope, query.language)
    elseif binding and not binding.name and next(binding.paths) then
      query.module = binding.paths
      receiver = name
    else
      local tag, factory_type
      if binding and query.library then
        local imported =
          query.library:imported(binding, Context.library_query(query))
        if imported then
          tag = call_result(imported, part.call, rules, query)
          local_tag = nil
        end
      end
      if part.call and not local_tag and not binding then
        local symbol, kind = Semantics.factory(rules, name, part.call, receiver)
        if not symbol and rules.call_symbol then
          symbol, kind = rules.call_symbol(name, part.call, receiver)
        end
        if symbol and kind then
          for _, candidate in
            ipairs(index:definitions(symbol, query.path, nil, query))
          do
            if candidate.kind == kind then
              tag = candidate
              break
            end
          end
        else
          factory_type = symbol
        end
      end
      if
        not tag
        and not local_tag
        and not (variables and i == 1 and not part.call)
        and (receiver or part.call or not index:has_members(name))
      then
        local lookup = query
        if receiver and part.operator then
          lookup = setmetatable(
            { member_sigil = part.sigil },
            { __index = query }
          )
          if part.namespace then
            local scope = query.qualified or receiver
            if
              index.namespaces[scope]
              or query.library and query.library.namespaces[scope]
            then
              lookup.namespace_path = scope
            end
          end
          Access.bind(index, lookup, parts[i - 1], part.operator, receiver)
        end
        local tags = definitions(index, lookup, name, receiver)
        -- An invalid separator must not turn a missing child into an
        -- unrelated global with the same short name later in the chain.
        local strict = lookup.access and lookup.access.strict
          or lookup.access_role
            and not factory_type
            and not rules.member_scope
        if lookup.invalid_access or strict and not tags[1] then
          query.invalid_access = true
          return name
        end
        tag = call_result(tags, part.call, rules, lookup)
        if
          i == 1
          and not part.call
          and not binding
          and #tags > 1
          and tag.kind == "variable"
          and tag.path == query.path
        then
          return alternatives(index, query, parts, tags, depth) or name
        end
      end
      -- A fluent method may promise the dynamic receiver type. Preserve the
      -- exact module and namespace selected before looking up that method.
      if
        not (
          receiver
          and tag
          and rules.dynamic_returns
          and rules.dynamic_returns[tag.typeref]
        )
      then
        local module, parent = query.module, query.qualified or receiver
        query.module, query.target, query.qualified, query.alternatives =
          nil, nil, nil, nil
        local annotation = query.annotation
        query.annotation, query.members, query.structural = nil, nil, nil
        local typed = factory_type and type_name(index, query, factory_type)
          or inferred(index, query, local_tag or tag, depth, part, annotation)
        if
          not typed
          and i == 1
          and part.call
          and tag
          and not binding
          and not local_tag
        then
          local result = library_result(query, tag, rules)
          if result then
            typed = inferred(index, query, result, depth, part, annotation)
          end
        end
        if rules.project_type and (part.indexes or part.operation) then
          typed = rules.project_type(index, query, part, type_name) or typed
        end
        if
          not typed
          and not tag
          and parent
          and not part.call
          and rules.member_scope
        then
          -- The intermediate object may be external, with only its child
          -- assignments available to the project scanner.
          query.qualified = rules.member_scope(nil, parent, name)
          if query.qualified then
            typed = Index.short_type(query.qualified, query.language)
          end
        end
        if not typed and (not local_tag or binding) then
          typed = type_name(index, query, module and tag and tag.name or name)
        end
        -- The module owns its exported name. A qualified child may be
        -- extended elsewhere, so do not pin it to the import's file.
        if
          module
          and typed
          and tag
          and tag.name == typed
          and (not query.qualified or query.qualified == typed)
        then
          query.target = module
        end
        receiver = typed or name
      end
    end
  end
  return receiver
end

---Infer the type visible for a name at this lookup site.
---@param index slp.index
---@param query slp.query
---@param name string
---@param receiver? string
function Context.type_of(index, query, name, receiver)
  local tag = not receiver and query.visible[name]
    or definitions(index, query, name, receiver)[1]
  query.module, query.target, query.qualified = nil, nil, nil
  return inferred(index, query, tag, 0) or type_name(index, query, name)
end

---Display inferred types without changing a shared tag or persisting a
---guess that may depend on this document's imports and library catalog.
---@param index slp.index
---@param query slp.query
---@param tag slp.tag
function Context.typed(index, query, tag)
  if
    tag.typeref
    or tag.library
    or not tag.declaration
    or tag.kind ~= "variable"
      and tag.kind ~= "local"
      and tag.kind ~= "constant"
  then
    return tag
  end
  local lookup = setmetatable({}, { __index = query })
  local name = inferred(index, lookup, tag, 0)
  if
    name
    and (
      index:has_members(name)
      or query.library and query.library:has_members(name)
    )
  then
    return setmetatable(
      { typeref = lookup.qualified or name },
      { __index = tag }
    )
  end
  return tag
end

---Resolve the expression before the active member operator.
---@param index slp.index
---@param doc core.doc
---@param line integer
---@param start? integer
---@param library? slp.index
---@param query? slp.query
---@param qualifier? string
function Context.receiver(index, doc, line, start, library, query, qualifier)
  local left = qualifier
    or doc.lines[line]:sub(math.max(1, start - 512), start - 1)
  query = query or Context.at(index, doc, line, start, library)
  local rules = Languages.rules_for(query.language)
  local sigil = left:sub(-1)
  if Languages.is_sigil(query.language, sigil) then
    query.member_sigil = sigil
    left = left:sub(1, -2)
  end
  local pos, operator, is_namespace = Languages.accessor(query.language, left)
  -- Import paths start at the root even before the first separator. An
  -- alias declared earlier in the file cannot rewrite an import path.
  local prefix = pos and left:sub(1, pos) or left
  if rules.import_context and rules.import_context(prefix) then
    query.import_context = true
    query.namespace, query.imports = nil, {}
  end
  if not pos then
    if not query.member_sigil and not query.import_context then
      query.allow_bare = rules.allow_bare
    end
    -- A free identifier and a variable may share their indexed spelling.
    -- Keep local bindings from masking a bare call, even on an unsaved line.
    if rules.sigil_variables then
      query.variable_only = query.member_sigil ~= nil
      if query.variable_only then
        query.imports = {}
      else
        query.variables = nil
        for name, tag in pairs(query.visible) do
          if Access.variable_kind(tag.kind) then query.visible[name] = nil end
        end
      end
    end
    return
  end
  if rules.receiver_annotation then
    local text = rules.receiver_annotation(prefix, query, start - #left + pos)
    if text then
      local tag = {
        name = text,
        typeref = text,
        path = query.path,
        line = line,
        col = pos,
        language = query.language,
      }
      local receiver = inferred(index, query, tag, 0)
      if receiver then
        return Access.bind(index, query, tag, operator, receiver)
      end
    end
  end
  if rules.receiver_expression then
    local replacement = rules.receiver_expression(prefix, operator)
    if replacement == false then
      query.invalid_access = true
      return ""
    end
    prefix = replacement or prefix
  end
  if is_namespace and rules.attached_namespace and prefix:match("%s$") then
    prefix = ""
  end
  local parts, incomplete = expression(prefix, query.language)
  if incomplete and line > 1 and Languages.has_rules(query.language) then
    local col = start - #left + pos
    local previous = Scanner.prefix(
      Languages.rules(query.language),
      doc,
      line,
      col,
      false,
      true
    )
    if previous then parts = expression(previous:sub(-4096), query.language) end
  end
  local access = rules.accessors and rules.accessors[operator]
  if
    rules.accessors
    and not Access.qualify(index, query, parts, operator, rules.accessors)
  then
    query.invalid_access = true
    return parts[1] and parts[1].name or ""
  end
  if
    is_namespace
    and #parts == 0
    and (
      rules.qualify
      or access and access.root_kinds
      or index:has_namespaces()
      or library and library:has_namespaces()
    )
  then
    query.namespace_path = ""
    return Access.bind(index, query, nil, operator, "")
  end
  if #parts == 0 then return end
  local last = parts[#parts]
  if
    not parts[1].sigil
    and (not query.visible[parts[1].name] or rules.qualify)
    and (is_namespace or #parts > 1 or parts[1].namespace)
  then
    local names = {}
    for _, part in ipairs(parts) do
      if part.call or part.operator and not part.namespace then break end
      names[#names + 1] = part.name
    end
    if #names == #parts then
      local spelling = table.concat(
        names,
        rules.attached_namespace and parts[2] and parts[2].operator or "."
      )
      if parts[1].operator then spelling = parts[1].operator .. spelling end
      local name, full, paths = index:resolve_type(
        spelling,
        query.imports,
        query.namespace,
        query.opened,
        rules.qualify
      )
      if
        full
        and is_namespace
        and (index.namespaces[full] or library and library.namespaces[full])
      then
        query.namespace_path = full
        return Access.bind(index, query, last, operator, name)
      elseif rules.qualify and is_namespace then
        query.invalid_access = true
        return name
      elseif
        full and (rules.qualify or #parts > 1 and full:find(".", 1, true))
      then
        query.qualified, query.target = full, paths
        return Access.bind(index, query, last, operator, name)
      end
    end
  end
  local receiver = resolve(index, query, parts, 0)
  return Access.bind(index, query, last, operator, receiver)
end

local symbol_separators = " \t\r\n()[]{}<>;,\"'=:"

---Find the byte range around the caret between configured separators.
---@param text string
---@param col integer
---@param separators string
local function bounds(text, col, separators)
  local start, stop = col, col
  while
    start > 1 and not separators:find(text:sub(start - 1, start - 1), 1, true)
  do
    start = start - 1
  end
  while stop <= #text and not separators:find(text:sub(stop, stop), 1, true) do
    stop = stop + 1
  end
  return start, stop
end

---The completion list already knows the eligible spellings. Checking the
---document suffix must never load every declaration of a one-letter name.
---@param doc core.doc
---@param line integer
---@param col integer
---@param start integer
---@param items table
function Context.completion_word(doc, line, col, start, items)
  local text = doc.lines[line]
  for _, separators in ipairs {
    symbol_separators,
    doc:get_non_word_chars(true),
  } do
    local first, last = bounds(text, col, separators)
    if first == start then
      local word = text:sub(first, last - 1)
      if items[word] then return word, last end
    end
  end
end

---Reuse the masked prefix when multiple patterns describe the same
---completion site. A qualified value set can override a generic one.
---@param rules table
---@param doc core.doc
---@param line integer
---@param col integer
---@param values table
function Context.value(rules, doc, line, col, values)
  if rules.value_context then
    return rules.value_context(doc, line, col, values)
  end
  if not rules.value_contexts then return end
  local prefixes = {}
  for _, spec in ipairs(rules.value_contexts) do
    local mode = spec.quoted or false
    if prefixes[mode] == nil then
      prefixes[mode] = Scanner.prefix(rules, doc, line, col, mode) or false
    end
    local scope, text = nil, prefixes[mode]
    if text and spec.scope then
      scope, text = text:match(spec.scope)
    end
    local name = text and text:match(spec.pattern)
    if name then
      if spec.lower then
        name, scope = name:lower(), scope and scope:lower()
      end
      if scope and values[scope .. "." .. name] then
        return scope .. "." .. name
      end
      if values[name] then return name end
    end
  end
end

---Return the replacement span, candidate kind and options for a contextual
---phrase.
---@param doc core.doc
---@param line integer
---@param col integer
---@param library? slp.index
function Context.phrase(doc, line, col, library)
  local language = Languages.detect(doc)
  if not Languages.has_rules(language) then return end
  local rules = Languages.rules(language)
  local text = doc.lines[line]
  if #text >= 4096 then return end
  if rules.word_range then
    local first, last, kind, groups =
      rules.word_range(text, col, doc, line, rules)
    if first == false then return end
    if first then return first, last, kind, groups end
  end
  if rules.contexts then
    for _, spec in ipairs(rules.contexts) do
      local offset = 1
      while offset <= col do
        local start, stop, first, last = text:find(spec.pattern, offset)
        if not first or first > col then break end
        if col <= last then
          local prefix = Scanner.prefix(
            rules,
            doc,
            line,
            start,
            false,
            spec.keep_literals and "closed"
          )
          if prefix then
            if not spec.accept then return first, last, spec.kind end
            local accepted, groups = spec.accept(
              prefix,
              text:sub(first, last - 1),
              text:sub(last),
              text:sub(start, first - 1),
              library
            )
            if accepted then return first, last, spec.kind, groups end
          end
          break
        end
        if stop < offset then break end
        offset = stop + 1
      end
    end
  end
end

---Try a punctuation-bearing name (e.g. Lisp, CSS or Ruby) when the editor
---doesn't recognize it, but only if SLP actually indexed that spelling.
---@param index slp.index
---@param doc core.doc
---@param line? integer
---@param col? integer
---@param library? slp.index
function Context.symbol(index, doc, line, col, library)
  local selected
  if not line then
    local last, stop
    line, col, last, stop = doc:get_selection(true)
    if line == last and col ~= stop then selected = stop end
  end
  local text = doc.lines[line]
  -- Hover, navigation and explicit selections share the same comment check.
  local rules = Languages.rules_for(Languages.detect(doc))
  local raw, offset = Scanner.comment_at(rules, doc, line, math.min(col, #text))
  if raw then
    local allowed, first, last =
      Documentation.type_at(rules.comment_types, raw, offset)
    if not allowed then return end
    -- A public type annotation may name a differently spelled binding.
    if first and last then
      local full = raw:sub(first, last - 1)
      local binding, paths = index:annotated_type(full)
      if not binding and library then
        binding, paths = library:annotated_type(full)
      end
      if binding then
        first, last = col - offset + first, col - offset + last
        local query = Context.at(index, doc, line, last, library)
        query.target, query.visible, query.type_reference = paths, {}, full
        return binding, first, last, nil, nil, query
      end
    end
  end
  local first, last, phrase, groups
  if selected then
    first, last = col, selected
  else
    first, last, phrase, groups = Context.phrase(doc, line, col, library)
  end
  if not first then
    first, last = bounds(text, col, symbol_separators)
  end
  local name = text:sub(first, last - 1)
  if
    not selected
    and not groups
    and not index.names[name]
    and not (library and library.names[name])
  then
    -- An include path or dotted module name can span several editor words.
    local file = index.files[doc.abs_filename or doc.slp_source or doc]
    if file and file.reader and name ~= "" then
      local ref = file.reader:reference_at(file, line, name)
      if ref then return name, first, last, nil, ref end
    elseif file and name ~= "" then
      for _, ref in ipairs(file.references) do
        if ref.kind ~= "call" and ref.line == line and ref.name == name then
          return name, first, last, nil, ref
        end
      end
    end
    first, last = bounds(text, col, doc:get_non_word_chars(true))
    name = text:sub(first, last - 1)
  end
  if name == "" then return end
  local query = Context.at(index, doc, line, last, library)
  -- A qualifier on a definition identifies the owning scope. Applying the
  -- rules for a call here would hide instance methods defined out of line.
  local owner = query.owner
  if
    owner
    and owner.scope
    and owner.line == line
    and owner.col == first
    and owner.name == name
  then
    local _, operator = Languages.accessor(query.language, text, first - 1)
    if operator then
      query.declarator, query.operator = owner, operator
      query.receiver = Index.short_type(owner.scope, query.language)
      query.qualified = owner.scope
      return name, first, last, query.receiver, nil, query
    end
  end
  query.phrase, query.groups = phrase, groups
  if
    not phrase
    and (not selected or Languages.accessor(query.language, text, first - 1))
  then
    query.receiver = Context.receiver(index, doc, line, first, library, query)
  elseif selected and not phrase then
    query.allow_bare = rules.allow_bare
  end
  return name, first, last, query.receiver, nil, query
end

---Track the innermost open call, ignoring quoted strings and commas inside
---nested calls/collections. Bound the lookback even for minified files.
---@param index slp.index
---@param doc core.doc
---@param library? slp.index
---@param separator? string
function Context.call(index, doc, library, separator)
  local language = Languages.detect(doc)
  local rules = Languages.rules_for(language)
  local spec = rules.construction
  local line, col = doc:get_selection()
  local stack = {}
  for n = math.max(1, line - 12), line do
    local text = doc.lines[n]
    local stop = n == line and col - 1 or #text
    local quote, escaped
    for i = math.max(1, stop - 1023), stop do
      local ch = text:sub(i, i)
      local parent = stack[#stack]
      if separator and parent and not quote and parent.opener == "(" then
        if ch == separator and parent.word then
          parent.used[parent.word] = true
          parent.keyword = parent.word
          parent.value = true
        elseif ch == "," then
          if not parent.keyword then
            parent.positional = (parent.positional or 0) + 1
          end
          parent.value, parent.word, parent.keyword = nil, nil, nil
        elseif not parent.value and ch:find("[%w_]") then
          parent.word = (parent.word or "") .. ch
        elseif ch:find("%S") then
          parent.value, parent.word = true, nil
        end
      end
      if escaped then
        escaped = false
      elseif quote then
        if ch == "\\" then
          escaped = true
        elseif ch == quote then
          quote = nil
        end
      elseif ch == "'" or ch == '"' or ch:byte() == 96 then
        quote = ch
      elseif ch == "(" or ch == "[" or ch == "{" then
        stack[#stack + 1] = {
          opener = ch,
          line = n,
          col = i,
          argument = 1,
          used = separator and {},
        }
      elseif ch == ")" or ch == "]" or ch == "}" then
        if #stack > 0 then table.remove(stack) end
      elseif ch == "," and #stack > 0 then
        stack[#stack].argument = stack[#stack].argument + 1
      end
    end
  end
  for i = #stack, 1, -1 do
    local call = stack[i]
    local text = doc.lines[call.line]
    local offset, argument
    if spec and spec.call then
      local before = text:sub(math.max(1, call.col - 512), call.col - 1)
      local after = call.line == line and text:sub(call.col + 1, col - 1) or ""
      offset, argument = spec.call(before, after, call.opener, index, library)
    end
    if call.opener == "(" or offset then
      local start = call.col + (offset or 0)
      while start > 1 and text:sub(start - 1, start - 1):match("%s") do
        start = start - 1
      end
      if spec and rules.generics and text:sub(start - 1, start - 1) == ">" then
        local after = text
          :sub(math.max(1, start - 512), start - 1)
          :reverse()
          :match("^%b><()")
        if after then start = start - after + 1 end
      end
      local name, _, _, receiver, _, query =
        Context.symbol(index, doc, call.line, start, library)
      if
        name
        and query
        and (
          index.names[name]
          or (spec and spec.member_call == name and receiver)
          or (library and library.names[name])
          or (doc.slp_supplement and doc.slp_supplement.names[name])
          or query.imports[name]
          or query.visible[name] and query.visible[name].signature
        )
      then
        if separator and i == #stack and not call.value then
          query.supplied, query.positional = call.used, call.positional or 0
        end
        query.invocation = spec
        query.constructing = offset ~= nil
          or spec
            and Construction.site(language, rules, doc, call.line, start) ~= nil
        query.keyword = call.keyword
        return name, receiver, argument or call.argument, query
      end
      if separator then break end
    end
  end
end

---Find the byte column of the identifier in a source line.
---@param text string
---@param name string
function Context.column(text, name)
  local start, first = 1, nil
  while true do
    local pos, stop = text:find(name, start, true)
    if not pos then return first or text:find("%S") or 1 end
    first = first or pos
    if
      (pos == 1 or not text:sub(pos - 1, pos - 1):find("[%w_\128-\255]"))
      and not text:sub(stop + 1, stop + 1):find("[%w_\128-\255]")
    then
      return pos
    end
    start = stop + 1
  end
end

return Context
