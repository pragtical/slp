---@meta

---Suspend and resume independent Lua stacks. Wrap a producer with `coroutine.wrap` to call it as an iterator.
coroutine = {}

---**Lua 5.1–5.5**
---Create a suspended coroutine whose entry point is `f`.
---@param f function
---@return thread
function coroutine.create(f) end

---**Lua 5.3–5.5**
---Check whether a coroutine can suspend at the current point.
---@param co? thread
---@return boolean
function coroutine.isyieldable(co) end

---**Lua 5.4–5.5**
---Close a suspended or dead coroutine and release its to-be-closed variables.
---@param co thread
---@return boolean
function coroutine.close(co) end

---**Lua 5.1–5.5**
---Start or continue a coroutine. Success is followed by yielded or returned values.
---@param co thread
---@param ... any
---@return boolean
function coroutine.resume(co, ...) end

---**Lua 5.1–5.5**
---Return the current coroutine and a flag indicating the main thread.
---@return thread
function coroutine.running() end

---**Lua 5.1–5.5**
---Check whether a coroutine can resume with `coroutine.status(co) == "suspended"`.
---A coroutine waiting for another coroutine it resumed has status `"normal"`.
---@param co thread
---@return "running" | "suspended" | "normal" | "dead"
function coroutine.status(co) end

---**Lua 5.1–5.5**
---Return a function that resumes a new coroutine and propagates its errors.
---@param f function
---@return function
function coroutine.wrap(f) end

---**Lua 5.1–5.5**
---Suspend execution and pass values to the caller of `resume`.
---@param ... any
---@return any
function coroutine.yield(...) end

return coroutine
