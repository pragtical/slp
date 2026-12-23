local Search = require "plugins.slp.importsearch"
local function delimiters(before)
  local hashes = before:match("(#+)$")
  if not hashes then return true end
  return { { "\\" .. hashes .. "(", ")" } }
end

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = function(project)
      project.add(".build/checkouts", nil, ".", "Sources")
    end,
    env = { "SDKROOT/usr/lib/swift", "SWIFT_ROOT/lib/swift" },
    files = { "?.swiftinterface" },
    folders = { "?.swiftmodule", "Sources/?", "?" },
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
    package_names = function(spec) return { Search.dotted(spec) } end,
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
    tags = {
      Parameter = {
        "Document one parameter using its internal name.",
        "/// - Parameter text: The input to split.",
        target = "parameter",
      },
      Parameters = {
        "Group multiple parameter descriptions.",
        "/// - Parameters:\n///   - text: The input to split.\n///   - limit: Maximum number of lines.",
      },
      Returns = {
        "Describe the value returned.",
        "/// - Returns: The number of lines.",
      },
      Throws = {
        "Describe errors the caller must handle.",
        "/// - Throws: ReadError if the path cannot be opened.",
      },
      Note = {
        "Highlight a usage detail.",
        "/// - Note: Empty lines are retained.",
      },
    },
  },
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
