---Extend the C grammar with C++ namespaces, templates and overloads.

local Access = require "plugins.slp.analysis.access"
local Imports = require "plugins.slp.analysis.imports"
local c = require "plugins.slp.languages.c.rules"

local symbols = {
  class = "type",
  explicit = "modifier",
  constexpr = "modifier",
  namespace = "type",
  public = "modifier",
  private = "modifier",
  protected = "modifier",
}

for word, role in pairs(c.symbols) do
  symbols[word] = role
end

-- Header units use the same file names as includes. Only an exported
-- import makes the declarations available to another importer.
local patterns, contexts = {}, { c.contexts[1] }
local imports = { directive = c.imports.directive, using = Imports.using }
for role, prefix in pairs {
  header_unit = "^%s*import%s*",
  exported_unit = "^%s*export%s+import%s*",
} do
  patterns[#patterns + 1] = {
    pattern = prefix .. '()[<"][^>"]+[>"]',
    type = { role, "header" },
  }
  local context = Imports.header(prefix .. '[<"]()[^>"\n]*()', c.header_closers)
  contexts[#contexts + 1] = context
  imports[role] = Imports.from_headers({ context }, role == "exported_unit")
end
for _, pattern in ipairs(c.patterns) do
  patterns[#patterns + 1] = pattern
end

local instance = {
  members = "instance",
  receiver = "instance",
  valid_receiver = c.pointer_access,
}

---A direct initializer may have a declarator between the type and the
---argument list. Only shift the lookup if that token really names a type.
---@param before string
---@param opener integer
---@param index slp.index
---@param library? slp.index
local function constructor_call(before, _, opener, index, library)
  if opener ~= "(" and opener ~= "{" then return end
  for _, factory in ipairs { "make_unique", "make_shared" } do
    local finish = before:match(
      "std::" .. factory .. "%s*<%s*[%w_:]+%b<>%s*()%s*>%s*$"
    ) or before:match("std::" .. factory .. "%s*<%s*[%w_:]+()%s*>%s*$")
    if finish then return finish - #before - 1 end
  end
  local head, declarator = before:match("^(.-)(%s+[%a_][%w_]*%s*)$")
  if head then
    local name = head:match("([%w_]+)%b<>$") or head:match("([%w_]+)$")
    if name then
      for tag in
        pairs(index.names[name] or library and library.names[name] or {})
      do
        if
          tag.kind == "class"
          or tag.kind == "struct"
          or tag.kind == "union"
        then
          return -#declarator
        end
      end
    end
  end
  if
    opener == "{"
    and not before:find("%f[%w_]class%s+[%w_]+%s*$")
    and not before:find("%f[%w_]struct%s+[%w_]+%s*$")
    and (before:match("[%w_>]%s*$"))
  then
    local name = before:match("([%w_]+)%b<>%s*$")
      or before:match("([%w_]+)%s*$")
    if name and (index.names[name] or library and library.names[name]) then
      return 0
    end
  end
end

local comments = {}
for key, value in pairs(c.doc_comments) do
  comments[key] = value
end
comments.tags = {}
for key, value in pairs(c.doc_comments.tags) do
  comments.tags[key] = value
end
comments.skip = { "^%s*template%s*%b<>%s*$", c.doc_comments.skip[1] }
comments.tags.tparam = {
  "Describe a template parameter by name.",
  "/// @tparam T The element type.\ntemplate<class T> struct List {};",
  ---Offer names from the declaration following the comment.
  ---@param tag slp.tag
  ---@param add function
  ---@param tags slp.tag[]
  ---@param source string[]
  target = function(tag, add, tags, source)
    local parameters = source[1]:match("^%s*template%s*(%b<>)")
    if not parameters then return end
    for argument in parameters:sub(2, -2):gmatch("[^,]+") do
      local declaration = argument:match("^[^=]+")
      local name = declaration and declaration:match("[%s.]([%w_]+)%s*$")
      if name then add(name, "type") end
    end
  end,
}

return {
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { [":"] = true },
      typed = true,
      qualifier = "::",
      skip = {
        auto = true,
        const = true,
        ["&"] = true,
        ["*"] = true,
        ["["] = true,
        ["]"] = true,
      },
    },
  },
  namespace_completion = { root = true, enclosing = true, opened = true },
  construction = {
    patterns = {
      "%f[%w_]new%s+",
      "%f[%w_]std::make_unique%s*<%s*",
      "%f[%w_]std::make_shared%s*<%s*",
    },
    separators = { ["::"] = true },
    kinds = { "class", "struct", "union", "type" },
    method = true,
    destructor_prefix = "~",
    declare = true,
    direct = true,
    call = constructor_call,
    trigger = "{",
    ---Resolve the name relative to its declaring scope.
    ---@param name string
    ---@param tag slp.tag
    qualify = function(name, tag)
      if tag.scope then return tag.scope:gsub("%.", "::") .. "::" .. name end
    end,
  },
  embeddings = c.embeddings,
  interface = {
    extension = "hpp",
    comment = "///",
    ignore = "^[};]+$",
    ---Describe the import needed to use this declaration.
    ---@param name string
    requirement = function(name)
      return { module = name, statement = "#include <" .. name .. ">" }
    end,
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if
        tag.kind == "method"
        and (tag.scope == "std" or tag.scope == "std.filesystem")
      then
        tag.kind = "function"
      end
    end,
    forms = {
      { "namespace", "namespace $name {", "}" },
      { "constant", "#define $name" },
      { "class", "class $name {", "};" },
      { "class", "class $name;" },
      { "constructor", "explicit $name$args;" },
      { "method", "$result $name$args;" },
      { "constructor", "$name$args;" },
      { "variable", "extern $result $name;" },
    },
  },
  generics = true,
  bases = { [":"] = true },
  type_first = true,
  ---A visibility macro can occur between the class keyword and its name.
  ---Keep ordinary elaborated declarations such as 'struct Point origin;'.
  ---@param kind string
  ---@param word string
  ---@param name string
  ---@param after string
  type_modifier = function(kind, word, name, after)
    if kind ~= "class" and kind ~= "struct" then return end
    if name == "final" and (after == "{" or after == ":") then
      return "suffix"
    end
    if after == "{" or after == ":" or after == "final" then return "prefix" end
    if
      word:match("^[A-Z][A-Z0-9_]+$")
      and (
        word:match("API$")
        or word:find("EXPORT", 1, true)
        or word:find("IMPORT", 1, true)
        or word:find("IMPEXP", 1, true)
      )
    then
      return "prefix"
    end
  end,
  doc_comments = comments,
  allow_bare = Access.implicit_members,
  name = "C++ symbols",
  literals = { integer = "int", float = "double", boolean = "bool" },
  patterns = patterns,
  reference_roles = c.reference_roles,
  reference_imports = c.reference_imports,
  symbols = symbols,
  revision = 1,
  conditionals = c.conditionals,
  enum_kind = c.enum_kind,
  static_modifiers = { static = true },
  -- The owner in a qualified name is a type or namespace, even when
  -- the call was written through an object or pointer.
  display = {
    ---Render the qualified name for display while keeping the lookup key
    ---unchanged.
    ---@param tag slp.tag
    ---@param scope? string
    format = function(tag, scope) return scope .. "::" .. tag.name end,
  },
  accessors = {
    ["::"] = {
      members = "type",
      receiver = "type",
      root_kinds = {
        class = true,
        struct = true,
        union = true,
        enum = true,
        type = true,
        constant = true,
        variable = true,
        ["function"] = true,
        prototype = true,
      },
    },
    ["."] = instance,
    ["->"] = instance,
  },
  enum_modifiers = { class = true, struct = true },
  compatible = { "C" },
  source_local_modifiers = c.source_local_modifiers,
  import_search = require("plugins.slp.languages.c.includes")(
    "c++",
    "CPLUS_INCLUDE_PATH"
  ),
  grouped_declarator = c.grouped_declarator,
  signature_key = c.signature_key,
  source_extensions = {
    cpp = true,
    cc = true,
    C = true,
    cxx = true,
    ["c++"] = true,
    cu = true,
    ino = true,
  },
  ---Recover the qualified owner before an out-of-line definition.
  ---@param line string
  ---@param col integer
  ---@param scope? string
  callable_scope = function(line, col, scope)
    local owner = line:sub(1, col - 1):match("([%w_:]+)::%s*$")
    if owner then
      local name = Imports.canonical(owner)
      return scope and scope .. "." .. name or name
    end
  end,
  contexts = contexts,
  type_alias = c.type_alias,
  forward_types = {
    class = "record",
    struct = "record",
    union = "union",
    enum = "enum",
  },
  header_extensions = {
    h = true,
    hh = true,
    hxx = true,
    hpp = true,
    ["h++"] = true,
    inl = true,
    ipp = true,
    tpp = true,
  },
  inferred_types = { auto = true },
  returns = {
    keyword = "return",
    stop = "^(.-)%s*;",
    patterns = { "^([%u][%w_:]*)%s*%b{}$" },
  },
  receivers = { this = "owner" },
  constructors = { "^new%s+([%w_:]+)" },
  imports = imports,
  extract = c.extract,
}
