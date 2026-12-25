---Scan JavaScript declarations and project embedded template languages.

local Access = require "plugins.slp.analysis.access"
local Imports = require "plugins.slp.analysis.imports"
local braces = require "plugins.slp.scanners.braces"

local rules = braces.build("JavaScript", {
  { pattern = { "`", "`", "\\" }, type = "literal" },
  { pattern = "[%a_$][%w_$]*", type = "name" },
}, {
  type = "class",
  ["function"] = "function",
  binding = "var let const",
  modifier = "get set static async",
})

rules.loops = {
  ["for"] = {
    open = "(",
    close = ")",
    body = "{",
    prefix = { let = true, const = true },
    separators = { ["in"] = true, of = true },
    skip = { ["["] = true, ["]"] = true, ["{"] = true, ["}"] = true },
  },
}

---JSX and tagged templates return to JavaScript inside expression holes.
---Reject comparisons and type arguments before entering markup.
---@param text string
---@param i integer
---@param path? string
local function jsx_start(text, i, path)
  if path and path:lower():match("%.ts$") then return false end
  if not text:find("^<[a-zA-Z_$>]", i) then return false end
  local before = text:sub(math.max(1, i - 80), i - 1)
  return before:match("^%s*$")
    or before:match("[=>(,:?%[;]%s*$")
    or before:match("%f[%w_]return%s*$")
end

---Project embedded source ranges using the current file format.
---@param spec table
---@param text string
---@param previous table
---@param emit function
---@param line integer
---@param path? string
local function embedded(spec, text, previous, emit, line, path)
  if path and path:lower():match("%.astro$") then
    if line == 1 and text:match("^%-%-%-%s*$") then return { front = true } end
    if previous and previous.front then
      if text:match("^%-%-%-%s*$") then return end
      emit(1, #text + 1, "TypeScript")
      return previous
    end
  end
  local s, pos = {}, 1
  for key, value in pairs(previous or {}) do
    s[key] = value
  end
  while pos <= #text do
    if s.block then
      local stop = text:find("*/", pos, true)
      if not stop then return s end
      pos, s.block = stop + 2, nil
    elseif s.quote then
      local i = text:find("[" .. s.quote .. "\\]", pos)
      if not i then return s end
      if text:sub(i, i) == "\\" then
        pos = i + 2
      else
        pos, s.quote = i + 1, nil
      end
    elseif s.template and not s.expr then
      local first = pos
      while pos <= #text do
        local i = text:find("[`$\\]", pos)
        if not i then
          pos = #text + 1
          break
        end
        local c = text:sub(i, i)
        if c == "`" or text:sub(i, i + 1) == "${" then
          emit(first, i, s.template)
          if c == "`" then
            pos, s.template = i + 1, nil
          else
            pos, s.expr = i + 2, 1
          end
          first = nil
          break
        end
        pos = i + (c == "\\" and 2 or 1)
      end
      if first then emit(first, #text + 1, s.template) end
    elseif s.jsx and not s.expr then
      local first = pos
      while pos <= #text do
        local c = text:sub(pos, pos)
        if s.attr then
          if c == s.attr then s.attr = nil end
        elseif c == "{" then
          emit(first, pos, "HTML")
          first, s.expr, pos = nil, 1, pos + 1
          break
        elseif c == "<" then
          s.tag = text:sub(pos + 1, pos + 1) == "/" and -1 or 1
        elseif s.tag and (c == '"' or c == "'") then
          s.attr = c
        elseif s.tag and c == ">" then
          if text:sub(pos - 1, pos - 1) ~= "/" then s.jsx = s.jsx + s.tag end
          s.tag = nil
          if s.jsx <= 0 then
            s.jsx, pos = nil, pos + 1
            break
          end
        end
        pos = pos + 1
      end
      if first then emit(first, pos, "HTML", false, not s.jsx) end
    else
      local i = text:find("[/'\"`<{}]", pos)
      if not i then break end
      local c, pair = text:sub(i, i), text:sub(i, i + 1)
      pos = i + 1
      if pair == "//" then
        break
      elseif pair == "/*" then
        pos, s.block = i + 2, true
      elseif c == "`" then
        local tag = text:sub(math.max(1, i - 48), i - 1):match("([%w_$]+)%s*$")
        if not s.expr then s.template = spec.tags[tag] end
        if s.expr or not s.template then s.quote = c end
      elseif c == "'" or c == '"' then
        s.quote = c
      elseif s.expr then
        if c == "{" then
          s.expr = s.expr + 1
        elseif c == "}" then
          s.expr = s.expr > 1 and s.expr - 1 or nil
        end
      elseif c == "<" and jsx_start(text, i, path) then
        s.jsx, pos = 0, i
      end
    end
  end
  if next(s) then return s end
end

rules.embeddings = {
  scan = embedded,
  nested = { HTML = true },
  tags = {
    html = "HTML",
    css = "CSS",
    sql = "PostgreSQL",
    gql = "GraphQL",
    graphql = "GraphQL",
  },
}

rules.doc_comments = require "plugins.slp.languages.javascript.comments"
rules.comment_types = {
  leaders = { "^%s*/%*%*+%s*@", "^%s*%*%s*@", "^%s*@" },
  fields = {
    param = "{",
    arg = "{",
    argument = "{",
    property = "{",
    type = "{",
    typedef = "{",
    ["return"] = "{",
    returns = "{",
    throws = "{",
    extends = true,
    implements = true,
  },
}
rules.static_modifiers = { static = true }
rules.member_keywords = true
rules.callable_members = { ["function"] = true, method = true }
rules.callable_bindings = { variable = true, constant = true }
rules.library_static = false
-- A declared object is already a value. Its methods, including inherited
-- ones, are available directly through both ordinary and optional access.
rules.receiver_kinds = { object = "instance" }
rules.receiver_union = {
  separator = "|",
  skip = { null = true, undefined = true },
}

local member = {
  members = "receiver",
  ---Filter members for the active receiver and operator.
  ---@param tag slp.tag
  allow = function(tag)
    return tag.kind ~= "constructor"
      and (tag.kind ~= "method" or tag.name ~= "constructor")
  end,
}

rules.allow_bare = Access.explicit_members
rules.accessors = { ["."] = member, ["?."] = member }

---An explicit object key introduces a property even when a binding with
---the same spelling is visible in the surrounding scope.
---@param lines string[]
---@param line integer
---@param col integer
---@param name string
function rules.reference_filter(lines, line, col, name)
  local text = lines[line]
  if not text:find("^%s*:", col + #name) then return end
  local before = text:sub(1, col - 1)
  if not before:find("%S") then before = lines[line - 1] or "" end
  if before:match("[{,]%s*$") then return false end
end

rules.import_search = require("plugins.slp.languages.javascript.search")(false)

-- A bare specifier names a package. When accepting a local entry at the
-- start of an import, make its relative spelling explicit.
rules.file_paths = {
  {
    "%f[%w_$]require%s*%(%s*",
    "%f[%w_$]require%.resolve%s*%(%s*",
    "%f[%w_$]import%s*%(%s*",
    "%f[%w_$]import%s*",
    "%f[%w_$]from%s*",
    exclude = "[%.%w_$]$",
    trailing = "[);]+%s*$",
    ---Set search roots and insertion rules for this path operand.
    ---@param paths table
    ---@param raw string
    configure = function(paths, _, _, raw)
      if raw:find("[:\\#?]") or raw:find("^@") then return false end
      if paths.directory == "" then
        ---Make a sibling import relative and preserve a parent directory.
        ---@param name string
        paths.rewrite = function(name)
          return name == "../" and name or "./" .. name
        end
      elseif not paths.directory:find("^%.%.?/") then
        return false
      end
    end,
  },
}

rules.imports = {
  binding = Imports.require_call,
  require = Imports.require_call,
  ---Record the module or file named by this import form.
  ---@param text string
  ---@param add function
  export = function(text, add)
    local spec = text:match("^%s*export%s+%*%s+from%s*['\"]([^'\"]+)")
    if spec then add(spec, nil, nil, nil, true) end
  end,
  ---Record the module or file named by this import form.
  ---@param text string
  ---@param add function
  import = function(text, add)
    local list, spec =
      text:match("^%s*import%s+(.+)%s+from%s*['\"]([^'\"]+)['\"]")
    if not spec then return Imports.parse(text, add) end
    local name = list:match("^%*%s+as%s+([%w_$]+)")
    if name then
      add(spec, name)
      return
    end
    list = list:gsub("^type%s+", "")
    local default = list:match("^([%w_$]+)")
    if default then add(spec, default, nil, true) end
    Imports.named(spec, list:match("{(.-)}"), add)
  end,
}

rules.exports = {
  marker = "^export%f[%W]",
  named = "^%s*export%s+",
  default = "^%s*export%s+default%s+",
  default_alias = "default",
  default_name = "^export%s+default%s+([%w_$]+)%s*;?%s*$",
  list = "^export%s*{(.-)}%s*;?%s*$",
  item = "^%s*([%w_$]+)",
  rename = "%s+as%s+([%w_$]+)",
  scope = "^module%.exports%s*=%s*([%w_$]+)%s*;?%s*$",
}

rules.factories =
  { createElement = { receiver = "document", type = "HTMLElement" } }
rules.returns = { keyword = "return", stop = "^(.-)%s*[;}]" }
rules.literals = { array = "Array", object = "Object" }

---Extract declarations using JavaScript's brace and function conventions.
---@param s slp.scanner
function rules.extract(s) braces.extract(s, { property_methods = true }) end

---Functions can also expose properties and methods on the function object.
---In interfaces, a top-level assignment declares a member of that object.
---@param s slp.scanner
---@param token slp.token
function rules.declaration(s, token)
  if not s.interface or #s.blocks > 0 or token.role ~= "name" then return end
  local i = 1
  while i < 16 and s:peek(i).text == "." do
    local field = s:peek(i + 1)
    if field.role ~= "name" and not s.rules.symbols[field.text] then return end
    i = i + 2
  end
  if i == 1 or s:peek(i).text ~= "=" then return end
  local value = s:peek(i + 1)
  if value.text == "=" or value.text == ">" or value == s.eof then return end
  local owner = token.text
  for _ = 1, i - 3, 2 do
    s:take()
    owner = owner .. "." .. s:take().text
  end
  s:take()
  local name = s:take()
  s:take()
  if value.role == "function" then
    s:take()
    if s:peek().role == "name" then s:take() end
    s:signature(s:emit(name, "method", owner))
  else
    s:emit(name, "property", owner)
  end
end

---Template strings and function expressions have language-specific syntax.
---@param text string
function rules.argument_type(text)
  if text:sub(1, 1) == "`" then return "string" end
  if
    text:find("^function%f[%W]")
    or text:find("^%b()%s*=>")
    or text:find("^[%a_$][%w_$]*%s*=>")
  then
    return "Function"
  end
end

rules.directory_modules = { index = true }
rules.instance_fields = "."
rules.receivers = { this = "owner", super = "base" }
rules.receiver_identifier = "[%w_$\128-\255]"
rules.construction = {
  patterns = { "%f[%w_]new%s+" },
  separators = { ["."] = true },
  kinds = { "class" },
  method = "constructor",
  exclude = { "%f[%w_]abstract%s+class%f[%W]" },
  identifier = rules.receiver_identifier,
}

rules.constructors = { "^new%s+([%w_.$]+)" }
rules.bases = { extends = true, implements = true }
rules.interpolation = {
  { quotes = { "`" }, escape = "\\", { "${", "}" } },
}

rules.interface = {
  extension = "d.ts",
  ---Choose a collision-free interface file name for this declaration.
  ---@param name string
  filename = function(name)
    -- Keep primitive types distinct from constructors on case-insensitive disks.
    if name == "number" or name == "boolean" or name == "string" then
      return "primitive-" .. name
    end
    return name
  end,
  block = { "/**", "*/", true },
  ignore = "^[};]+$",
  explicit_constructors = true,
  preserve_documentation = true,
  ---Normalize the captured interface declaration before indexing it.
  ---@param tag slp.tag
  finish = function(tag)
    if tag.kind == "constructor" and tag.documentation then
      local details = {}
      for name, description in
        tag.documentation:gmatch("\n@param ([%w_$]+) ([^\n]+)")
      do
        details[name] = description
      end
      if next(details) then
        tag.documentation = tag.documentation:match("^(.-)\n@param ")
        tag.parameters = {}
        require("plugins.slp.analysis.locals").parameters(
          tag.signature,
          function(text)
            local name = text:match("^%.?%.?%.?([%w_$]+)")
            if name then
              table.insert(
                tag.parameters,
                { name = name, documentation = details[name] }
              )
            end
          end
        )
      end
    end
    if tag.kind == "object" and tag.inherits then
      tag.inherits = tag.inherits:gsub("%s*&%s*", ",")
    end
  end,
  forms = {
    { "namespace", "declare namespace $name {", "}" },
    { "interface", "interface $name {", "}" },
    { "constant", "const $name: $result;" },
    { "function", "function $name$args: $result;", static = true },
    { "field", '["$name"]: $result;' },
    { "object", "declare const $name: $base & {", "};" },
    { "object", "declare const $name: {", "};" },
    { "class", "declare class $name extends $base {", "}" },
    { "class", "declare class $name {", "}" },
    { "function", "declare function $name$args: $result;" },
    { "variable", "declare var $name: $result;" },
    { "constructor", "$name$args;" },
    { "method", "static $name$args: $result;", static = true },
    { "property", "static $name: $result;", static = true },
    { "method", "$name$args: $result;" },
    { "property", "$name: $result;" },
  },
}

return rules
