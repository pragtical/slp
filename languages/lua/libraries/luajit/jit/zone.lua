---@meta jit.zone
---@version JIT

---Call `zone(name)` to enter a profiling region and `zone()` to leave it. Use with the profiler's `z` mode.
jit.zone = {}

---Read the current profiling zone, or `nil` if the stack is empty.
---@return string?
function jit.zone:get() end

---Remove all active profiling zones.
function jit.zone:flush() end
