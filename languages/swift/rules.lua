---Configure Swift declarations and string interpolation with raw delimiters.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

---Derive the matching interpolation delimiters from the literal prefix.
---@param before string
local function delimiters(before)
  local hashes = before:match("(#+)$")
  if not hashes then return true end
  return { { "\\" .. hashes .. "(", ")" } }
end

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      project.add(".build/checkouts", nil, ".", "Sources")
    end,
    env = { "SDKROOT/usr/lib/swift", "SWIFT_ROOT/lib/swift" },
    files = { "?.swiftinterface" },
    folders = { "?.swiftmodule", "Sources/?", "?" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
    ---Translate the import spelling into candidate dependency names.
    ---@param spec string
    package_names = function(spec) return { Search.dotted(spec) } end,
    ---Check whether a file belongs to the imported module.
    ---@param name string
    member = function(name)
      return name:match("%.swift$")
        or name:match("%.swiftinterface$")
          and not name:match("%.private%.swiftinterface$")
    end,
    interface = Search.members("swiftinterface"),
  },
  loops = {
    ["for"] = {
      body = "{",
      separators = { ["in"] = true },
      skip = { ["("] = true, [")"] = true },
      ignore = { _ = true },
    },
  },
  construction = {
    kinds = { "class", "struct" },
    method = "init",
    declare = true,
    direct = true,
  },
  interface = {
    extension = "swift",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "import", "import $module" },
      { "type", "extension $name {", "}" },
      { "method", "static func $name$args -> $result", static = true },
      { "property", "static var $name: $result", static = true },
      { "class", "class $name : $base {", "}" },
      { "class", "class $name {", "}" },
      { "module", "object $name {", "}" },
      { "function", "func $name$args -> $result" },
      { "property", "var $name: $result" },
    },
  },
  static_modifiers = { static = true, class = true },
  accessors = {
    ["."] = { members = "receiver" },
    ["?."] = { receiver = "instance", members = "instance" },
  },
  quotes = { { '"""', '"""', "\\" } },
  interpolation = {
    {
      quotes = { '"""', '"' },
      select = delimiters,
      escape = "\\",
      { "\\(", ")" },
    },
  },
  returns = {
    keyword = "return",
    stop = "^(.-)%s*[;}]",
    patterns = { "^([%u][%w_.]*)%s*%b()$" },
  },
  parameter_labels = true,
  imports = { import = true },
  keyword_separator = ":",
  ---Identify the name of an argument supplied by keyword.
  ---@param text string
  keyword_name = function(text)
    local label = text:match("^([%w_]+)[%s:]")
    if label ~= "_" then return label end
  end,
  generics = true,
  literals = {
    string = "String",
    array = "Array",
    object = "Dictionary",
    integer = "Int",
    float = "Double",
    boolean = "Bool",
  },
  bases = { [":"] = true },
  receivers = { self = "owner", super = "base" },
  dynamic_returns = { Self = true },
  doc_comments = {
    lines = { "///" },
    blocks = { { "/**", "*/", "^%*?%s*" } },
    markers = { "- " },
    ---Read individual and grouped parameter bullets using the internal
    ---argument name shared by the declaration and documentation.
    ---@param text string
    ---@param state table
    normalize = function(text, state)
      if text == "- Parameters:" then
        state.group = true
        return ""
      end
      local name, detail = text:match("^%- ([%w_]+):%s*(.*)")
      if name == "Returns" or name == "Throws" or name == "Note" then
        state.group = nil
        return "@" .. name .. " " .. detail
      end
      if name and state.group then
        return "@Parameter " .. name .. ": " .. detail
      end
      if text:match("^%- ") then state.group = nil end
      return text:gsub("^%- Parameter ", "@Parameter ")
    end,
    tags = {
      Parameter = {
        "Document one parameter using its internal name.",
        "/// - Parameter text: The input to split.",
        target = "parameter",
        param_pattern = "^([%w_]+):%s*(.+)",
      },
      Parameters = {
        "Group multiple parameter descriptions.",
        "/// - Parameters:\n///   - text: The input to split.\n///   - limit: Maximum number of lines.",
      },
      Returns = {
        "Describe the value returned.",
        "/// - Returns: The number of lines.",
        summary = "Returns",
      },
      Throws = {
        "Describe errors the caller must handle.",
        "/// - Throws: ReadError if the path cannot be opened.",
        summary = "Throws",
      },
      Note = {
        "Highlight a usage detail.",
        "/// - Note: Empty lines are retained.",
        summary = "Note",
      },
    },
  },
  allow_bare = Access.implicit_members,
  name = "Swift",
  conditionals = {
    marker = "#",
    ["if"] = "skip",
    ["elseif"] = "skip",
    error = "skip",
    warning = "skip",
    sourceLocation = "skip",
  },
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "func",
  blocks = "braces",
}
