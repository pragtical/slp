---@meta bit
---@version JIT

---Perform bit operations. Ordinary Lua numbers produce signed 32-bit results, except for hexadecimal formatting.
bit = {}

---Normalize a number to a signed 32-bit value.
---@param x number
---@return integer
function bit.tobit(x) end

---Format the low bits as hexadecimal. The default is eight digits. A negative width selects uppercase letters.
---@param x number
---@param digits? integer
---@return string
function bit.tohex(x, digits) end

---Invert every bit.
---@param x number
---@return integer
function bit.bnot(x) end

---Combine the operands using bitwise AND.
---@param x number
---@param ... number
---@return integer
function bit.band(x, ...) end

---Combine the operands using bitwise OR.
---@param x number
---@param ... number
---@return integer
function bit.bor(x, ...) end

---Combine the operands using bitwise exclusive OR.
---@param x number
---@param ... number
---@return integer
function bit.bxor(x, ...) end

---Shift left, filling the low bits with zeros.
---@param x number
---@param count integer
---@return integer
function bit.lshift(x, count) end

---Shift right, filling the high bits with zeros.
---@param x number
---@param count integer
---@return integer
function bit.rshift(x, count) end

---Shift right, extending the sign bit.
---@param x number
---@param count integer
---@return integer
function bit.arshift(x, count) end

---Rotate left, wrapping bits around to the low end.
---@param x number
---@param count integer
---@return integer
function bit.rol(x, count) end

---Rotate right, wrapping bits around to the high end.
---@param x number
---@param count integer
---@return integer
function bit.ror(x, count) end

---Reverse the order of the bytes.
---@param x number
---@return integer
function bit.bswap(x) end
