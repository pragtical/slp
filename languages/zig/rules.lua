---Describe Zig imports, loop captures and embedded assembly.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline
local Loops = require "plugins.slp.scanners.loops"

---Bind the named captures between pipes after a loop expression.
---@param s slp.scanner
---@param bind function
local function captures(s, _, bind)
  if s:peek().text ~= "(" then return end
  local close = Loops.find(s, 2, ")")
  if not close or s:peek(close + 1).text ~= "|" then return end
  for i = close + 2, 256 do
    local token = s:peek(i)
    if token.text == "|" then return i + 1 end
    if token.role == "name" then
      if token.text ~= "_" then bind(token) end
    elseif token.text ~= "," and token.text ~= "*" then
      return
    end
  end
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "@import%s*%(%s*",
      "@embedFile%s*%(%s*",
      quotes = '"',
      trailing = "[);]+%s*$",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.zig.packages",
    literal = Search.members("zig"),
    env = { "ZIG_LIB_DIR" },
    unix = { "/usr/lib/zig", "/usr/local/lib/zig" },
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if spec:match("%.zig$") then return spec end
      return {
        spec .. "/" .. spec .. ".zig",
        spec .. "/root.zig",
        spec .. "/src/root.zig",
        spec .. ".zig",
      }
    end,
  },
  loops = { ["for"] = { targets = captures, body = "{" } },
  embeddings = {
    { open = "//", close = "\n" },
    { open = "/%*", close = "%*/" },
    { open = '%f[%w_]asm%s*%(%s*"', close = '"', resolve = assembly },
    {
      open = '%f[%w_]asm%s+volatile%s*%(%s*"',
      close = '"',
      resolve = assembly,
    },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "zig",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    ---@param item table
    ---@param stem string
    finish = function(tag, item, stem)
      local owner, name = stem:match("^(std[%w_%.]*)%.([%w_]+)$")
      if not tag.scope and name == tag.name then
        tag.scope = owner
        tag.container = stem
      end
      if tag.signature and tag.scope then
        local name = tag.scope:match("([%w_]+)$")
        local param, typ = tag.signature:match("^%(([%w_]+):%s*([^,%)]+)")
        if typ and typ:match("%f[%w_]" .. name .. "%f[^%w_]$") then
          tag.receiver = param
          tag.extra.static = false
        end
      end
    end,
    forms = {
      { "import", 'const std = @import("$module");' },
      { "module", "pub const $name = struct {", "};" },
      { "enum", "pub const $name = enum {", "};" },
      { "union", "pub const $name = union {", "};" },
      { "property", "$name: $result," },
      { "constant", "$name," },
      { "function", "pub fn $name$args $result { unreachable; }" },
      { "constant", "pub const $name: $result = $receiver;" },
      { "constant", "pub const $name = $receiver;" },
      { "variable", "pub var $name: $result = $receiver;" },
      { "variable", "pub var $name = $receiver;" },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    const = function(text, add)
      local name, spec =
        text:match('^%s*const%s+([%w_]+)%s*=%s*@import%s*%(%s*"([^"]+)"')
      if name then add(spec, name) end
    end,
  },
  type_bindings = { struct = true, enum = true, union = true },
  receiver_parameters = { self = true },
  accessors = {
    ["."] = {
      ---Filter members for the active receiver and operator.
      ---@param tag slp.tag
      ---@param query slp.query
      allow = function(tag, query)
        return query.receiver_kind ~= "type"
          or tag.kind ~= "field" and tag.kind ~= "property"
      end,
      ---Filter declarations for this form of access.
      ---@param query slp.query
      members = function(_, query)
        if query.receiver_kind == "instance" then return "instance" end
      end,
      ---Select the receiver arguments to add or omit at this call site.
      ---@param tag slp.tag
      ---@param query slp.query
      arguments = function(tag, query)
        if tag.receiver and query.receiver_kind == "instance" then
          return "remove"
        end
        return "keep"
      end,
    },
  },
  ---Identify a type member from the source declaration.
  ---@param tag slp.tag
  is_static = function(tag)
    if tag.signature and not tag.library then
      return not tag.receiver
        and not tag.signature:match(
          "^%([^,]*:%s*%*?[%w%s]*" .. (tag.scope or "") .. "%f[%W]"
        )
    end
  end,
  doc_comments = {
    lines = { "///" },
    markers = { "@" },
    tags = {
      param = {
        "Describe an argument in a documentation comment.",
        "/// @param text: The input bytes.",
        target = "parameter",
        param_pattern = "^([%w_]+):?%s*(.*)",
      },
      ["return"] = {
        "Describe the result and its lifetime.",
        "/// @return A slice of the input buffer.",
        summary = "Returns",
      },
    },
  },
  allow_bare = Access.implicit_members,
  name = "Zig",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
}
