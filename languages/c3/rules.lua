---Describe C3 modules, declarations, imports and static access.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

---C3 accepts several module paths in a single import. Parent imports also
---expose the declarations of their submodules.
---@param text string
---@param add function
local function imports(text, add)
  local paths = text:match("^%s*import%s+([^;]+)")
  if not paths then return end
  for part in paths:gmatch("[^,]+") do
    local module = part:match("^%s*([%w_:]+)")
    if module then add(module) end
  end
end

---A submodule can be used by its short name when its parent is imported.
---@param full string
---@param query slp.query
local function visible_module(full, query)
  if full == query.namespace or full == "std.core" then return true end
  local path = full:gsub("%.", "::")
  while path and query.included do
    if query.included[path] then return true end
    path = path:match("^(.*)::[^:]+$")
  end
end

---Read the module required to make a declaration visible.
---@param path string
local function requirement(path)
  if path == "std" or path == "std::core" or path:find("^std::core::") then
    return
  end
  local alternatives = {}
  local parent = path:match("^(.*)::")
  while parent do
    alternatives[#alternatives + 1] = parent
    parent = parent:match("^(.*)::")
  end
  return {
    module = path,
    statement = "import " .. path .. ";",
    alternatives = alternatives,
  }
end

---Finish the declaration with its module and visibility information.
---@param tag slp.tag
---@param item table
local function finish(tag, item)
  if item.kind == "module" then
    local path = item.module and item.module .. "::" .. item.name or item.name
    local name = path:match("([^:]+)$")
    tag.col = tag.col + #tag.name - #name
    tag.name = name
    tag.container = path:gsub("::", ".")
    tag.scope = tag.container:match("^(.*)%.")
    tag.extra.requires = requirement(path)
  elseif item.owner or item.receiver then
    if item.receiver then
      item.owner = item.receiver .. "*"
      tag.scope = item.owner
    elseif item.arguments then
      item.owner = item.owner .. "[" .. item.arguments .. "]"
      tag.scope = item.owner
    end
    -- A method can extend a type declared in a different module. C3
    -- supplies the first argument at the call site, whatever its spelling.
    tag.signature = "(" .. (tag.signature:match("^%([^,%)]+,%s*(.*)$") or ")")
  end
  if item.args then
    local owner = item.owner and item.owner .. "." or ""
    local result = item.result and item.result .. " " or ""
    tag.declaration = result .. owner .. tag.name .. tag.signature
  end
  if not tag.documentation then return end
  local summary = {}
  for line in (tag.documentation .. "\n"):gmatch("(.-)\n") do
    local param = line:match("^@param%s+(.+)")
    local name, desc
    if param then
      name, desc = param:gsub("^%b[]%s*", ""):match("^([%w_]+)%s*:%s*(.+)")
    end
    if name then
      tag.parameters = tag.parameters or {}
      table.insert(
        tag.parameters,
        { name = name, documentation = desc:gsub('^["`](.-)["`]$', "%1") }
      )
    else
      summary[#summary + 1] = line:gsub("^@(%w+)%s+", "**%1** ")
    end
  end
  tag.documentation = table.concat(summary, "\n")
end

local forms = {
  { "module", "module $module::$name;", "" },
  { "module", "module $name;", "" },
  { "constant", "const $result $name;" },
  { "constant", "const $name;" },
  { "constant", "excuse $name;" },
}
for _, keyword in ipairs {
  "struct",
  "bitstruct",
  "enum",
  "union",
  "alias",
  "typedef",
  "interface",
  "constset",
} do
  forms[#forms + 1] = { "type", keyword .. " $name;", "" }
end
for _, keyword in ipairs { "fn", "macro" } do
  for _, result in ipairs { "$result ", "" } do
    forms[#forms + 1] =
      { "method", keyword .. " " .. result .. "$owner[$arguments].$name$args;" }
    forms[#forms + 1] =
      { "method", keyword .. " " .. result .. "$receiver*.$name$args;" }
    forms[#forms + 1] =
      { "method", keyword .. " " .. result .. "$owner.$name$args;" }
    forms[#forms + 1] =
      { "function", keyword .. " " .. result .. "$name$args;" }
  end
end

---Skip an optional result type and distinguish a receiver from a module
---qualifier. Leave the next declaration untouched on incomplete input.
---@param s slp.scanner
---@param keyword slp.token
local function callable_head(s, keyword)
  local nesting = 0
  for i = 1, 64 do
    local t = s:peek(i)
    if t == s.eof or t.text == ";" then return end
    if t.text == "{" then nesting = nesting + 1 end
    if t.text == "}" then
      if nesting == 0 then return end
      nesting = nesting - 1
    end
    if t.text == "(" then
      if i < 2 then return end
      local name = s:peek(i - 1)
      local start = i - 1
      if start > 1 and s:peek(start - 1).text == "@" then
        start = start - 1
        local prefix = s:peek(start)
        if not name.text:match("^[_%a][_%w]*$") then return end
        name = {
          text = "@" .. name.text,
          line = prefix.line,
          col = prefix.col,
          role = "name",
        }
      elseif name.role ~= "name" then
        return
      end
      local receiver
      if start > 2 and s:peek(start - 1).text == "." then
        start = start - 2
        receiver = s:peek(start).text
        if s.scope then receiver = s.scope .. "." .. receiver end
      end
      local result = {}
      for j = 1, i - 1 do
        local token = s:take()
        if j < start then result[#result + 1] = token.text end
      end
      return name, receiver, #result > 0 and table.concat(result) or nil
    end
    if t.text == keyword.text then return end
  end
end

---Recognize the start of a constant declaration.
---@param s slp.scanner
local function constant_head(s)
  for i = 2, 48 do
    local t = s:peek(i)
    if t == s.eof then return end
    if t.text == ";" or t.text == "=" then
      if s:peek(i - 1).role ~= "name" then return end
      local types = {}
      for j = 1, i - 2 do
        types[j] = s:take().text
      end
      return s:take(),
        nil,
        #types > 0 and table.concat(types) or nil,
        "constant"
    end
  end
end

local each = {
  open = "(",
  close = ")",
  body = "{",
  separators = { [":"] = true },
  typed = true,
  skip = { ["&"] = true },
}

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.c3.packages",
    env = { "C3_LIB", "C3_HOME/lib" },
    unix = { "/usr/local/lib/c3", "/usr/lib/c3" },
    files = { "?.c3i", "?.c3" },
    folders = { "?" },
    names = Search.qualified,
    member = Search.members("c3", "c3i"),
    interface = Search.members("c3i"),
  },
  loops = { foreach = each, foreach_r = each },
  embeddings = require("plugins.slp.languages.c.rules").embeddings,
  module_namespace = true,
  namespace_completion = { root = true, allow = visible_module },
  import_context = Imports.root_context(
    "[;{}]",
    { import = true, module = true }
  ),
  interface = {
    extension = "c3i",
    relative_owners = true,
    block = { "<*", "*>" },
    forms = forms,
    finish = finish,
  },
  inferred_types = { var = true },
  imports = { import = imports },
  doc_comments = {
    blocks = { { "<*", "*>" } },
    markers = { "@" },
    ---Remove contract delimiters and the quotation marks around prose.
    ---@param text string
    normalize = function(text)
      return text
        :gsub("^<%*%s*", "")
        :gsub("%s*%*>$", "")
        :gsub('^(@param.-:%s*)"([^"]*)"$', "%1%2")
        :gsub('^(@return%s+)"([^"]*)"$', "%1%2")
    end,
    tags = {
      param = {
        "Describe an argument and optionally specify its direction.",
        '<* @param [in] text : "The input to split." *>',
        target = "parameter",
        param_pattern = "^([%w_]+)%s*:%s*(.*)",
        prefixes = { "%s*%b[]%s+", "%s+" },
      },
      ["return"] = {
        "Describe a successful result.",
        '<* @return "The number of lines." *>',
        summary = "Returns",
      },
      require = {
        "Check a precondition at the call site.",
        "<* @require count > 0 *>",
      },
      ensure = { "Check a condition on return.", "<* @ensure return >= 0 *>" },
    },
  },
  allow_bare = Access.explicit_members,
  name = "C3",
  style = "typed",
  package_keyword = "module",
  types = "struct bitstruct union enum interface alias typedef constset",
  extra_patterns = {
    { pattern = "<%*>", type = "punct" },
    { pattern = { "<%*", "%*>" }, type = "comment" },
  },
  declaration_heads = {
    fn = callable_head,
    macro = callable_head,
    const = constant_head,
  },
  receiver_parameters = { self = true },
  control = "return if else do switch while for foreach foreach_r case try catch",
  comment = "//",
  block = { "/*", "*/" },
}
