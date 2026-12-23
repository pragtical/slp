---@meta

---Configure module loading for `require`. Set search paths before loading the module for the first time.
---@class packagelib
---@field config string # **Lua 5.2+** Read the platform separators and substitution markers, one per line. The first character is the directory separator.
---@field path string # Search templates for Lua modules. In `./?.lua`, the loader replaces `?` with the module path.
---@field cpath string # Search templates for native modules. Entries normally contain a shared library suffix such as `.so` or `.dll`.
---@field preload table # Register a loader by module name. For example, `package.preload.demo = function() return {} end` makes `require "demo"` available.
---@field loaded table # Module results cached by `require`. Clear the entry for a module to run its loader again on the next import.
---@field loaders table # **Lua 5.1 and LuaJIT** Ordered loaders consulted by `require`. This field became `searchers` in Lua 5.2.
---@field searchers table # **Lua 5.2+** Ordered search functions used by `require`. A successful searcher returns a loader and optional loader data.
package = {}

---**Lua 5.1–5.5**
---Load a module by name. Later calls reuse its entry in `package.loaded`.
---@param modname string
---@return any
function require(modname) end

---**Lua 5.1–5.5**
---Link a native library and find its initialization function.
---@param libname string
---@param funcname string
---@return function?
function package.loadlib(libname, funcname) end

---**Lua 5.2–5.5**
---Try the templates in a search path and return the first readable filename.
---@param name string
---@param path string
---@param sep? string
---@param rep? string
---@return string?
function package.searchpath(name, path, sep, rep) end

---**Lua 5.1 and LuaJIT** Set the caller's environment to the named module,
---register it in `package.loaded` and invoke each option with the module table.
---Prefer returning a table from new modules.
---@param name string
---@param ... fun(module: table)
function module(name, ...) end

---**Lua 5.1 and LuaJIT** Let unresolved names in a module fall back to the
---global environment. Pass as an option to `module("demo", package.seeall)`.
---@param module table
function package.seeall(module) end

return package
