---Track Python indentation, imports, class members and formatted strings.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local rules = {
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      for _, env in ipairs { ".venv", "venv" } do
        project.add(env .. "/Lib/site-packages")
        project.add(env .. "/lib", nil, "^python3%.%d+t?$", "site-packages")
      end
    end,
    env = {
      "PYTHONPATH",
      "VIRTUAL_ENV/Lib/site-packages",
      "CONDA_PREFIX/Lib/site-packages",
    },
    ---Add search roots appropriate to the platform and environment.
    ---@param add function
    ---@param platform string
    ---@param getenv function
    ---@param variants? function
    roots = function(add, platform, getenv, variants)
      if platform == "Windows" or not variants then return end
      ---Add package directories for the interpreter prefix.
      ---@param prefix string
      local function packages(prefix)
        if prefix then
          variants(prefix .. "/lib", "^python3%.%d+t?$", "/site-packages")
        end
      end
      packages(getenv("VIRTUAL_ENV"))
      packages(getenv("CONDA_PREFIX"))
      local home = getenv("HOME")
      if home then packages(home .. "/.local") end
      packages("/usr/local")
      packages("/usr")
      add("/usr/lib/python3/dist-packages")
    end,
    files = { "?.pyi", "?.py", "?/__init__.pyi", "?/__init__.py" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if spec:match("^[%w_][%w_%.]*$") then return Search.dotted(spec) end
    end,
    probe = {
      args = {
        "-I",
        "-S",
        "-c",
        "import sysconfig; print(sysconfig.get_path('purelib')); print(sysconfig.get_path('stdlib'))",
      },
      parse = Search.lines,
    },
  },
  loops = {
    ["for"] = {
      separators = { ["in"] = true },
      skip = {
        ["("] = true,
        [")"] = true,
        ["["] = true,
        ["]"] = true,
        ["*"] = true,
      },
      ---Check the text before the loop keyword to exclude unrelated uses.
      ---@param s slp.scanner
      ---@param head slp.token
      when = function(s, head)
        local before = s.lines[head.line]:sub(1, head.col - 1)
        return before:match("^%s*$") or before:match("^%s*async%s+$")
      end,
    },
  },
  construction = {
    kinds = { "class" },
    method = "__init__",
    direct = true,
    ---Select the receiver arguments to add or omit at this call site.
    ---@param tag slp.tag
    arguments = function(tag)
      if tag.receiver then return "remove" end
    end,
  },
  name = "Python symbols",
  callable_members = { ["function"] = true, method = true },
  reference_imports = true,
  branches = {
    indent = true,
    ["if"] = "open",
    elif = "next",
    ["else"] = "else",
  },
  literals = {
    string = "str",
    array = "list",
    object = "dict",
    integer = "int",
    float = "float",
    boolean = "bool",
  },
  imports = {
    import = true,
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    from = function(text, add)
      local spec, list =
        text:match("^%s*from%s+([%w_.]+)%s+import%s+%(?([%w_,%s*]+)")
      Imports.named(spec, list, add)
    end,
  },
  patterns = {
    { pattern = "#.*", type = "comment" },
    { pattern = { '"""', '"""', "\\" }, type = "literal" },
    { pattern = { "'''", "'''", "\\" }, type = "literal" },
    { pattern = { '"', '"', "\\" }, type = "literal" },
    { pattern = { "'", "'", "\\" }, type = "literal" },
    { pattern = "[%a_][%w_]*", type = "name" },
    { pattern = "%s+", type = "space" },
    { pattern = "[(){}%[%].:=,;]", type = "punct" },
  },
  symbols = {
    def = "def",
    class = "class",
    ["if"] = "control",
    ["for"] = "control",
    ["while"] = "control",
    ["return"] = "control",
  },
}

---Collect declarations, local bindings and references by indentation level.
---@param s slp.scanner
function rules.extract(s)
  local line, indent, depth = 0, 0, 0
  while s:peek() ~= s.eof do
    local token = s:peek()
    local first = token.line ~= line and depth == 0
    if first then
      indent = #s.lines[token.line]:match("^[ \t]*")
      while #s.blocks > 0 and indent <= s.blocks[#s.blocks].indent do
        s:close({ line = token.line, col = 1 })
      end
    end
    line = token.line
    s:take()
    if token.role == "def" or token.role == "class" then
      if s:peek().role == "name" then
        local kind = token.role == "class" and "class"
          or (s.owner and s.owner.kind == "class" and "method" or "function")
        local tag = s:emit(s:take(), kind)
        if kind == "class" then
          if s.rules.bases[s:peek().text] then s:bases(tag, s:take().text) end
        elseif
          s:signature(tag)
          and s:peek().text == "-"
          and s:peek(2).text == ">"
        then
          s:take()
          s:take()
          if s:peek().role == "name" then tag.typeref = s:take().text end
        end
        if s:peek().text == ":" then
          require("plugins.slp.protocol.documentation").docstring(
            tag,
            s.lines,
            s:peek().line + 1
          )
        end
        s:open(tag)
        if kind == "method" then
          local previous = s.lines[tag.line - 1] or ""
          if previous:match("^%s*@staticmethod%f[%W]") then
            tag.receiver = nil
          elseif previous:match("^%s*@classmethod%f[%W]") then
            tag.receiver = "cls"
          end
        end
        s.blocks[#s.blocks].indent = indent
      end
    elseif token.text == "(" or token.text == "[" or token.text == "{" then
      depth = depth + 1
    elseif token.text == ")" or token.text == "]" or token.text == "}" then
      depth = math.max(0, depth - 1)
    elseif
      first
      and token.role == "name"
      and not s:instance_field(token)
      and (
        s:peek().text == ":" or s:peek().text == "=" and s:peek(2).text ~= "="
      )
    then
      local tag = s:emit(
        token,
        s.owner and s.owner.kind == "class" and "field" or "variable"
      )
      tag.write = tag.kind == "variable"
      if s:peek().text == ":" and s:peek(2).role == "name" then
        tag.typeref = s:peek(2).text
      end
    elseif token.role == "name" and s:peek().text == "(" then
      s:reference(token)
    end
  end
  while #s.blocks > 0 do
    s:close({ line = #s.lines, col = #s.lines[#s.lines] + 1 })
  end
end

rules.bases = { ["("] = ")" }
rules.base_arguments = { "[", "]" }
rules.exports =
  { list = "^__all__%s*=%s*%[(.-)%]", item = [=[^%s*['"]([%w_]+)['"]]=] }
rules.returns = { keyword = "return", patterns = { "^([%u][%w_.]*)%s*%b()$" } }
rules.directory_modules = { __init__ = true }
rules.receiver_parameters = { self = true, cls = true }
rules.receiver_union = { separator = "|", skip = { None = true } }
rules.allow_bare = Access.explicit_members
rules.accessors = {
  ["."] = {
    classify = true,
    ---Select the receiver arguments to add or omit at this call site.
    ---@param tag slp.tag
    ---@param query slp.query
    arguments = function(tag, query)
      if not tag.receiver or tag.implicit then return end
      if tag.receiver == "cls" or query.receiver_kind == "instance" then
        return "remove"
      end
      return "keep"
    end,
  },
}

rules.receivers = { super = "base" }
rules.keyword_separator, rules.keyword_suffix = "=", "="

---Read a named argument from a Python call.
---@param text string
function rules.keyword_name(text) return text:match("^([%a_][%w_]*)") end

rules.instance_fields = "."

---Recognize string prefixes that enable formatted expressions.
---@param before string
local function formatted(before)
  local prefix = (before:match("([%w_]+)$") or ""):lower()
  return prefix:match("^[ft]r?$") or prefix:match("^r[ft]$")
end

rules.interpolation = {
  {
    quotes = { '"""', "'''", '"', "'" },
    select = formatted,
    escapes = { "{{" },
    { "{", "}", format = "[:!]", nested = true },
  },
}

rules.interface = {
  extension = "pyi",
  block = { '"""', '"""' },
  module_file = true,
  ---Map an imported module name to a source file.
  ---@param module string
  file_by_import = function(module) return module end,
  ---Derive the import name from the interface file stem.
  ---@param stem string
  finish_file = function(stem)
    if stem == "builtins" or stem:find("^%u") then return end
    return { module = stem, statement = "import " .. stem }
  end,
  ignore = "^%.%.%.$",
  after = true,
  ---Classify functions declared inside an owner as methods.
  ---@param tag slp.tag
  finish = function(tag)
    if tag.kind == "coroutine" then tag.kind = "function" end
    if
      tag.kind == "function"
      and tag.scope
      and tag.scope
        ~= (tag.extra.requires and tag.extra.requires.module:match("[^.]+$"))
    then
      tag.kind = "method"
      tag.signature =
        tag.signature:gsub("^%(self, ", "("):gsub("^%(self%)", "()")
    end
  end,
  forms = {
    { "import", "from $module import $name" },
    { "class", "class $name($base):", "" },
    { "class", "class $name:", "" },
    { "function", "def $name$args -> $result:" },
    { "coroutine", "async def $name$args -> $result:" },
    { "property", "$name: $result" },
  },
}

return rules
