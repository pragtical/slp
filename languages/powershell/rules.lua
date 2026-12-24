---Configure PowerShell commands, variable access and module imports.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
local Access = require "plugins.slp.analysis.access"
local External = require "plugins.slp.languages.sh.completions"
local Languages = require "plugins.slp.protocol.languages"

local variables = {
  variable = true,
  parameter = true,
  ["local"] = true,
  literal = true,
}

---Decide which variable declarations are visible to this query.
---@param tag slp.tag
---@param query slp.query
local function visible(tag, query)
  if tag.name:lower() ~= "this" then return true end
  local owner = query.owner
  return owner
    and (owner.kind == "method" or owner.kind == "constructor")
    and not Access.static(owner, Languages.rules_for(query.language))
end

local parse_import = Imports.literal(
  "^%s*[%a%-]+%s+['\"]?([%w_./%-]+)",
  "^%s*%.%s+['\"]?([%w_./%-]+)"
)

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*%.%s+",
      "^%s*import%-module%s+",
      fold = true,
      backslash = true,
      bare = "[%w_+./\\%-]*",
      reject = "%$",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.powershell.modules",
    literal = Search.members("psm1", "ps1"),
    files = { "?" },
    relative = true,
    env = { "PSModulePath" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if spec:match("%.psm?1$") then return spec end
      return { spec .. "/" .. spec .. ".psm1", spec .. ".psm1" }
    end,
  },
  imports = { ["import-module"] = parse_import, ["."] = parse_import },
  loops = {
    foreach = {
      open = "(",
      prefix = { ["$"] = true },
      separators = { ["in"] = true },
    },
  },
  commands = {
    kinds = { ["function"] = true },
    fold = true,
    observe = true,
    path = true,
    external = External.lookup,
    option = "^%-[%w_%.%-]*$",
    suffix = "^[%w_%.%-]*()",
    quotes = { ['"'] = true, ["'"] = true },
    escape = "`",
    literal = "'",
    separators = {
      [";"] = true,
      ["|"] = true,
      ["&"] = true,
      ["("] = true,
      ["{"] = true,
    },
    ---Extract the invoked command from its argument list.
    ---@param args string[]
    command = function(args)
      local name = args[1]:lower()
      return name == "cd" and "set-location" or name
    end,
    ---Offer switches applicable to this invocation and its existing arguments.
    ---@param tag slp.tag
    ---@param doc core.doc
    ---@param used table
    ---@param offer function
    options = function(tag, doc, used, offer)
      for name in (tag.signature or ""):gmatch("%$([%w_]+)") do
        offer(
          "-" .. name,
          "Bind the `$" .. name .. "` parameter of `" .. tag.name .. "`.",
          60
        )
      end
    end,
  },
  ---Choose the syntax identifier used in Markdown examples.
  code_fence = function() return "ps1" end,
  construction = {
    patterns = { "%f[%w_]new%-object%s+", "%f[%w_]new%-object%s+%-typename%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = true,
    declare = true,
    member_call = "new",
  },
  interface = {
    extension = "ps1",
    comment = "#",
    ignore = "^[};]+$",
    block = { "<#", "#>" },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.documentation then
        tag.typeref = tag.typeref or tag.documentation:match("%.OUTPUTS\n(.+)")
        tag.documentation = tag.documentation
          :gsub("^%.SYNOPSIS\n", "")
          :gsub("\n%.OUTPUTS\n.+$", "")
        tag.documentation = tag.documentation:gsub(
          "\n%.PARAMETER ([%w_]+)\n([^\n]+)",
          function(name, description)
            tag.extra.options = tag.extra.options or {}
            tag.extra.options["-" .. name] = description
            return ""
          end
        )
        tag.declaration = tag.documentation:match("\n\n`([^\n]+)`$")
        if tag.declaration then
          tag.documentation = tag.documentation:gsub("\n\n`[^\n]+`$", "")
        end
      end
    end,
    forms = {
      { "class", "class $name {", "}" },
      { "property", "[$result] $$name" },
      { "method", "[$result] $name$args {}" },
      { "function", "function $name { param$args }" },
    },
  },
  static_modifiers = { static = true },
  display = {
    static = "::",
    ---Render the qualified name for display while keeping the lookup key
    ---unchanged.
    ---@param tag slp.tag
    ---@param scope? string
    ---@param operator string
    format = function(tag, scope, operator)
      if operator == "::" then return "[" .. scope .. "]::" .. tag.name end
    end,
  },
  ---Extract the receiver expression preceding the access operator.
  ---@param prefix string
  ---@param operator string
  receiver_expression = function(prefix, operator)
    if operator == "::" then
      if prefix:match("%$[%w_]+%s*$") then return end
      return prefix:match("%[([%w_.]+)%]%s*$") or false
    end
  end,
  method_line = "^%s*[%a%s]*%b[]%s*[%w_]+%s*%(",
  accessors = {
    ["."] = { members = "instance", receiver = "instance" },
    ["::"] = { members = "type", receiver = "type" },
    ["?."] = { members = "instance", receiver = "instance" },
  },
  quotes = { { '"', '"', "`" } },
  interpolation = {
    {
      quotes = { '"' },
      escape = "`",
      { "$(", ")", commands = true },
      { "${", "}", names = variables, library = true },
      { "$", names = variables, library = true },
    },
  },
  receivers = { this = "owner", base = "base" },
  sigil_bindings = {
    ["$"] = {
      names = variables,
      library = true,
      receiver = "this",
      accept = visible,
    },
  },
  sigil_variables = { implicit = { this = true } },
  instance_fields = ".",
  identifier = "[%a_][%w_%-]*",
  blocks = "braces",
  literals = {
    string = "String",
    array = "Array",
    object = "Hashtable",
    integer = "Int32",
    float = "Double",
    boolean = "Boolean",
  },
  name = "PowerShell",
  style = "code",
  comment = "#",
  block = { "<#", "#>" },
  functions = "function filter",
  fold = true,
  function_line = "^%s*%b[]%s*[%w_]+%s*%(",
  ---Recognize a declaration that needs more context than the shared patterns.
  ---@param s slp.scanner
  ---@param token slp.token
  ---@param text string
  declaration = function(s, token, text)
    local typ, col, name = text:match("^%s*%[([%w_.]+)%]%s*%$()([%w_]+)")
    if not name then
      col, name = text:match("^%s*%$()([%w_]+)%s*=")
    end
    if name then
      local kind = s.owner and not s.func and "field" or "variable"
      local tag = s:emit({ text = name, line = token.line, col = col }, kind)
      tag.typeref = typ or tag.typeref
    end
  end,
}
