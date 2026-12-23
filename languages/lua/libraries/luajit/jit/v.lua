---@meta jit.v
---@version JIT

---Inspect trace compilation events with `require('jit.v')`.
jit.v = {}

---Start logging trace compilation events to the selected output.
---@param outfile? string
function jit.v.on(outfile) end

---Detach the logger and close its output file.
function jit.v.off() end

---Start logging trace compilation events. This is the command-line entry point for `-jv`.
---@param outfile? string
function jit.v.start(outfile) end
