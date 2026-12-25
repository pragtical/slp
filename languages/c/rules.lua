---Parse C declarations, preprocessor directives and header imports.

local Access = require "plugins.slp.analysis.access"
local Imports = require "plugins.slp.analysis.imports"
local Locals = require "plugins.slp.analysis.locals"
local braces = require "plugins.slp.scanners.braces"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline

local macro_pattern = {
  pattern = "#%s*define%s+()[%a_][%w_]*",
  type = { "directive", "macro" },
}

local preprocessor = {
  macro_pattern,
  { pattern = "_Pragma%f[^%w_]", type = "attribute" },
  { pattern = "__pragma%f[^%w_]", type = "attribute" },
}

local rules = braces.build("C", {
  {
    pattern = '#%s*include%s*()[<"][^>"]+[>"]',
    type = { "directive", "header" },
  },
  table.unpack(preprocessor),
}, {
  type = "struct union enum",
  control = "return if else do switch while for sizeof case",
})

rules.embeddings = {
  { open = "//", close = "\n" },
  { open = "/%*", close = "%*/" },
  {
    open = '%f[%w_]_*asm_*%s*%(%s*"',
    close = '"',
    escape = "\\",
    resolve = assembly,
  },
  {
    open = '%f[%w_]_*asm_*%s+_*volatile_*%s*%(%s*"',
    close = '"',
    escape = "\\",
    resolve = assembly,
  },
  { open = "%f[%w_]_*asm_*%s*{", close = "}", resolve = assembly },
  { open = '"', close = '"', escape = "\\" },
  { open = "'", close = "'", escape = "\\" },
}

---Normalized types omit pointer qualifiers. Read the original declarator
---for a local or parameter, leaving aliases and inferred values undecided.
---@param part table
---@param query slp.query
---@param index slp.index
---@param receiver? string
function rules.pointer_access(part, query, index, receiver)
  if not part or part.call or part.operator or part.indexes then return end
  local tag = query.visible[part.name]
  if not tag or not tag.typeref or tag.path ~= query.path then return end
  local text = query.doc.lines[tag.line]
  if not text or text:sub(tag.col, tag.col + #part.name - 1) ~= part.name then
    return
  end
  local left = text:sub(1, tag.col - 1)
  if left:match("%*%s*$") then return query.operator == "->" end
  if query.operator ~= "->" or left:match("([%w_]+)%s*$") ~= receiver then
    return
  end
  for candidate in pairs(index.names[receiver] or {}) do
    if
      candidate.kind == "struct"
      or candidate.kind == "class"
      or candidate.kind == "union"
    then
      return false
    end
  end
end

rules.doc_comments = require "plugins.slp.languages.c.comments"
rules.preprocessor = preprocessor
rules.macro_pattern = macro_pattern
rules.reference_roles = { name = true, macro = true }
rules.reference_imports = { macro = true }
rules.type_first = true
local instance =
  { receiver = "instance", valid_receiver = rules.pointer_access }
rules.allow_bare = Access.explicit_members
rules.accessors = { ["."] = instance, ["->"] = instance }
rules.revision = 1
rules.conditionals = require "plugins.slp.languages.c.conditionals"
rules.enum_kind = "enum"
rules.inferred_types = { auto = true }
rules.type_alias = "typedef"
rules.forward_types = { struct = "record", union = "union", enum = "enum" }
rules.compatible = { "C++" }
rules.header_extensions = { h = true }
rules.import_search =
  require("plugins.slp.languages.c.includes")("c", "C_INCLUDE_PATH")
rules.source_extensions = { c = true }
rules.source_local_modifiers = { static = true }
rules.header_closers = { ["<"] = ">", ['"'] = '"' }
rules.contexts = {
  Imports.header('^%s*#%s*include%s*[<"]()[^>"\n]*()', rules.header_closers),
}

rules.imports = { directive = Imports.from_headers(rules.contexts, true) }

---The first parentheses in 'API void (create)(int)' enclose the name.
---A star outside that group belongs to the result, one inside declares
---a pointer to a function. Leave ordinary calls and initializers alone.
---@param s slp.scanner
---@param token slp.token
---@param previous? slp.token
---@param class? slp.tag
function rules.grouped_declarator(s, token, previous, class)
  if previous and previous.text == "=" then return end
  local pointer = s:peek(2).text == "*" or s:peek(2).text == "&"
  local position = pointer and 3 or 2
  local name = s:peek(position)
  if
    name.role ~= "name"
    or s:peek(position + 1).text ~= ")"
    or s:peek(position + 2).text ~= "("
  then
    return
  end
  for _ = 1, position + 1 do
    s:take()
  end
  local prefix =
    s.lines[token.line]:sub(math.max(1, token.col - 256), token.col - 1)
  local alias = previous and previous.text == s.rules.type_alias
    or prefix:match("%f[%w_]typedef%f[^%w_][%w_%s*]*$")
  if pointer or alias then
    s:skip_group("(", ")")
    if alias then return name, "type" end
    return name, class and "field" or "variable"
  end
  return name
end

---Keep pointer and reference qualifiers when comparing overloads. A header
---can leave a parameter unnamed or give it a different name from the body.
---@param tag slp.tag
function rules.signature_key(tag)
  if tag.signature:sub(-1) ~= ")" then return end
  local args = {}
  Locals.parameters(tag.signature, function(text)
    text = text:gsub("%s*=.*$", "")
    local param = tag.parameters and tag.parameters[#args + 1]
    if param and param.name and param.name ~= param.typeref then
      local first = text:find("%f[%w_]" .. param.name .. "%s*$")
      if first and first > 1 and not text:sub(1, first - 1):match("::%s*$") then
        text = text:sub(1, first - 1)
      end
    end
    args[#args + 1] = text:gsub("%s+", "")
  end)
  return table.concat(args, ",")
end

---Scan brace scopes with C declarators and preprocessing rules.
---@param s slp.scanner
function rules.extract(s) braces.extract(s, { type_first = true }) end

rules.interface = {
  extension = "h",
  comment = "///",
  ignore = "^}[%w_ ]*;$",
  ---Describe the import needed to use this declaration.
  ---@param name string
  requirement = function(name)
    local header = name .. ".h"
    return {
      module = header,
      statement = "#include <" .. header .. ">",
      alternatives = name ~= "threads" and { "c" .. name } or nil,
    }
  end,
  ---Normalize the captured interface declaration before indexing it.
  ---@param tag slp.tag
  ---@param item table
  finish = function(tag, item)
    if item.receiver and item.signature then
      tag.typeref = item.receiver .. " (*)" .. item.signature
    end
  end,
  forms = {
    { "function", "$receiver (*$name$args)$signature;" },
    { "function", "$result $name$args;" },
    { "variable", "extern $result $name;" },
    { "macro", "#define $name$args (($result)0)" },
    { "macro", "#define $name$args" },
    { "macro", "#define $name" },
    { "type", "typedef struct $name $name;" },
    { "type", "typedef enum $name {" },
    { "type", "typedef $result $name;" },
    { "constant", "$name," },
  },
}

return rules
