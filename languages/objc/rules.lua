---Share C declarations and include lookup with Objective-C.

local Access = require "plugins.slp.analysis.access"
local Imports = require "plugins.slp.analysis.imports"
local c = require "plugins.slp.languages.c.rules"

local contexts = {
  c.contexts[1],
  Imports.header('^%s*#%s*import%s*[<"]()[^>"\n]*()', c.header_closers),
}

local rules = require("plugins.slp.scanners.language").build {
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      typed = true,
      separators = { ["in"] = true },
      skip = { ["*"] = true },
    },
  },
  embeddings = c.embeddings,
  contexts = contexts,
  header_extensions = c.header_extensions,
  import_search = require("plugins.slp.languages.c.includes")(
    "objective-c",
    "OBJC_INCLUDE_PATH"
  ),
  source_extensions = { m = true },
  source_local_modifiers = c.source_local_modifiers,
  accessors = {
    ["."] = { members = "receiver" },
    ["->"] = { members = "instance", receiver = "instance" },
  },
  ---Identify a type member from the source declaration.
  ---@param tag slp.tag
  is_static = function(tag)
    local sign = tag.declaration and tag.declaration:match("^%s*([-+])")
    if sign then return sign == "+" end
  end,
  revision = 1,
  conditionals = c.conditionals,
  extra_patterns = c.preprocessor,
  reference_roles = c.reference_roles,
  reference_imports = c.reference_imports,
  enum_kind = "enum",
  inferred_types = { auto = true },
  doc_comments = c.doc_comments,
  allow_bare = Access.implicit_members,
  name = "Objective-C",
  style = "typed",
  control = "return if else do switch while for sizeof case",
  type_alias = c.type_alias,
  grouped_declarator = c.grouped_declarator,
  signature_key = c.signature_key,
  forward_types = c.forward_types,
  imports = { ["#"] = Imports.from_headers(contexts, true) },
  receivers = { self = "owner", super = "base" },
  literals = { string = "NSString", array = "NSArray", object = "NSDictionary" },
}

-- Exception directives have an @ prefix. Bare names are ordinary C identifiers.
for _, directive in ipairs { "@throw", "@catch" } do
  table.insert(
    rules.patterns,
    1,
    { pattern = directive .. "%f[^%w_]", type = "control" }
  )
end

-- The C scanner consumes ordinary declarations and block delimiters. A
-- selector has its return type before its name and parameters after colons.
rules.incremental_declarations = true

---Recognize the Objective-C declaration at the current token.
---@param s slp.scanner
---@param token slp.token
---@param text string
function rules.declaration(s, token, text)
  local scope, col, name, base =
    text:match("^%s*@(%a+)%s+()([%w_]+)%s*:?%s*([%w_]*)")
  ---Emit a symbol for the Objective-C declaration form.
  ---@param kind string
  local function tag(kind)
    return s:emit({ text = name, line = token.line, col = col }, kind)
  end
  if
    scope == "interface"
    or scope == "implementation"
    or scope == "protocol"
  then
    local owner = tag(scope == "protocol" and "interface" or "class")
    owner.inherits = base ~= "" and base or nil
    s:open(owner)
  elseif text:match("^%s*@end%f[%W]") then
    s:close(token)
  elseif token.text == "-" or token.text == "+" then
    local result, pos, selector, tail =
      text:match("^%s*[-+]%s*%(([^)]+)%)%s*()([%w_]+)(.*)")
    if selector then
      col, name = pos, selector
      local method = tag(text:find(";%s*$") and "prototype" or "method")
      method.typeref = result == "instancetype" and method.scope or result
      local params = {}
      for typ, arg in tail:gmatch(":%s*%(([^)]+)%)%s*([%w_]+)") do
        local doc = s.param_docs[method] and s.param_docs[method][arg]
        method.parameters = method.parameters or {}
        method.parameters[#method.parameters + 1] = {
          name = arg,
          typeref = typ,
          documentation = doc and doc.documentation,
        }
        params[#params + 1] = typ .. " " .. arg
      end
      method.signature = "(" .. table.concat(params, ", ") .. ")"
    end
  end
end

rules.interface = {
  extension = "h",
  comment = "///",
  header = true,
  ---Describe the import needed to use this declaration.
  ---@param name string
  requirement = function(name)
    if name == "Foundation" then
      return {
        module = "Foundation/Foundation.h",
        statement = "#import <Foundation/Foundation.h>",
      }
    end
  end,
  ignore = "^@end$",
  ---Normalize the captured interface declaration before indexing it.
  ---@param tag slp.tag
  ---@param item table
  finish = function(tag, item)
    if tag.kind ~= "method" then return end
    local result = item.receiver:gsub("%s+_Nullable", "")
    tag.typeref = result == "instancetype" and tag.scope or result
    local params = {}
    local signature = tag.signature or ""
    for label, typ, name in
      (":" .. signature):gmatch("([%w_]*):%s*(%b())%s*([%w_]+)")
    do
      local part = label == "" and "" or label .. ":"
      params[#params + 1] = part .. typ:sub(2, -2) .. " " .. name
    end
    if signature:find("%.%.%.") then params[#params + 1] = "..." end
    tag.signature = "(" .. table.concat(params, ", ") .. ")"
  end,
  forms = {
    { "import", "#import <$module>" },
    { "class", "@interface $name : $base", "@end" },
    { "class", "@interface $name", "@end" },
    { "property", "@property (readonly) $result $name;" },
    { "method", "- ($receiver)$name:$signature;", static = false },
    { "method", "+ ($receiver)$name:$signature;", static = true },
    { "method", "- ($receiver)$name;", static = false },
    { "method", "+ ($receiver)$name;", static = true },
    { "function", "$result $name$args;" },
  },
}

return rules
