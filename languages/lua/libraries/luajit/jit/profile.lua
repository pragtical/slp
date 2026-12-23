---@meta jit.profile
---@version JIT

---Use `require('jit.profile')` for callback-based sampling.
jit.profile = {}

---Start sampling. The callback receives `(thread, samples, vmstate)`. Use `f` for functions, `l` for lines and `i10` for a 10 ms interval.
---@param mode string
---@param callback function
function jit.profile.start(mode, callback) end

---Stop the active sampling profiler and release its callback.
function jit.profile.stop() end

---Format stack frames for the sampled thread or the current thread. A negative depth reverses the frame order.
---@overload fun(fmt: string, depth: integer): string
---@param thread thread
---@param fmt string
---@param depth integer
---@return string
function jit.profile.dumpstack(thread, fmt, depth) end
