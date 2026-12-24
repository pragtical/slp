---Configure Perl variables, imports and interpolated literals.

local Search = require "plugins.slp.libraries.importsearch"
local Strings = require "plugins.slp.scanners.strings"

---Filter variable declarations by the sigil preceding each name.
---@param marker string
local function sigil(marker)
  ---@param tag slp.tag
  ---@param query slp.query
  return function(tag, query)
    local line = query.doc.lines[tag.line]
    return line and line:sub(tag.col - 1, tag.col - 1) == marker
  end
end

local heredoc = [=[<<~?%s*(["'`]?)([%a_][%w_]*)%1%s*;%s*$]=]

---Find the delimiter that ends an interpolation region.
---@param id string
local function terminator(id) return "^%s*" .. id .. "%s*$" end

local each = {
  separators = { ["("] = true },
  skip = { my = true, our = true, ["$"] = true },
  close = ")",
  body = "{",
}

local spec = {
  file_paths = {
    {
      "%f[%w_]require%s*%(?%s*",
      "%f[%w_]do%s+",
      reject = "[$@]",
      trailing = "[);]+%s*$",
    },
  },
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project) project.add("local/lib/perl5") end,
    env = {
      "PERL5LIB",
      "PERLLIB",
      "HOME/perl5/lib/perl5",
      "USERPROFILE/perl5/lib/perl5",
    },
    unix = { "/usr/share/perl5" },
    ---Add search roots appropriate to the platform and environment.
    ---@param platform string
    ---@param variants? function
    roots = function(_, platform, _, variants)
      if variants and platform ~= "Windows" then
        variants("/usr/share/perl", "^%d+%.%d+$")
      end
    end,
    files = { "?.pm" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return (Search.qualified(spec):gsub("%.pm$", "")) end,
  },
  loops = { ["for"] = each, foreach = each },
  namespace_completion = { root = true },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["::"] = true },
    kinds = { "class", "namespace" },
    method = "new",
    ---Filter members for the active receiver and operator.
    ---@param tag slp.tag
    allow = function(tag) return not tag.segment end,
  },
  interface = {
    extension = "pod",
    comment = "#",
    header = true,
    ignore = "^[};]+$",
    block = { "=pod", "=cut" },
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.documentation then
        tag.typeref = tag.documentation:match("Returns: C<(.-)>")
        tag.documentation = tag.documentation:gsub("\n?Returns: C<.->", "")
      end
    end,
    forms = {
      { "import", "use $module;" },
      { "function", "=head2 $name$args" },
    },
  },
  quotes = { { "`", "`", "\\" } },
  embeddings = Strings.heredoc(heredoc, terminator),
  interpolation = {
    {
      quotes = { '"', "`" },
      escape = "\\",
      { "${", "}", names = true, accept = sigil("$") },
      { "@{", "}", names = true, accept = sigil("@") },
      { "$", names = true, accept = sigil("$") },
      { "@", names = true, accept = sigil("@") },
    },
  },
  package_keyword = "package",
  accessors = {
    ["->"] = {
      ---Limit package access to callable declarations.
      ---@param tag slp.tag
      namespace_member = function(tag)
        return tag.kind == "function" or tag.kind == "method"
      end,
    },
  },
  blocks = "braces",
  variables = "my our state",
  sigil_bindings = {
    ["$"] = { names = true, accept = sigil("$") },
    ["@"] = { names = true, accept = sigil("@") },
    ["%"] = { names = true, accept = sigil("%") },
  },
  sigil_variables = {},
  imports = { use = true, require = true },
  name = "Perl",
  style = "code",
  comment = "#",
  functions = "sub",
}

local delimiters = {
  { "{", "}" },
  { "(", ")" },
  { "[", "]" },
  { "<", ">" },
  { "/", "/" },
  { "|", "|" },
}
Strings.paired(spec, { "qq", "qx" }, delimiters, true)
Strings.paired(spec, { "q", "qw" }, delimiters, false)

---Restrict completion to supported interpolations inside a string.
---@param doc core.doc
---@param line integer
---@param col integer
function spec.string_context(doc, line, col)
  local quote, body = Strings.labelled(doc, line, col, heredoc, terminator)
  if quote == "'" or quote == false then return false end
  if quote then return spec.interpolation[1], body end
end

return require("plugins.slp.scanners.language").build(spec)
