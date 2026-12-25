---Describe Ruby declarations, imports and interpolated expressions.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local Strings = require "plugins.slp.scanners.strings"
local Imports = require "plugins.slp.analysis.imports"

local member = { members = "receiver" }
local heredoc = [=[<<[%-%~]?(["'`]?)([%a_][%w_]*)%1%s*;?%s*$]=]

---Find the matching terminator for a Ruby literal.
---@param id string
local function terminator(id) return "^%s*" .. id .. "%s*$" end

local spec = {
  file_paths = {
    {
      "%f[%w_]require_relative%s*%(?%s*",
      "%f[%w_]load%s*%(?%s*",
      reject = "#%{",
      trailing = "%)%s*$",
    },
    {
      "%f[%w_]require%s*%(?%s*",
      reject = "#%{",
      trailing = "%)%s*$",
      ---Set search roots and insertion rules for this path operand.
      ---@param partial string
      configure = function(_, partial) return partial:find("^%.%.?/") ~= nil end,
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.ruby.gems",
    literal = Search.members("rb"),
    env = { "RUBYLIB" },
    ---Add search roots appropriate to the platform and environment.
    ---@param platform string
    ---@param variants? function
    roots = function(_, platform, _, variants)
      if variants and platform ~= "Windows" then
        variants("/usr/local/lib/ruby", "^%d+%.%d+%.%d+$")
        variants("/usr/lib/ruby", "^%d+%.%d+%.%d+$")
      end
    end,
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if spec:match("%.rb$") then return spec end
      return { spec .. ".rb", "lib/" .. spec .. ".rb" }
    end,
  },
  loops = {
    ["for"] = { separators = { ["in"] = true }, block = "outer" },
    ["do"] = { open = "|", separators = { ["|"] = true }, block = true },
  },
  construction = {
    kinds = { "class" },
    method = "initialize",
    member_call = "new",
  },
  interface = {
    extension = "rbs",
    comment = "#",
    ignore = "^end$",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "class" and tag.name:find("::", 1, true) then
        local owner, name = tag.name:match("^(.*)::([%w_]+)$")
        if owner then
          tag.scope = owner:gsub("::", ".")
          tag.col = tag.col + #owner + 2
          tag.name, tag.container = name, tag.scope .. "." .. name
          tag.extra.static = true
        end
      end
      if tag.kind == "method" and not tag.scope then tag.kind = "function" end
    end,
    forms = {
      { "class", "class $name < $base", "end" },
      { "class", "class $name", "end" },
      { "method", "def self.$name: $signature -> $result", static = true },
      { "method", "def $name: $signature -> $result" },
    },
  },
  accessors = { ["."] = member, ["&."] = member, ["::"] = member },
  type_receiver = "self",
  receiver_union = {
    separator = "|",
    unwrap = "^%((.*)%)$",
    skip = { ["nil"] = true },
  },
  static_scopes = { object = true },
  ---Check whether this keyword introduces a type scope.
  ---@param word string
  ---@param s slp.scanner
  type_block = function(word, s)
    if word ~= "class" or s:peek().text ~= "<" then return end
    if s:peek(2).text == "<" and s:peek(3).text == "self" then
      s:take()
      s:take()
      s:take()
      return true
    end
  end,
  library_static = false,
  ---Identify a type member from the source declaration.
  ---@param tag slp.tag
  is_static = function(tag)
    if tag.declaration then
      return tag.declaration:match("def%s+[%w_]+%.") ~= nil
    end
  end,
  quotes = { { "`", "`", "\\" } },
  embeddings = Strings.heredoc(heredoc, terminator),
  interpolation = {
    {
      quotes = { '"', "`" },
      escape = "\\",
      { "#{", "}" },
      { "#@", names = true },
      { "#$", names = true },
    },
  },
  imports = {
    require = Imports.source,
    require_relative = Imports.source,
    load = Imports.source,
  },
  bases = { ["<"] = true },
  receivers = { self = "owner", super = "base" },
  returns = { keyword = "return" },
  constructors = { "^([%w_:]+)%.new%f[%W]" },
  doc_comments = {
    lines = { "#" },
    markers = { "@" },
    ---YARD allows the argument type on either side of its name.
    ---@param text string
    normalize = function(text)
      return text
        :gsub("^@param%s+%[([^%]]+)%]%s+", "@param {%1} ")
        :gsub("^@param%s+([%w_]+)%s+%[([^%]]+)%]%s*", "@param {%2} %1 ")
        :gsub("^@return%s+%[([^%]]+)%]", "@return {%1}")
    end,
    tags = {
      param = {
        "Describe a parameter with an optional type list.",
        "# @param [String] text The input to split.",
        target = "parameter",
        param_pattern = "^([%w_]+)%s+(.+)",
        prefixes = { "%s+%b[]%s+", "%s+" },
      },
      ["return"] = {
        "Document the type and meaning of the result.",
        "# @return [Array<String>] The lines of input.",
      },
      raise = {
        "Describe an exception and its cause.",
        "# @raise [ArgumentError] If the path is empty.",
      },
      yieldparam = {
        "Document an argument passed to the block.",
        "# @yieldparam [String] line The next line.",
      },
      example = {
        "Show a call and the expected result.",
        '# @example\n#   split("a") #=> ["a"]',
      },
      see = { "Link to a related method.", "# @see String#lines" },
      deprecated = {
        "Suggest a replacement method.",
        "# @deprecated Use {#lines} instead.",
      },
    },
  },
  allow_bare = Access.implicit_members,
  name = "Ruby",
  style = "code",
  literals = {
    string = "String",
    array = "Array",
    object = "Hash",
    integer = "Integer",
    float = "Float",
  },
  comment = "#",
  functions = "def",
  blocks = "end",
}

local delimiters = {
  { "{", "}" },
  { "(", ")" },
  { "[", "]" },
  { "<", ">" },
  { "/", "/" },
  { "|", "|" },
}
Strings.paired(spec, { "%Q", "%W", "%x" }, delimiters, true)
Strings.paired(spec, { "%q", "%w" }, delimiters, false)

---Limit string completion to Ruby interpolation contexts.
---@param doc core.doc
---@param line integer
---@param col integer
function spec.string_context(doc, line, col)
  local quote, body = Strings.labelled(doc, line, col, heredoc, terminator)
  if quote == "'" or quote == false then return false end
  if quote then return spec.interpolation[1], body end
end

return require("plugins.slp.scanners.language").build(spec)
