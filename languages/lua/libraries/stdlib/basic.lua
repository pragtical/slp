---@meta

---**Lua 5.1–5.5 and LuaJIT** Interpreter version, for example `"Lua 5.5"`.
---LuaJIT reports Lua 5.1 here. Check `jit.version` for its runtime version.
---@type string
_VERSION = ""

---**Standalone Lua** Set the primary interactive prompt. Scripts should leave the interpreter default alone.
---@type string?
_PROMPT = ""

---**Standalone Lua** Continuation prompt used while the current statement is incomplete.
---@type string?
_PROMPT2 = ""

---**Lua 5.1 and LuaJIT** Read the environment of a function or stack level.
---Level zero selects the running thread. The default level is the caller.
---@param target? function|integer
---@return table
function getfenv(target) end

---**Lua 5.1 and LuaJIT** Replace the environment used to resolve globals.
---Level zero changes the thread environment and returns no values. In Lua 5.2+ use `_ENV`.
---@param target function|integer
---@param environment table
---@return function?
function setfenv(target, environment) end

---**Lua 5.1 and LuaJIT** Compile source without running it. On a syntax error,
---inspect the second result. Use `load` for string input in Lua 5.2+.
---@param source string
---@param chunkname? string
---@return function?
---@return string? error
function loadstring(source, chunkname) end

---**Lua 5.1 and LuaJIT** Return elements from `i` through `j`, defaulting to
---the whole sequence. For example, `f(unpack(args))` passes positional arguments.
---Use `table.unpack` in Lua 5.2+.
---@param list table
---@param i? integer
---@param j? integer
---@return any ...
function unpack(list, i, j) end

---Arguments of the standalone interpreter. `arg[0]` holds the script name and positive indices hold its arguments.
---@type string[]
arg = {}

---The global environment at startup. Reassigning this variable does not change the environment of existing functions.
_G = {}

---**Lua 5.1–5.5**
---Return the arguments when `v` is truthy. Otherwise raise the supplied error.
---@param v any
---@param message? any
---@param ... any
---@return any
function assert(v, message, ...) end

---**Lua 5.1–5.5**
---Control the garbage collector. Use `"count"` to check memory usage in KiB.
---@param opt? string
---@param arg? integer
---@return any
function collectgarbage(opt, arg) end

---**Lua 5.1–5.5**
---Execute a file and return the values produced by its chunk.
---@param filename? string
---@return any
function dofile(filename) end

---**Lua 5.1–5.5**
---Raise an error. The optional level selects the source location to report.
---@param message any
---@param level? integer
---@return never
function error(message, level) end

---**Lua 5.1–5.5**
---Get the metatable or its protected `__metatable` value.
---@param object any
---@return table?
function getmetatable(object) end

---**Lua 5.1–5.5**
---Iterate consecutive integer keys beginning at 1, stopping at the first nil.
---@param t table
---@return function
function ipairs(t) end

---**Lua 5.1–5.5**
---Compile a string or reader function. On failure the second result describes the error.
---@param chunk string|function
---@param chunkname? string
---@param mode? string
---@param env? table
---@return function?
function load(chunk, chunkname, mode, env) end

---**Lua 5.1–5.5**
---Compile a file without running its chunk.
---@param filename? string
---@param mode? string
---@param env? table
---@return function?
function loadfile(filename, mode, env) end

---**Lua 5.1–5.5**
---Get the next key and value. Omit the key to start traversal.
---@param table table
---@param index? any
---@return any
function next(table, index) end

---**Lua 5.1–5.5**
---Iterate over key-value pairs, respecting the `__pairs` metamethod.
---@param t table
---@return function
function pairs(t) end

---**Lua 5.1–5.5**
---Call a function in protected mode. The first result indicates success.
---@param f function
---@param ... any
---@return boolean
function pcall(f, ...) end

---**Lua 5.1–5.5**
---Write a tab-separated line to standard output.
---@param ... any
function print(...) end

---**Lua 5.1–5.5**
---Compare two values without invoking an equality metamethod.
---@param v1 any
---@param v2 any
---@return boolean
function rawequal(v1, v2) end

---**Lua 5.1–5.5**
---Read a key without consulting `__index`.
---@param table table
---@param index any
---@return any
function rawget(table, index) end

---**Lua 5.2–5.5**
---Get the length without invoking `__len`.
---@param v table|string
---@return integer
function rawlen(v) end

---**Lua 5.1–5.5**
---Store a value without invoking `__newindex`.
---@param table table
---@param index any
---@param value any
---@return table
function rawset(table, index, value) end

---**Lua 5.1–5.5**
---Select the remaining arguments from an index, or pass `"#"` to count them.
---@param index integer|string
---@param ... any
---@return any
function select(index, ...) end

---**Lua 5.1–5.5**
---Set or remove a table's metatable and return the table.
---@param table table
---@param metatable table?
---@return table
function setmetatable(table, metatable) end

---**Lua 5.1–5.5**
---Convert a value to a number. A base from 2 to 36 parses an integer string.
---@param e any
---@param base? integer
---@return number?
function tonumber(e, base) end

---**Lua 5.1–5.5**
---Convert a value to text, respecting the `__tostring` metamethod.
---@param v any
---@return string
function tostring(v) end

---**Lua 5.1–5.5**
---Get the Lua type name of a value. The result is always a string, even
---for `nil`. Use `type(value) == "table"` before reading table fields.
---Use `math.type` in Lua 5.3+ to distinguish integers from floats.
---@param v any
---@return "nil" | "number" | "string" | "boolean" | "table" | "function" | "thread" | "userdata"
function type(v) end

---**Lua 5.4–5.5**
---Send a warning composed of the supplied fragments.
---@param message string
---@param ... string
function warn(message, ...) end

---**Lua 5.1–5.5**
---Call a function in protected mode with a custom error handler.
---@param f function
---@param msgh function
---@param ... any
---@return boolean
function xpcall(f, msgh, ...) end
