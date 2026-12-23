---@meta jit.bc
---@version JIT

---Inspect bytecode listings with `require('jit.bc')`.
jit.bc = {}

---Format one bytecode instruction with its operands and an optional prefix.
---@param func function|proto
---@param pc integer
---@param prefix? string
---@return string?
function jit.bc.line(func, pc, prefix) end

---Print a bytecode listing, including nested prototypes when `all` is true.
---@param func function|proto
---@param out? file
---@param all? boolean
function jit.bc.dump(func, out, all) end

---Find jump targets in the function's bytecode.
---@param func function|proto
---@return table
function jit.bc.targets(func) end

---Start logging bytecode listings to the selected output.
---@param outfile? string
function jit.bc.on(outfile) end

---Detach the logger and close its output file.
function jit.bc.off() end

---Start logging bytecode listings. This is the command-line entry point for `-jbc`.
---@param outfile? string
function jit.bc.start(outfile) end
