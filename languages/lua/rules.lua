---Scan Lua tables, module exports and lexical bindings with LuaLS annotations.

local Access = require "plugins.slp.analysis.access"
local Resolve = require "plugins.slp.languages.lua.resolve"
local Types = require "plugins.slp.languages.lua.types"
local Doc = require "plugins.slp.languages.lua.annotations"
local Imports = require "plugins.slp.analysis.imports"

local comments = require "plugins.slp.languages.lua.comments"

---Offer a table initializer as the target of a class or enum annotation.
---@param tag slp.tag
---@param add function
local function table_name(tag, add)
  if
    tag.declaration
    and tag.declaration:find("=%s*{")
    and not tag.signature
  then
    add(tag.name, tag.kind)
  end
end

comments.tags.class.target = table_name
comments.tags.enum.target = table_name

---Offer fields belonging to the table after a field annotation.
---@param tag slp.tag
---@param add function
---@param tags slp.tag[]
comments.tags.field.target = function(tag, add, tags)
  if tag.signature then return end
  for _, field in ipairs(tags) do
    if field.scope == tag.name and field.kind == "field" then
      add(field.name, "field", field.typeref)
    end
  end
end

local rules = {
  file_paths = {
    {
      "%f[%w_]dofile%s*%(?%s*",
      "%f[%w_]loadfile%s*%(?%s*",
      exclude = "[.:]$",
      trailing = "%)%s*$",
    },
    {
      "%f[%w_]require%s*%(?%s*",
      exclude = "[.:]$",
      trailing = "%)%s*$",
      modules = Imports.module_paths(".", ".lua"),
    },
  },
  import_search = require("plugins.slp.languages.lua.search") {
    "?.lua",
    "?/init.lua",
  },
  loops = {
    ["for"] = { separators = { ["in"] = true, ["="] = true }, body = "do" },
  },
  name = "Lua symbols",
  embeddings = {
    {
      open = "%-%-%[(=*)%[",
      ---Derive the embedded language and closing pattern from the opening
      ---delimiter.
      ---@param equals string
      resolve = function(equals) return nil, "%]" .. equals .. "%]" end,
    },
    { open = "%-%-", close = "\n" },
    {
      open = "%f[%w_]ffi%s*%.%s*cdef%s*%(?%s*%[(=*)%[",
      ---Derive the embedded language and closing pattern from the opening
      ---delimiter.
      ---@param equals string
      resolve = function(equals) return "C", "%]" .. equals .. "%]" end,
    },
    {
      open = "%f[%w_]ffi%s*%.%s*cdef%s*%(?%s*(['\"])",
      ---Derive the embedded language and closing pattern from the opening
      ---delimiter.
      ---@param quote string
      resolve = function(quote) return "C", quote end,
      escape = "\\",
    },
    {
      open = "%[(=*)%[",
      ---Derive the embedded language and closing pattern from the opening
      ---delimiter.
      ---@param equals string
      resolve = function(equals) return nil, "%]" .. equals .. "%]" end,
    },
    { open = '"', close = '"', escape = "\\" },
    { open = "'", close = "'", escape = "\\" },
  },
  comment_types = Types.at,
  doc_comments = comments,
  resolve_annotation = Resolve.annotation,
  project_type = Resolve.project,
  assignment = Resolve.assignment,
  completion_site = Resolve.completion_site,
  overloads = Doc.overloads,
  file_access = { package = true },
  subscripts = true,
  revision = 1,
  imports = {
    ["local"] = Imports.require_call,
    require = Imports.require_call,
    name = Imports.require_call,
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    ["return"] = function(text, add)
      local spec = text:match("^%s*return%s+require%s*%(?%s*['\"]([^'\"]+)")
      if spec then add(spec, nil, nil, nil, true) end
    end,
  },
  patterns = {
    { pattern = "%-%-%[==%[@as%s+.-%]==%]", type = "annotation" },
    { pattern = "%-%-%[=%[@as%s+.-%]=%]", type = "annotation" },
    { pattern = "%-%-%[%[@as%s+.-%]%]", type = "annotation" },
    { pattern = { "%-%-%[==%[", "%]==%]" }, type = "comment" },
    { pattern = { "%-%-%[=%[", "%]=%]" }, type = "comment" },
    { pattern = { "%-%-%[%[", "%]%]" }, type = "comment" },
    { pattern = "%-%-%-%s*[@|].*", type = "annotation" },
    { pattern = "%-%-.*", type = "comment" },
    { pattern = { "%[==%[", "%]==%]" }, type = "literal" },
    { pattern = { "%[=%[", "%]=%]" }, type = "literal" },
    { pattern = { "%[%[", "%]%]" }, type = "literal" },
    { pattern = { '"', '"', "\\" }, type = "literal" },
    { pattern = { "'", "'", "\\" }, type = "literal" },
    { pattern = "[%a_][%w_]*", type = "name" },
    { pattern = "%s+", type = "space" },
    { pattern = "[(){}%[%].:=,;]", type = "punct" },
  },
  symbols = {
    ["local"] = "local",
    ["function"] = "function",
    ["if"] = "open",
    ["do"] = "open",
    ["repeat"] = "open",
    ["end"] = "close",
    ["until"] = "close",
    ["else"] = "branch",
    ["elseif"] = "branch",
    ["return"] = "return",
  },
}

---A table key needs its owner even inside a method of that table. Functions
---exported through the global environment are also visible by name.
---@param tag slp.tag
---@param query slp.query
---@param binding? slp.binding|false
function rules.allow_bare(tag, query, binding)
  if
    tag.access == "local"
    and query.line
    and query.col
    and tag.path == query.path
  then
    return tag.line < query.line
      or tag.line == query.line and (tag.col or 1) <= query.col
  end
  if tag.scope == "_G" or tag.scope == "_ENV" then return true end
  -- A qualified annotation or nested table also has a short index key.
  if
    tag.scope
    and (
      tag.kind == "enum"
      or tag.kind == "module"
      or tag.kind == "class"
      or tag.kind == "type"
      or tag.kind == "function" and tag.scope_kind == "module"
    )
  then
    return Access.at_declaration(tag, query)
  end
  return Access.explicit_members(tag, query, binding)
end

---A record constructor can bind a key and read a local of the same name.
---@param lines string[]
---@param line integer
---@param col integer
---@param name string
function rules.reference_filter(lines, line, col, name)
  local text = lines[line]
  if not text:find("^%s*=[^=]", col + #name) then return end
  local before = text:sub(1, col - 1)
  if not before:find("%S") then before = lines[line - 1] or "" end
  if before:match("[{,]%s*$") then return false end
end

---Check the annotation metadata for a module marked as a meta file.
---@param tag slp.tag
local function meta(tag)
  return tag.extra and tag.extra.annotation and tag.extra.annotation.meta
end

---Compute module search paths for a require expression.
---@param index slp.index
---@param spec string
---@param paths table
function rules.module_paths(index, spec, paths)
  local named = {}
  if spec ~= "_" then
    for tag in pairs(index.types[spec] or {}) do
      if meta(tag) then named[tag.path] = true end
    end
  end
  if next(named) then return named end
  for path in pairs(paths) do
    local file = index.files[path]
    for _, mod in ipairs(file.reader and file.modules or file.tags) do
      if meta(mod) then
        paths[path] = nil
        break
      end
    end
  end
  return paths
end

---Find the source position associated with a module name.
---@param tag slp.tag
function rules.source_location(tag)
  local data = tag.extra and tag.extra.annotation
  local text = data and data.source
  if not text then return end
  local path, line, col = text:match("^(.-):(%d+):(%d+)$")
  if not path then
    path, line = text:match("^(.-):(%d+)$")
  end
  path = path or text
  if path:find("^file:///") then
    path = path:sub(8):gsub(
      "%%(%x%x)",
      function(bytes) return string.char(tonumber(bytes, 16)) end
    )
    if path:match("^/%a:/") then path = path:sub(2) end
  end
  if path:find("://", 1, true) or path:find("%c") then return end
  return path:gsub("[/\\]", PATHSEP), tonumber(line) or 1, tonumber(col) or 1
end

---Parentheses can close after an inline assertion. Confirm the delimiter
---with the native tokenizer before interpreting source text as a type.
---@param prefix string
---@param query slp.query
---@param stop integer
function rules.receiver_annotation(prefix, query, stop)
  if not prefix:find("@as", 1, true) then return end
  local first, body = prefix:match("()%-%-%[=*%[@as%s+(.+)%]=*%]%s*%)*%s*$")
  if not first then return end
  local Scanner = require "plugins.slp.scanners.scanner"
  local raw =
    Scanner.comment_at(rules, query.doc, query.line, stop - #prefix + first)
  local value = raw and Types.read(body)
  return value and value.text
end

---Build a qualified Lua member name from its enclosing scope.
---@param s slp.scanner
---@param name slp.token
local function qualified(s, name)
  local parts, operator = {}
  while
    (s:peek().text == "." or s:peek().text == ":")
    and s:peek(2).role == "name"
  do
    parts[#parts + 1] = name.text
    operator = s:take().text
    name = s:take()
  end
  return name, #parts > 0 and table.concat(parts, ".") or nil, operator
end

---A wrapper may take an options literal and return the initialized object.
---Only treat that literal as part of an annotated class when its first
---named field also appears in the class contract.
---@param s slp.scanner
---@param fields table
local function class_initializer(s, fields)
  if s:peek().text ~= "=" then return end
  if s:peek(2).text == "{" then return true end
  if s:peek(2).role ~= "name" then return end
  local i = 3
  while
    i < 24
    and (s:peek(i).text == "." or s:peek(i).text == ":")
    and s:peek(i + 1).role == "name"
  do
    i = i + 2
  end
  if s:peek(i).text == "(" then i = i + 1 end
  return s:peek(i).text == "{"
    and fields[s:peek(i + 1).text]
    and s:peek(i + 2).text == "="
end

---Extract Lua declarations, references and documentation from the token
---stream.
---@param s slp.scanner
function rules.extract(s)
  local doc = {}
  local tables, functions, pending = {}, {}
  local declared, exact = {}, {}
  local bindings = {}
  local assigned
  ---Link a class annotation to its declared table.
  ---@param tag slp.tag
  ---@param scope? string
  local function declare_class(tag, scope)
    local fields = Doc.class(doc, s, tag, scope)
    if doc.info.exact then exact[scope] = fields end
    if not s.func and doc.fields and class_initializer(s, fields) then
      declared[scope], pending = fields, scope
    end
  end
  ---Record a name at its declaration site in the current scope.
  ---@param name slp.token
  ---@param kind string
  ---@param position? integer
  local function binding(name, kind, position)
    local tag = s:emit(name, doc.class and "class" or kind)
    if #s.blocks == 0 then bindings[name.text] = true end
    assigned = tag
    if doc.class then
      declare_class(tag, name.text)
    else
      Doc.bind(doc, s, tag, position or 1)
    end
  end
  ---The shared scanner captures multiline calls at the equals sign, which
  ---follows the last name. Every slot needs that same expression.
  ---@param names table
  ---@param kind string
  local function bind_list(names, kind)
    local tags = {}
    for position, name in ipairs(names) do
      binding(name, kind, position)
      tags[position] = assigned
    end
    for i = 1, #tags - 1 do
      if tags[i].line == assigned.line then
        tags[i].declaration = assigned.declaration
      end
    end
  end
  ---Extract a function or method with its owner and access operator.
  ---@param name slp.token
  ---@param scope? string
  ---@param operator? string
  ---@param private? boolean
  local function callable(name, scope, operator, private)
    local tag = s:emit(name, scope and "method" or "function", scope)
    tag.operator = operator
    if operator == ":" then
      tag.receiver, tag.implicit = "self", true
    end
    if private then tag.access = "local" end
    if not scope and not s.func then functions[name.text] = tag end
    s:signature(tag)
    Doc.callable(doc, s, tag)
    s:open(tag)
  end
  while s:peek() ~= s.eof do
    local t = s:take()
    if doc.line and t.line > doc.line + 1 then
      -- LuaLS permits prose on the lines between @class and @field.
      for line = doc.line + 1, t.line - 1 do
        if not s.comments[line] or not s.lines[line]:find("^%s*%-%-%-") then
          Doc.finish(doc, s)
          doc = {}
          break
        end
      end
    end
    if doc.alias and t.role ~= "annotation" then
      Doc.finish(doc, s)
      doc = {}
    end
    if t.role == "annotation" then
      if t.text:find("^%-%-%[") then
        if
          assigned
          and assigned.line == t.line
          and (s:peek().line ~= t.line or s:peek().text == ";")
        then
          local body = t.text:match("^%-%-%[=*%[@as%s+(.+)%]=*%]$")
          local value = Types.read(body)
          if value then assigned.typeref = value.text end
        end
      elseif s.comments[t.line] then
        doc = Doc.consume(doc, s, t)
      end
    elseif t.role == "return" and not s.func and #s.blocks == 0 then
      pending = s.rules.exports.inline[s:peek().text]
    elseif t.text == "{" then
      tables[#tables + 1] = pending or false
      pending = nil
    elseif t.text == "}" then
      local scope = table.remove(tables)
      if scope then declared[scope] = nil end
    elseif
      t.role == "local"
      and s:peek().role == "function"
      and s:peek(2).role == "name"
    then
      s:take()
      callable(s:take(), nil, nil, true)
    elseif t.role == "local" and s:peek().role == "name" then
      local name = s:take()
      if s:peek().text == "," then
        local names = { name }
        while s:peek().text == "," and s:peek(2).role == "name" do
          s:take()
          names[#names + 1] = s:take()
        end
        bind_list(names, "local")
      elseif s:peek().text == "=" and s:peek(2).role == "function" then
        s:take()
        s:take()
        callable(name, nil, nil, true)
      else
        if not s.func and s:peek().text == "=" and s:peek(2).text == "{" then
          pending = name.text
        end
        binding(name, "local")
      end
    elseif t.role == "function" then
      if s:peek().role == "name" then
        callable(qualified(s, s:take()))
      else
        local anonymous = {}
        s:signature(anonymous)
        s:open(nil, true)
        for _, param in ipairs(s.params[anonymous] or {}) do
          s:emit(param, "parameter")
        end
      end
    elseif t.role == "name" then
      local name, scope, operator = qualified(s, t)
      local owner = scope and s:instance_scope(scope)
      if owner then scope = owner end
      local known
      if not scope and not s.func and s:peek().text == "=" then
        scope = tables[#tables]
        known = declared[scope] and declared[scope][name.text]
      end
      if s:peek().text == "=" and s:peek(2).role == "function" then
        s:take()
        s:take()
        callable(name, scope, operator)
      elseif
        scope
        and (not s.func or owner)
        and s:peek().text == "="
        and s:peek(2).text ~= "="
      then
        if exact[scope] then known = exact[scope][name.text] end
        local field = known or s:emit(name, "field", scope)
        if exact[scope] and not known then
          if tables[#tables] == scope then
            exact[scope][name.text] = field
          else
            field.extra = { annotation = { injected = true } }
          end
        end
        assigned = field
        if owner then field.scope_kind = "class" end
        if not doc.class then Doc.bind(doc, s, field, 1) end
        if doc.class then
          field.container = scope .. "." .. name.text
          declare_class(field, field.container)
        end
        if s:peek(2).text == "{" then
          pending = scope .. "." .. name.text
          field.container = pending
        elseif functions[s:peek(2).text] and s:peek(3).text ~= "(" then
          local fn = functions[s:peek(2).text]
          field.kind, field.signature, field.parameters =
            "function", fn.signature, fn.parameters
          field.typeref, field.documentation = fn.typeref, fn.documentation
        end
      elseif
        not scope
        and #tables == 0
        and s:peek().text == ","
        and s.lines[t.line]:sub(1, t.col - 1):match("^%s*$")
      then
        local n = 1
        while
          n < 64
          and s:peek(n).text == ","
          and s:peek(n + 1).role == "name"
        do
          n = n + 2
        end
        if s:peek(n).text == "=" and s:peek(n + 1).text ~= "=" then
          local names = { name }
          for _ = 2, n, 2 do
            s:take()
            names[#names + 1] = s:take()
          end
          bind_list(names, "local")
        end
      elseif
        not scope
        and #tables == 0
        and s:peek().text == "="
        and s:peek(2).role == "name"
        and s.lines[t.line]:sub(1, t.col - 1):match("^%s*$")
        and s.lines[t.line]:sub(s:peek(2).col):match("^[%w_%.:]+%s*%(")
        and not doc.class
      then
        binding(
          name,
          s.func and "variable" or bindings[name.text] and "local" or "variable"
        )
        assigned.write = true
      elseif not s.func and s:peek().text == "=" and s:peek(2).text ~= "=" then
        local literal = s:peek(2).text == "{"
        if literal then pending = name.text end
        -- Give a global table its own jump target. A constructor key or a
        -- reassignment of an existing binding is not a new module.
        if #tables == 0 and #s.blocks == 0 and not bindings[name.text] then
          binding(name, (literal or doc.class) and "module" or "variable")
        end
      elseif s:peek().text == "(" then
        s:reference(name)
      end
    elseif t.role == "branch" then
      s:close(t)
      s:open()
    elseif t.role == "open" then
      s:open()
    elseif t.role == "close" then
      s:close(t)
    end
    if doc.line and t.role ~= "annotation" then
      Doc.finish(doc, s)
      doc = {}
    end
  end
  Doc.finish(doc, s)
end

---A table value does not inherit the functions of the global table library.
---Retain the exact owner even if its children are added in another module.
---@param tag slp.tag
---@param parent table
---@param name string
function rules.member_scope(tag, parent, name)
  if not tag then return parent .. "." .. name end
  if tag.typeref and tag.typeref ~= "table" and tag.typeref ~= "table?" then
    return
  end
  if tag.container then return tag.container end
  if tag.typeref then
    local private = tag.kind == "local" or tag.kind == "parameter"
    return tag.scope and tag.scope .. "." .. tag.name or tag.name, private
  end
end

---LuaLS-style interfaces can name a module independently of its filename.
---Only an explicit @meta name implies an import. Global libraries also use
---@meta to mark the file as declaration-only.
---@param s slp.scanner
local function interface_header(s)
  local provider, requires
  for n = 1, math.min(32, #s.lines) do
    local line = s.comments[n] or ""
    local module = line:match("^@meta%s+([%w_.]+)")
    if module and module ~= "_" then
      local alias = module:match("([%w_]+)$")
      requires = {
        module = module,
        statement = ('local %s = require("%s")'):format(alias, module),
      }
    end
    if line:match("^@version%s+JIT%s*$") then provider = "LuaJIT built-ins" end
    if s.lines[n]:match("^%s*[^%s%-]") then break end
  end
  return provider, requires
end

---Finalize module and type information for an interface file.
---@param s slp.scanner
function rules.finish_interface(s)
  local provider, requires = interface_header(s)
  for _, tag in ipairs(s.tags) do
    if provider or requires then
      tag.extra = tag.extra or {}
      tag.extra.provider, tag.extra.requires = provider, requires
    end
    if tag.kind == "field" and tag.container then tag.kind = "module" end
    if tag.signature and tag.parameters then tag.declaration = nil end
  end
end

rules.exports = { returned = "return", inline = { ["{"] = "exports" } }
rules.inheritance = {
  "^([%w_.]+)[:.]extend%s*%(",
  "^setmetatable%s*%(%s*%b{}%s*,%s*{%s*__index%s*=%s*([%w_.]+)",
}

rules.factories = {
  setmetatable = { pattern = "^%(%s*%b{}%s*,%s*([%w_.]+)%s*%)$" },
}

---Return the module name from a literal, unqualified require call.
---@param name string
---@param arguments string
---@param receiver? string
function rules.call_symbol(name, arguments, receiver)
  if name == "require" and not receiver then
    return arguments:match("^%(%s*['\"]([%w_.]+)['\"]%s*%)$")
  end
end

rules.returns = { keyword = "return", stop = "^(.-)%s+end%f[%W]" }
rules.directory_modules = { init = true }
rules.receiver_parameters = { self = true }

---The declaration operator describes the stored function. At the call
---site a colon supplies the first parameter, while a dot passes nothing.
---@param tag slp.tag
local function runtime_member(tag)
  local data = tag.extra and tag.extra.annotation
  return not (data and (data.type_only or data.injected or data.meta))
end

rules.accessors = {
  ["."] = {
    allow = runtime_member,
    present = Resolve.present,
    ---Select the receiver arguments to add or omit at this call site.
    ---@param tag slp.tag
    arguments = function(tag)
      if
        tag.implicit
        or tag.library
          and (not tag.interface or tag.annotated)
          and tag.kind == "method"
      then
        return "insert", "self"
      end
      return "keep"
    end,
  },
  [":"] = {
    allow = runtime_member,
    present = Resolve.present,
    callable = true,
    ---Select the receiver arguments to add or omit at this call site.
    ---@param tag slp.tag
    arguments = function(tag)
      if
        tag.implicit
        or tag.library and (not tag.interface or tag.annotated) and tag.kind == "method"
        or tag.signature == "(...)"
      then
        return "keep"
      end
      return "remove"
    end,
  },
}

rules.constructors = { "^([%w_.]+)[.:]new%s*%(" }

return rules
