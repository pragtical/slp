---Resolve GDScript classes, script resources and load expressions.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"

---Recognize a literal script resource path.
---@param text string
---@param add function
local function resource(text, add)
  local name, value = text:match("^%s*%w+%s+([%w_]+)%s*:?=%s*(.*)")
  value = value or text:match("^%s*(.*)")
  local path = value:match([[^preload%s*%(%s*['"]([^'"]+)]])
    or value:match([[^load%s*%(%s*['"]([^'"]+)]])
    or value:match([[^extends%s+['"]([^'"]+)]])
  if path and path:match("%.gd$") then add(path, name) end
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]preload%s*%(%s*",
      "%f[%w_]load%s*%(%s*",
      "^%s*extends%s+",
      trailing = "%)%s*$",
      ---Set search roots and insertion rules for this path operand.
      ---@param paths table
      ---@param partial string
      configure = function(paths, partial)
        if partial:sub(1, 6) == "res://" then
          paths.rooted = true
          paths.prefix = paths.directory
          paths.directory = paths.prefix:sub(7)
        end
      end,
    },
  },
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      project.add("addons", function(spec)
        local addon = spec:match("^res://addons/(.+%.gd)$")
        if addon then return { addon } end
      end)
    end,
    literal = true,
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      local path = spec:gsub("^res://", "")
      if path:match("%.gd$") then return path end
    end,
  },
  loops = {
    ["for"] = {
      line_start = true,
      block = true,
      separators = { ["in"] = true },
    },
  },
  construction = {
    kinds = { "class" },
    method = "_init",
    member_call = "new",
  },
  interface = {
    extension = "gd",
    comment = "##",
    ignore = "^[};]+$",
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "constant" then tag.signature = nil end
      if tag.kind == "signal" then tag.typeref = "Signal" end
      if tag.kind == "function" and tag.scope then tag.kind = "method" end
    end,
    forms = {
      { "class", "class $name extends $base:", "" },
      { "class", "class $name:", "" },
      { "method", "static func $name$args -> $result: pass", static = true },
      { "constant", "const $name = $signature", static = true },
      { "function", "func $name$args -> $result: pass" },
      { "property", "var $name: $result" },
      { "signal", "signal $name$args" },
    },
  },
  static_modifiers = { static = true },
  accessors = { ["."] = { members = "receiver" } },
  file_class = "class_name",
  file_base = "extends",
  instance_fields = ".",
  branches = {
    indent = true,
    ["if"] = "open",
    elif = "next",
    ["else"] = "else",
  },
  constructors = { "^([%w_.]+)%.new%s*%(" },
  returns = { keyword = "return" },
  imports = {
    var = resource,
    const = resource,
    extends = resource,
    preload = resource,
    load = resource,
  },
  literals = {
    string = "String",
    array = "Array",
    object = "Dictionary",
    integer = "int",
    float = "float",
    boolean = "bool",
  },
  bases = { extends = true, is = true },
  receivers = { self = "owner", super = "base" },
  doc_comments = {
    lines = { "##" },
    markers = { "[" },
    inline = true,
    tags = {
      param = {
        "Link to a parameter of this method.",
        "## Split [param text] into lines.",
        target = "parameter",
        repeatable = true,
      },
      method = { "Link to a method.", "## See [method Node.add_child]." },
      member = { "Link to a property.", "## Uses [member Node.name]." },
      signal = { "Refer to a signal.", "## Emits [signal Node.ready]." },
      code = {
        "Format a short code fragment.",
        "## Pass [code]true[/code] to enable this option.",
      },
    },
  },
  allow_bare = Access.implicit_members,
  name = "GDScript",
  style = "code",
  comment = "#",
  functions = "func",
  blocks = "indent",
}
