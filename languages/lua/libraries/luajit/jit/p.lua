---@meta jit.p
---@version JIT

---Use `require('jit.p')` to produce a sampling report.
jit.p = {}

---Start the high-level profiler. Use `f` to aggregate by function, `l` by line, `v` by VM state or `z` by zone.
---@param mode? string
---@param outfile? string
function jit.p.start(mode, outfile) end

---Finish profiling and write the accumulated report to the selected output.
function jit.p.stop() end
