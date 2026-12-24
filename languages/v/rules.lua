local Search = require "plugins.slp.importsearch"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline

-- Importing a V module exposes its public declarations, not file-private
-- helpers. Keep the module scope shared with the bundled vlib interface.
local function exports(symbols, lines)
  local result, module = {}
  for _, tag in ipairs(symbols) do
    local line = lines[tag.line]
    if tag.kind == "module" then
      module = tag.name
    elseif tag.scope or line:match("^%s*pub%s") then
      if module then
        if not tag.scope then tag.scope_kind = "module" end
        tag.scope = tag.scope and module .. "." .. tag.scope or module
      end
      result[#result + 1] = tag
    end
  end
  return result
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    { "%$embed_file%s*%(%s*", trailing = "%)%s*$", reject = "[$@]" },
  },
  import_search = Search.new {
    exports = exports,
    env = {
      "VROOT/vlib",
      "VMODULES",
      "HOME/.vmodules",
      "USERPROFILE/.vmodules",
    },
    roots = function(add, _, getenv)
      local dir = (getenv("VEXE") or ""):match("^(.*)[/\\][^/\\]+$")
      if dir then add(dir .. "/vlib") end
    end,
    unix = { "/usr/local/share/v/vlib", "/usr/share/v/vlib", "/opt/v/vlib" },
    files = { "?.vh" },
    folders = { "?" },
    names = Search.dotted,
    interface = Search.members("vh"),
    member = function(name)
      return name:match("%.vh?$") and not name:match("_test%.vh?$")
    end,
  },
  loops = {
    ["for"] = {
      body = "{",
      separators = { ["in"] = true },
      skip = { mut = true },
      ignore = { _ = true },
    },
  },
  embeddings = {
    { open = "//", close = "\n" },
    { open = "/%*", close = "%*/" },
    { open = "%f[%w_]asm%s+([%w_]+)%s*{", close = "}", resolve = assembly },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "v",
    comment = "//",
    ignore = { ["}"] = true, ["pub:"] = true },
    finish = function(tag, item, stem)
      if tag.kind == "module" then
        tag.extra.requires = { module = stem, statement = "import " .. stem }
      elseif item.owner and stem ~= "builtins" then
        tag.scope = stem:match("([^.]+)$") .. "." .. item.owner
      end
    end,
    forms = {
      { "module", "module $name", "" },
      { "class", "pub struct $name {", "}" },
      { "type", "pub type $name" },
      { "interface", "pub interface $name" },
      { "enum", "pub enum $name" },
      { "constant", "pub const $name" },
      { "method", "pub fn (s $owner) $name$args $result" },
      { "method", "pub fn (s $owner) $name$args" },
      { "method", "pub fn $owner.$name$args $result", static = true },
      { "method", "pub fn $owner.$name$args", static = true },
      { "function", "pub fn $name$args $result" },
      { "function", "pub fn $name$args" },
      { "property", "$name $result" },
    },
  },
  accessors = { ["."] = { members = "receiver" } },
  is_static = function(tag)
    if tag.kind == "field" then return false end
    if tag.kind == "method" and tag.declaration then return not tag.implicit end
  end,
  interpolation = {
    {
      quotes = { '"', "'" },
      exclude = "%f[%w_]r$",
      escape = "\\",
      { "${", "}", format = ":", nested = true },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = { import = true },
  directory_modules = true,
  receivers = { this = "owner", super = "base" },
  constructors = { "^&?([%w_.]+)%s*{" },
  literals = {
    string = "string",
    integer = "int",
    float = "f64",
    boolean = "bool",
  },
  name = "V",
  conditionals = {
    marker = "#",
    flag = "skip",
    pkgconfig = "skip",
    pragma = "skip",
  },
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
  receiver_list = true,
  trailing_types = true,
  raw_strings = true,
}
