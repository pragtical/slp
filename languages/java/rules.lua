---Describe Java imports, typed members and documentation targets.

local Access = require "plugins.slp.analysis.access"
local Imports = require "plugins.slp.analysis.imports"
local Search = require "plugins.slp.libraries.importsearch"

---Java @param carries a name and prose. Its type belongs to the declaration.
---@param tag slp.tag
local function javadoc(tag)
  if not tag.documentation then return end
  local summary = {}
  for line in tag.documentation:gmatch("[^\n]+") do
    local name, detail = line:match("^@param%s+([%w_]+)%s+(.+)")
    local exception, reason = line:match("^@throws%s+(%S+)%s+(.+)")
    if name then
      tag.parameters = tag.parameters or {}
      table.insert(tag.parameters, { name = name, documentation = detail })
    elseif exception then
      summary[#summary + 1] = "**Throws** `" .. exception .. "` " .. reason
    elseif line:find("^@return ") then
      summary[#summary + 1] = "**Returns** " .. line:sub(9)
    else
      summary[#summary + 1] = line
    end
  end
  tag.documentation = table.concat(summary, "\n\n")
end

---Collect declared exceptions for completion of documentation tags.
---@param tag slp.tag
---@param add function
local function exceptions(tag, add)
  local list = tag.declaration
    and tag.declaration:match("%)%s*throws%s+([^;{]+)")
  if not list then return end
  for name in list:gmatch("[%w_.$]+") do
    add(name, "type")
  end
end

local comments = require("plugins.slp.languages.java.comments") {
  deprecated = {
    "Identify a replacement API.",
    "/** @deprecated Use {@link #read()} instead. */",
  },
  version = { "Record a class or interface version.", "/** @version 1.2 */" },
}
comments.lines = { "///" }
comments.tags.throws.target = exceptions
comments.tags.throws.word = "[%w_.$]+"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require("plugins.slp.languages.java.packages")("java"),
    env = { "CLASSPATH", "JAVA_HOME/src" },
    files = { "?.java" },
    folders = { "?" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.owners(Search.dotted(spec)) end,
    ---Translate the import spelling into candidate dependency names.
    ---@param spec string
    package_names = function(spec) return { Search.dotted(spec) } end,
    member = Search.members("java"),
  },
  loops = {
    ["for"] = {
      open = "(",
      close = ")",
      body = "{",
      separators = { [":"] = true },
      typed = true,
      qualifier = ".",
      skip = { var = true, final = true },
    },
  },
  namespace_completion = { root = true },
  constructor_params = true,
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class", "record" },
    method = true,
    declare = true,
    exclude = { "%f[%w_]abstract%s+class%f[%W]" },
  },
  comment_types = {
    leaders = { "^%s*/%*%*+%s*@", "^%s*%*%s*@", "^%s*@" },
    fields = { throws = true, exception = true },
  },
  interface = {
    extension = "java",
    explicit_constructors = true,
    finish = javadoc,
    block = { "/**", "*/", true },
    header = true,
    ignore = "^[};]+$",
    forms = {
      { "import", "import $module;" },
      { "class", "public class $name extends $base {", "}" },
      { "class", "public class $name {", "}" },
      { "interface", "public interface $name extends $base {", "}" },
      { "interface", "public interface $name {", "}" },
      { "method", "public static $result $name$args;", static = true },
      { "constant", "public static final $result $name;", static = true },
      { "field", "public static $result $name;", static = true },
      { "constructor", "public $name$args;" },
      { "method", "public $result $name$args;" },
      { "field", "public $result $name;" },
    },
  },
  static_modifiers = { static = true },
  library_static = false,
  accessors = { ["."] = { members = "receiver" } },
  inferred_types = { var = true },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    import = function(text, add)
      Imports.parse((text:gsub("^(%s*import%s+)static%s+", "%1")), add)
    end,
  },
  generics = true,
  bases = { extends = true, implements = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  package_keyword = "package",
  doc_comments = comments,
  allow_bare = Access.implicit_members,
  name = "Java",
  style = "typed",
  comment = "//",
  block = { "/*", "*/" },
  literals = { string = "String", integer = "int", float = "double" },
}
