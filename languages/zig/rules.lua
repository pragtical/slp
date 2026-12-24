local Search = require "plugins.slp.importsearch"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline
local Loops = require "plugins.slp.scanners.loops"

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
      allow = function(tag, query)
        return query.receiver_kind ~= "type"
          or tag.kind ~= "field" and tag.kind ~= "property"
      end,
      members = function(_, query)
        if query.receiver_kind == "instance" then return "instance" end
      end,
      arguments = function(tag, query)
        if tag.receiver and query.receiver_kind == "instance" then
          return "remove"
        end
        return "keep"
      end,
    },
  },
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
  name = "Zig",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
}
