---@meta jit.dump
---@version JIT

---Inspect trace details, IR and machine code with `require('jit.dump')`.
jit.dump = {}

---Start logging trace details, IR and machine code to the selected output.
---@param options? string
---@param outfile? string
function jit.dump.on(options, outfile) end

---Detach the logger and close its output file.
function jit.dump.off() end

---Start logging trace details, IR and machine code. This is the command-line entry point for `-jdump`.
---@param options? string
---@param outfile? string
function jit.dump.start(options, outfile) end
