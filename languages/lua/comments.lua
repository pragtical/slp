---Define LuaLS annotation examples and completion targets.

-- LuaCATS examples use the same syntax that the scanner reads.
return {
  lines = { "---" },
  markers = { "@" },
  vararg = "...",
  tags = {
    alias = {
      "Name a type expression or a set of literal choices.",
      "---@alias Mode 'read' | 'write'",
    },
    async = {
      "Mark a function as asynchronous.",
      "---@async\nlocal function refresh() end",
    },
    cast = {
      "Change the type of an existing binding.",
      "---@cast value string",
    },
    class = {
      "Declare a class and optional base classes.",
      "---@class Button : Widget\nlocal Button = {}",
      fallback = true,
    },
    deprecated = {
      "Discourage new uses of this declaration.",
      "---@deprecated\nfunction old_api() end",
    },
    diagnostic = {
      "Configure diagnostics for LuaLS.",
      "---@diagnostic disable-next-line: unused-local",
    },
    enum = {
      "Use table values or keys as an enumeration.",
      "---@enum Color\nlocal Color = { red = 1, blue = 2 }",
      fallback = true,
    },
    field = {
      "Declare a named field or a typed index on a class.",
      "---@class File\n---@field path string # File name on disk.",
      prefixes = {
        "%s+public%s+",
        "%s+private%s+",
        "%s+protected%s+",
        "%s+package%s+",
        "%s+",
      },
      fallback = true,
    },
    generic = {
      "Declare a type parameter with an optional bound.",
      "---@generic T\n---@param value T\n---@return T\nlocal function id(value) return value end",
    },
    meta = {
      "Mark an interface file and optionally specify its import name.",
      "---@meta example.io",
    },
    module = {
      "Describe a module import without running require.",
      '---@module "example.io"\nlocal io',
    },
    nodiscard = {
      "Indicate that the caller should use the result.",
      "---@nodiscard\n---@return boolean\nfunction save() end",
    },
    operator = {
      "Declare the operand and result types of a metamethod.",
      "---@class Vector\n---@operator add(Vector): Vector",
    },
    overload = {
      "Add a callable signature.",
      "---@overload fun(path: string): string\nlocal function read(path, mode) end",
    },
    package = {
      "Limit access to the same file.",
      "---@package\nfunction File:reset() end",
    },
    param = {
      "Document a parameter, its type and an optional description.",
      "---@param text string # Text to split.\nlocal function split_lines(text) end",
      target = "parameter",
      word = "[%w_.]+",
    },
    private = {
      "Limit access to the declaring class.",
      "---@private\nfunction File:flush() end",
    },
    protected = {
      "Allow access from the class and its subclasses.",
      "---@protected\nfunction File:open() end",
    },
    public = {
      "Allow access from any caller.",
      "---@public\nfunction File:read() end",
    },
    ["return"] = {
      "Describe a result, its optional name and documentation.",
      "---@return string[] lines # One entry per line.",
    },
    see = { "Refer to another declaration.", "---@see File.read" },
    source = {
      "Specify a source path and optional line and column.",
      "---@source src/file.lua:12:5",
    },
    type = {
      "Specify the type of a value.",
      "---@type table<string, integer>\nlocal counts = {}",
    },
    vararg = {
      "Describe variadic arguments. Prefer `@param ...` for new code.",
      "---@vararg string\nlocal function log(...) end",
    },
    version = {
      "List supported Lua versions or JIT.",
      "---@version 5.3, 5.4, JIT",
    },
  },
}
