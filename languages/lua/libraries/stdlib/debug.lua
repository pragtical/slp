---@meta

---Inspect stack frames, upvalues and hooks. Debug operations can bypass normal visibility and alter running code.
debug = {}

---**Lua 5.1–5.5**
---Enter the interactive debugger.
function debug.debug() end

---**Lua 5.1–5.5**
---Get the current hook, event mask and instruction count.
---@param thread? thread
---@return function?
function debug.gethook(thread) end

---**Lua 5.1–5.5**
---Inspect a function or stack level, selecting fields with `what`.
---@param thread? thread
---@param f function|integer
---@param what? string
---@return table?
function debug.getinfo(thread, f, what) end

---**Lua 5.1–5.5**
---Get the name and value of a local by index.
---@param thread? thread
---@param f function|integer
---@param index integer
---@return string?
function debug.getlocal(thread, f, index) end

---**Lua 5.1–5.5**
---Read the actual metatable even when protected.
---@param object any
---@return table?
function debug.getmetatable(object) end

---**Lua 5.1–5.5**
---Access the Lua registry.
---@return table
function debug.getregistry() end

---**Lua 5.1–5.5**
---Get the name and value of a function's captured variable.
---@param f function
---@param up integer
---@return string?
function debug.getupvalue(f, up) end

---**Lua 5.2–5.5**
---Read a user value associated with full userdata.
---@param u userdata
---@param n? integer
---@return any
function debug.getuservalue(u, n) end

---**Lua 5.1–5.5**
---Install a hook for selected events. Omit the hook to disable it.
---@param thread? thread
---@param hook? function
---@param mask? string
---@param count? integer
function debug.sethook(thread, hook, mask, count) end

---**Lua 5.1–5.5**
---Replace a local at the specified stack level.
---@param thread? thread
---@param level integer
---@param index integer
---@param value any
---@return string?
function debug.setlocal(thread, level, index, value) end

---**Lua 5.1–5.5**
---Change the metatable of a value.
---@param value any
---@param meta table?
---@return any
function debug.setmetatable(value, meta) end

---**Lua 5.1–5.5**
---Replace a captured variable by index.
---@param f function
---@param up integer
---@param value any
---@return string?
function debug.setupvalue(f, up, value) end

---**Lua 5.2–5.5**
---Set a user value associated with full userdata.
---@param udata userdata
---@param value any
---@param n? integer
---@return userdata?
function debug.setuservalue(udata, value, n) end

---**Lua 5.1–5.5**
---Format a stack trace with an optional message and starting level.
---@param thread? thread
---@param message? string
---@param level? integer
---@return string
function debug.traceback(thread, message, level) end

---**Lua 5.2–5.5**
---Get an identifier for an upvalue to compare its identity.
---@param f function
---@param n integer
---@return lightuserdata
function debug.upvalueid(f, n) end

---**Lua 5.2–5.5**
---Share the same captured variable between two closures.
---@param f1 function
---@param n1 integer
---@param f2 function
---@param n2 integer
function debug.upvaluejoin(f1, n1, f2, n2) end

---**Lua 5.1 and LuaJIT** Inspect the environment attached to a function,
---thread or userdata. Objects without an environment return nil.
---@param object any
---@return table?
function debug.getfenv(object) end

---**Lua 5.1 and LuaJIT** Attach an environment to a function, thread or
---userdata and return the object. An unsupported object raises an error.
---@param object any
---@param environment table
---@return any
function debug.setfenv(object, environment) end

return debug
