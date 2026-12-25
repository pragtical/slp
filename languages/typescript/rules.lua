---Extend JavaScript extraction with TypeScript types and members.

local js = require "plugins.slp.languages.javascript.rules"
local braces = require "plugins.slp.scanners.braces"

local rules = {
  import_search = require("plugins.slp.languages.javascript.search")(true),
  declaration = js.declaration,
  argument_type = js.argument_type,
  member_keywords = js.member_keywords,
  callable_bindings = js.callable_bindings,
  callable_members = js.callable_members,
  receiver_kinds = js.receiver_kinds,
  receiver_identifier = js.receiver_identifier,
  receiver_union = js.receiver_union,
  loops = js.loops,
  namespace_completion = { root = true, enclosing = true },
  name = "TypeScript symbols",
  patterns = js.patterns,
  reference_imports = true,
  reference_filter = js.reference_filter,
  embeddings = js.embeddings,
  imports = js.imports,
  file_paths = js.file_paths,
  symbols = {},
}
for k, v in pairs(js.symbols) do
  rules.symbols[k] = v
end

rules.exports, rules.returns, rules.factories =
  js.exports, js.returns, js.factories
rules.literals = js.literals
rules.allow_bare = js.allow_bare
rules.static_modifiers, rules.library_static, rules.accessors =
  js.static_modifiers, js.library_static, js.accessors
rules.interpolation = js.interpolation
rules.doc_comments = js.doc_comments
rules.comment_types = js.comment_types
for word in ("interface enum namespace"):gmatch("%S+") do
  rules.symbols[word] = "type"
end

for word in
  ("private protected public abstract readonly override"):gmatch("%S+")
do
  rules.symbols[word] = "modifier"
end

---Extract typed declarations with JavaScript expression support.
---@param s slp.scanner
function rules.extract(s)
  braces.extract(
    s,
    { property_methods = true, annotations = true, return_annotations = true }
  )
end

rules.directory_modules, rules.receivers = js.directory_modules, js.receivers
rules.construction = js.construction
rules.constructors = js.constructors
rules.instance_fields = js.instance_fields
rules.bases = { extends = true, implements = true }
rules.generics = true
rules.dynamic_returns = { this = true }
rules.interface = {
  extension = "d.ts",
  block = { "/**", "*/", true },
  ignore = "^[};]+$",
  forms = {
    { "class", "interface $name {", "}" },
    { "method", "$name$args: $result;" },
    { "type", "type $name<$arguments> = $result;" },
    { "type", "type $name = $result;" },
  },
}

return rules
