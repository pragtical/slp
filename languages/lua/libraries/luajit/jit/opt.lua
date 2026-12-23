---@meta
---@version JIT

---Configure the JIT optimizer.
jit.opt = {}

---Apply an optimization level, individual flags or parameters, for example `jit.opt.start('3', 'hotloop=30')`.
---@param ... string
function jit.opt.start(...) end
