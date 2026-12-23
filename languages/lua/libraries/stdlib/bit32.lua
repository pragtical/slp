---@meta
---@version 5.2

---**Lua 5.2** Unsigned 32-bit operations. Lua 5.3 provides native bitwise
---operators with a different integer width. LuaJIT's `bit` uses signed results.
bit32 = {}

---Shift right, copying the sign bit into the high positions. A negative displacement shifts left.
---@param x integer
---@param disp integer
---@return integer
function bit32.arshift(x, disp) end

---Keep bits set in every argument. For example, `bit32.band(n, 255)` extracts the low byte.
---@param ... integer
---@return integer
function bit32.band(...) end

---Invert all 32 bits. The result is unsigned, so `bit32.bnot(0)` is 4294967295.
---@param x integer
---@return integer
function bit32.bnot(x) end

---Combine flags by setting bits present in any argument. No arguments produce zero.
---@param ... integer
---@return integer
function bit32.bor(...) end

---Test whether the operands share at least one set bit. Use `bit32.btest(flags, mask)` to check a mask.
---@param ... integer
---@return boolean
function bit32.btest(...) end

---Set bits present in an odd number of operands. Applying the same mask twice restores the input.
---@param ... integer
---@return integer
function bit32.bxor(...) end

---Extract `width` bits starting at bit `field`, counted from zero. Width defaults to one. The range must fit in 32 bits.
---@param n integer
---@param field integer
---@param width? integer
---@return integer
function bit32.extract(n, field, width) end

---Replace the field with the low bits of `v` and return the new word. Width defaults to one. An out-of-range field raises an error.
---@param n integer
---@param v integer
---@param field integer
---@param width? integer
---@return integer
function bit32.replace(n, v, field, width) end

---Rotate left by the displacement modulo 32. Bits that leave one end reappear at the other.
---@param x integer
---@param disp integer
---@return integer
function bit32.lrotate(x, disp) end

---Shift left with zero fill. A negative displacement shifts right. Magnitudes of 32 or more produce zero.
---@param x integer
---@param disp integer
---@return integer
function bit32.lshift(x, disp) end

---Rotate right by the displacement modulo 32. Bits that leave one end reappear at the other.
---@param x integer
---@param disp integer
---@return integer
function bit32.rrotate(x, disp) end

---Shift right with zero fill. A negative displacement shifts left. Magnitudes of 32 or more produce zero.
---@param x integer
---@param disp integer
---@return integer
function bit32.rshift(x, disp) end

return bit32
