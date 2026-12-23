---@meta jit.util
---@version JIT

---Inspect bytecode and compiled traces. This internal API varies across LuaJIT builds.
jit.util = {}

---Inspect a function or prototype. For Lua functions, `pc` selects the source location to report.
---@param func function|proto
---@param pc? integer
---@return table
function jit.util.funcinfo(func, pc) end

---Read an encoded bytecode instruction and its operand mode at a program counter.
---@param func function|proto
---@param pc integer
---@return integer?
---@return integer?
function jit.util.funcbc(func, pc) end

---Read a constant. Numeric constants use nonnegative indices and GC constants use negative indices.
---@param func function|proto
---@param index integer
---@return any
function jit.util.funck(func, index) end

---Find the debug name for a zero-based upvalue index.
---@param func function|proto
---@param index integer
---@return string?
function jit.util.funcuvname(func, index) end

---Get a compiled trace's instruction, constant, exit and link information.
---@param trace integer
---@return table?
function jit.util.traceinfo(trace) end

---Read an IR instruction's mode, encoded type and opcode, operands and previous reference.
---@param trace integer
---@param index integer
---@return integer
---@return integer
---@return integer
---@return integer
---@return integer
function jit.util.traceir(trace, index) end

---Read a trace constant together with its IR type and optional slot.
---@param trace integer
---@param index integer
---@return any
---@return integer
---@return integer?
function jit.util.tracek(trace, index) end

---Read a trace snapshot. Request `getpos` to include the bytecode position.
---@param trace integer
---@param snap integer
---@param getpos? boolean
---@return table?
---@return integer?
function jit.util.tracesnap(trace, snap, getpos) end

---Get a trace's machine code bytes, start address and loop offset.
---@param trace integer
---@return string
---@return integer
---@return integer
function jit.util.tracemc(trace) end

---Locate a trace exit stub. The arguments depend on the target architecture.
---@overload fun(trace: integer, exitno: integer): integer?
---@param exitno integer
---@return integer?
function jit.util.traceexitstub(exitno) end

---Get the address of a runtime helper by its IR call index.
---@param index integer
---@return integer?
function jit.util.ircalladdr(index) end
