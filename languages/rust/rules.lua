local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline

local capture = {
  format = true,
  format_args = true,
  print = true,
  println = true,
  eprint = true,
  eprintln = true,
  panic = true,
  write = true,
  writeln = true,
  unreachable = true,
  todo = true,
  unimplemented = true,
  assert = true,
  assert_eq = true,
  assert_ne = true,
}

local function format_macro(before)
  local name, args = before:match("([%w_]+)!%s*[%[({]([^;]*)$")
  return capture[name] and (args:match("^%s*r?#*$") or args:match(",%s*r?#*$"))
end

local function imported(text, add)
  local spec, list = text:match("^%s*use%s+([%w_:]+)::%s*{([^}]+)}")
  if spec then
    Imports.named(spec, list, add)
  else
    Imports.parse(text, add)
  end
end

local function module(text, add)
  local name = text:match("^%s*mod%s+([%w_]+)%s*;")
  if name then add(name, name) end
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]include!%s*%(%s*",
      "%f[%w_]include_str!%s*%(%s*",
      "%f[%w_]include_bytes!%s*%(%s*",
      quotes = '"',
      trailing = "[);]+%s*$",
    },
  },
  import_search = Search.new {
    packages = require "plugins.slp.languages.rust.cargo",
    env = { "RUST_SRC_PATH" },
    files = { "?.rs", "?/mod.rs", "?/src/lib.rs" },
    relative = true,
    names = function(spec)
      local path = Search.qualified(spec):gsub("^self/", "")
      return Search.owners(path)
    end,
    probe = {
      args = { "--print", "sysroot" },
      parse = function(output)
        local path = output:match("^[^\r\n]+")
        if path then return { path .. "/lib/rustlib/src/rust/library" } end
      end,
    },
  },
  loops = {
    ["for"] = {
      body = "{",
      separators = { ["in"] = true },
      skip = { ["("] = true, [")"] = true, ["&"] = true, mut = true },
      ignore = { _ = true },
    },
  },
  embeddings = {
    { open = "//", close = "\n" },
    { open = "/%*", close = "%*/" },
    { open = '%f[%w_]asm!%s*%(%s*"', close = '"', resolve = assembly },
    { open = '%f[%w_][%a]+_asm!%s*%(%s*"', close = '"', resolve = assembly },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "rs",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    finish = function(tag)
      if tag.kind == "namespace" and tag.scope then tag.kind = "module" end
      if tag.kind == "method" and not tag.scope and tag.extra.requires then
        local module = tag.extra.requires.module:match("^(.*)::[^:]+$")
        if module then tag.scope = module:gsub("::", ".") end
        tag.kind = "function"
      elseif tag.kind == "method" and tag.scope == "std.io" then
        tag.kind = "function"
      end
    end,
    forms = {
      { "import", "use $module;" },
      { "namespace", "pub mod $name {", "}" },
      { "module", "pub mod $name {", "}" },
      { "class", "impl $name {", "}" },
      { "method", "pub fn $name$args -> $result { unimplemented!() }" },
    },
  },
  interpolation = {
    {
      quotes = { '"' },
      select = format_macro,
      escapes = { "{{" },
      { "{", "}", names = true },
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  imports = {
    use = imported,
    mod = module,
    pub = function(text, add)
      local declaration = text:match("^%s*pub%s+(.+)")
      if not declaration then return end
      if declaration:match("^use%s") then
        imported(declaration, add)
      else
        module(declaration, add)
      end
    end,
    extern = function(text, add)
      local crate = text:match("^%s*extern%s+crate%s+([%w_]+)")
      if crate then add(crate, text:match("%s+as%s+([%w_]+)") or crate) end
    end,
  },
  generics = true,
  bases = { extends = true, implements = true },
  receiver_parameters = { self = true },
  display = { static = "::" },
  -- An associated function is callable through a value only if its
  -- first argument is a self parameter. Type::method takes it explicitly.
  is_static = function(tag)
    if tag.signature then
      return not tag.signature:match("^%([^,)]*%f[%w_]self%f[^%w_]")
    end
  end,
  receiver_kind = function(part)
    if part.name == "Self" then return "type" end
  end,
  accessors = {
    ["."] = {
      receiver = "instance",
      members = "instance",
      arguments = function(tag)
        if tag.signature:match("^%([^,)]*%f[%w_]self%f[^%w_]") then
          return "remove"
        end
      end,
    },
    ["::"] = {
      receiver = "type",
      allow = function(tag) return tag.kind ~= "field" end,
      arguments = function() return "keep" end,
    },
  },
  receivers = { self = "owner", Self = "owner" },
  directory_modules = { mod = true },
  single_quotes = false,
  constructors = { "^([%w_:]+)::new%s*%(" },
  name = "Rust",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fn",
  blocks = "braces",
  impl = "impl",
}
