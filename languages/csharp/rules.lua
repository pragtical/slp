---Describe C# members, namespace imports and interpolated strings.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local c = require "plugins.slp.languages.c.rules"

---Identify the opening delimiters of a raw string.
---@param before string
local function raw(before)
  local dollars = before:match("(%$+)$")
  if dollars then
    return { { ("{"):rep(#dollars), ("}"):rep(#dollars), format = "[:,]" } }
  end
end

---Read the declaration's XML documentation.
---@param tag slp.tag
local function documentation(tag)
  local text = tag.documentation
  if not text then return end
  local summary, rest = text:match("^(.-)</summary>(.*)$")
  if not summary then return end
  tag.documentation = summary:gsub("%s+$", "")
  for name, description in rest:gmatch('<param name="([^"]+)">(.-)</param>') do
    tag.parameters = tag.parameters or {}
    tag.parameters[#tag.parameters + 1] =
      { name = name, documentation = description }
  end
  local returns = rest:match("<returns>(.-)</returns>")
  if returns then
    tag.documentation = tag.documentation .. "\n\n**Returns** " .. returns
  end
  for exception, reason in
    rest:gmatch('<exception cref="T:([^"]+)">(.-)</exception>')
  do
    tag.documentation = tag.documentation
      .. "\n\n**Throws** `"
      .. exception
      .. "` "
      .. reason
  end
end

---Normalize generic names and documentation on an interface declaration.
---@param tag slp.tag
local function finish(tag)
  documentation(tag)
  local name, generics = tag.name:match("^([^<]+)(%b<>)$")
  if name then
    tag.name = name
    if tag.container then
      tag.container = tag.container:sub(1, -#generics - 1)
    end
    if tag.signature then tag.signature = generics .. tag.signature end
  end
  if tag.kind == "enummember" or tag.kind == "constructor" then
    tag.typeref = tag.scope
  elseif tag.kind == "type" then
    tag.container, tag.inherits = tag.name, tag.typeref
  end
end

local forms = {
  { "type", "using @$name = System.$result;" },
  { "import", "using $module;" },
  { "class", "public class $name : $base {", "}" },
  { "class", "public class $name {", "}" },
  { "interface", "public interface $name {", "}" },
  { "struct", "public struct $name {", "}" },
  { "enum", "public enum $name {", "}" },
  { "enummember", "$name,", static = true },
  { "constructor", "public $name$args;" },
  { "constant", "public const $result $name;", static = true },
}
for _, prefix in ipairs({ "public static ", "public " }) do
  local shared = prefix == "public static "
  for _, field in ipairs({
    { "event", "event $result $name;" },
    { "method", "$result $name$args;" },
    { "property", "$result $name { get; }" },
    { "property", "$result $name { get; set; }" },
    { "property", "$result $name { set; }" },
    { "field", "$result $name;" },
  }) do
    forms[#forms + 1] = { field[1], prefix .. field[2], static = shared }
  end
end

---Decide whether to offer this member for the current receiver.
---@param tag slp.tag
local function member(tag) return tag.kind ~= "constructor" end

---Keep the implementation under its class for the outline and 'this'.
---Only the interface exposes the explicitly implemented method to callers.
---@param line string
---@param col integer
---@param scope? string
---@param owner? slp.tag
local function callable_scope(line, col, scope, owner)
  if not owner or owner.kind == "namespace" then return end
  local prefix = line:sub(math.max(1, col - 512), col - 1)
  local head = prefix:match("([^;{}]+)%.%s*$")
  if not head or head:find("=", 1, true) then return end
  local contract = head:gsub("%b<>", ""):match("%s+([%w_.]+)%s*$")
  if not contract then return end
  if owner.scope and not contract:find(".", 1, true) then
    contract = owner.scope .. "." .. contract
  end
  return scope, contract
end

local instance = {
  receiver = "instance",
  valid_receiver = c.pointer_access,
  members = "instance",
  allow = member,
}

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.csharp.nuget",
    files = { "?.cs" },
    folders = { "?" },
    names = Search.dotted,
    member = Search.members("cs"),
  },
  callable_scope = callable_scope,
  signature_key = c.signature_key,
  display = {
    ---Render the qualified name for display while keeping the lookup key
    ---unchanged.
    ---@param tag slp.tag
    format = function(tag)
      local contract = tag.extra and tag.extra.declaration_scope
      if contract then return contract .. "." .. tag.name end
    end,
  },
  loops = {
    foreach = {
      open = "(",
      close = ")",
      body = "{",
      separators = { ["in"] = true },
      typed = true,
      qualifier = ".",
      skip = {
        var = true,
        ref = true,
        readonly = true,
        ["("] = true,
        [")"] = true,
      },
    },
  },
  namespace_completion = { root = true, enclosing = true },
  constructor_params = true,
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true, ["::"] = true },
    kinds = { "class", "struct", "record" },
    method = true,
    destructor_prefix = "~",
    declare = true,
    exclude = { "%f[%w_]abstract%s+class%f[%W]", "%f[%w_]static%s+class%f[%W]" },
  },
  interface = {
    extension = "cs",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    xml = true,
    forms = forms,
    finish = finish,
  },
  static_modifiers = { static = true },
  ---Determine whether the expression denotes a value or a type.
  ---@param part table
  ---@param query slp.query
  ---@param receiver? string
  receiver_kind = function(part, query, receiver)
    -- A keyword such as string resolves to String. It is still a type
    -- receiver even though the spelling changes during resolution.
    if not query.library or part.call or query.visible[part.name] then
      return
    end
    for tag in pairs(query.library.names[part.name] or {}) do
      if tag.kind == "type" and tag.typeref == receiver then return "type" end
    end
  end,
  library_static = false,
  accessors = {
    ["."] = {
      members = "receiver",
      allow = member,
      valid_receiver = c.pointer_access,
    },
    ["?."] = instance,
    ["->"] = instance,
    ["::"] = {
      namespace = true,
      alias_root = "global",
      root_kinds = {
        class = true,
        struct = true,
        interface = true,
        enum = true,
        record = true,
      },
    },
  },
  quotes = { { '"""', '"""' } },
  interpolation = {
    { quotes = { '"""' }, select = raw },
    {
      quotes = { '"' },
      prefix = "%$@$",
      escapes = { "{{", '""' },
      { "{", "}", format = "[:,]" },
    },
    {
      quotes = { '"' },
      prefix = "@%$$",
      escapes = { "{{", '""' },
      { "{", "}", format = "[:,]" },
    },
    {
      quotes = { '"' },
      prefix = "%$$",
      escape = "\\",
      escapes = { "{{" },
      { "{", "}", format = "[:,]" },
    },
  },
  revision = 1,
  conditionals = {
    marker = "#",
    ["if"] = "open",
    ["else"] = "branch",
    elif = "branch",
    endif = "close",
    pragma = "skip",
    error = "skip",
    warning = "skip",
    line = "skip",
    undef = "skip",
    nullable = "skip",
    region = "skip",
    endregion = "skip",
  },
  enum_kind = "enum",
  inferred_types = { var = true },
  property_accessors = { get = true, set = true, init = true },
  literals = {
    string = "string",
    integer = "int",
    float = "double",
    boolean = "bool",
  },
  imports = { using = Imports.using },
  generics = true,
  bases = { [":"] = true },
  receivers = { this = "owner", base = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  doc_comments = {
    lines = { "///" },
    blocks = { { "/**", "*/", "^%*?%s*" } },
    markers = { "<" },
    ---Convert XML elements in source comments to the shared argument and
    ---result tokens. A single element can span several comment lines.
    ---@param text string
    normalize = function(text)
      return text
        :gsub("</?summary>", "")
        :gsub('^<param%s+name="([%w_]+)">%s*', "@param %1 ")
        :gsub("^<returns>%s*", "@returns ")
        :gsub("</param>", "")
        :gsub("</returns>", "")
    end,
    inline = true,
    skip = { "^%s*%b[]%s*$" },
    tags = {
      summary = {
        "Summarize this member.",
        "/// <summary>Splits text into lines.</summary>",
      },
      remarks = {
        "Add detailed usage notes.",
        "/// <remarks>Empty lines are retained.</remarks>",
      },
      param = {
        "Describe one parameter by name.",
        '/// <param name="text">The input to split.</param>',
        target = "parameter",
        prefixes = { [=[%s+name%s*=%s*["']]=], "%s+" },
        param_pattern = "^([%w_]+)%s*(.*)",
      },
      paramref = {
        "Refer to a parameter in documentation.",
        '/// <summary>Split <paramref name="text"/> into lines.</summary>',
        target = "parameter",
        prefixes = { [=[%s+name%s*=%s*["']]=] },
        repeatable = true,
      },
      typeparam = {
        "Explain a generic type parameter.",
        '/// <typeparam name="T">The item type.</typeparam>',
      },
      returns = {
        "Describe the return value.",
        "/// <returns>The number of lines.</returns>",
        summary = "Returns",
      },
      value = {
        "Describe the value of a property.",
        "/// <value>The path to the input.</value>",
      },
      exception = {
        "Explain when an exception is thrown.",
        '/// <exception cref="ArgumentNullException">The input is null.</exception>',
      },
      see = {
        "Link to a related member or type.",
        '/// <see cref="String.Split(char[])"/>',
      },
      example = {
        "Demonstrate a call.",
        '/// <example><code>Split("a");</code></example>',
      },
    },
  },
  allow_bare = Access.implicit_members,
  name = "C#",
  style = "typed",
  comment = "//",
  block = { "/*", "*/" },
}
