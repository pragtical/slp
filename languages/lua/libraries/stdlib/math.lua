---@meta

---Numeric functions and constants. Trigonometric functions take angles in radians. Convert degrees with `math.rad`.
---@class mathlib
---@field huge number # A floating-point value greater than any finite Lua number. Use `-math.huge` as the initial maximum in a reduction.
---@field pi number # The floating-point approximation of π. For a circle of radius `r`, use `2 * math.pi * r` for its circumference.
---@field mininteger integer # **Lua 5.3+** Smallest representable integer. Its magnitude depends on the integer width of the Lua build.
---@field maxinteger integer # **Lua 5.3+** Largest representable integer. Adding one with integer arithmetic wraps to `math.mininteger`.
math = {}

---**Lua 5.1–5.5**
---Get the absolute value.
---@param x number
---@return number
function math.abs(x) end

---**Lua 5.1–5.5**
---Compute the inverse cosine in radians.
---@param x number
---@return number
function math.acos(x) end

---**Lua 5.1–5.5**
---Compute the inverse sine in radians.
---@param x number
---@return number
function math.asin(x) end

---**Lua 5.1–5.5**
---Compute the angle in radians, using both signs to choose the quadrant.
---@param y number
---@param x? number
---@return number
function math.atan(y, x) end

---**Lua 5.1–5.5**
---Round up to the nearest integer.
---@param x number
---@return number
function math.ceil(x) end

---**Lua 5.1–5.5**
---Compute the cosine of an angle in radians.
---@param x number
---@return number
function math.cos(x) end

---**Lua 5.1–5.5**
---Convert radians to degrees.
---@param x number
---@return number
function math.deg(x) end

---**Lua 5.1–5.5**
---Raise Euler's number to a power.
---@param x number
---@return number
function math.exp(x) end

---**Lua 5.1–5.5**
---Round down to the nearest integer.
---@param x number
---@return number
function math.floor(x) end

---**Lua 5.1–5.5**
---Compute the remainder using division rounded toward zero.
---@param x number
---@param y number
---@return number
function math.fmod(x, y) end

---**Lua 5.1–5.5**
---Take a logarithm. The default base is Euler's number.
---@param x number
---@param base? number
---@return number
function math.log(x, base) end

---**Lua 5.1–5.5**
---Select the greatest argument.
---@param x number
---@param ... number
---@return number
function math.max(x, ...) end

---**Lua 5.1–5.5**
---Select the least argument.
---@param x number
---@param ... number
---@return number
function math.min(x, ...) end

---**Lua 5.1–5.5**
---Split a number into its integral and fractional parts.
---@param x number
---@return number
---@return number
function math.modf(x) end

---**Lua 5.1–5.5**
---Convert degrees to radians.
---@param x number
---@return number
function math.rad(x) end

---**Lua 5.1–5.5**
---Generate a fraction in [0, 1), or an integer in the requested inclusive range.
---@param m? integer
---@param n? integer
---@return number
function math.random(m, n) end

---**Lua 5.1–5.5**
---Initialize the pseudorandom generator and return the seed pair.
---@param x? integer
---@param y? integer
---@return integer
---@return integer
function math.randomseed(x, y) end

---**Lua 5.1–5.5**
---Compute the sine of an angle in radians.
---@param x number
---@return number
function math.sin(x) end

---**Lua 5.1–5.5**
---Compute a square root.
---@param x number
---@return number
function math.sqrt(x) end

---**Lua 5.1–5.5**
---Compute the tangent of an angle in radians.
---@param x number
---@return number
function math.tan(x) end

---**Lua 5.3–5.5**
---Convert to an integer if the value can be represented exactly.
---@param x any
---@return integer?
function math.tointeger(x) end

---**Lua 5.3–5.5**
---Identify an integer or float. Other types produce nil.
---@param x any
---@return "integer" | "float" | nil
function math.type(x) end

---**Lua 5.3–5.5**
---Compare two integers as unsigned values using less than.
---@param m integer
---@param n integer
---@return boolean
function math.ult(m, n) end

---**Lua 5.1–5.2 and 5.5**
---Split `x` into a mantissa and a power of two. Reconstruct it with `math.ldexp`.
---@param x number
---@return number mantissa
---@return integer exponent
function math.frexp(x) end

---**Lua 5.1–5.2 and 5.5**
---Scale a mantissa by a power of two.
---@param m number
---@param e integer
---@return number
function math.ldexp(m, e) end

---**Lua 5.1–5.2 and LuaJIT** Return the angle in radians of the vector (x, y), preserving its quadrant. In Lua 5.3+ use `math.atan(y, x)`.
---@param y number
---@param x number
---@return number
function math.atan2(y, x) end

---**Lua 5.1–5.2 and LuaJIT** Raise x to the power y. Use `x ^ y` for portable code.
---@param x number
---@param y number
---@return number
function math.pow(x, y) end

---**Lua 5.1 and LuaJIT** Compute the base-ten logarithm of a positive value. In Lua 5.2+ use `math.log(x, 10)`.
---@param x number
---@return number
function math.log10(x) end

---**Lua 5.1–5.2 and LuaJIT** Return the hyperbolic sine of x. The result can overflow for large magnitudes.
---@param x number
---@return number
function math.sinh(x) end

---**Lua 5.1–5.2 and LuaJIT** Return the hyperbolic cosine of x. For real x the result is at least one.
---@param x number
---@return number
function math.cosh(x) end

---**Lua 5.1–5.2 and LuaJIT** Return the hyperbolic tangent of x, a value between −1 and 1.
---@param x number
---@return number
function math.tanh(x) end

return math
