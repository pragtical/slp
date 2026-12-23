---@meta

---Manipulate byte strings and search Lua patterns. Most functions also support method syntax such as `text:sub(1, 3)`.
string = {}

---**Lua 5.1–5.5**
---Read the byte values at the selected positions.
---@param s string
---@param i? integer
---@param j? integer
---@return integer
function string.byte(s, i, j) end

---**Lua 5.1–5.5**
---Build a string from byte values.
---@param ... integer
---@return string
function string.char(...) end

---**Lua 5.1–5.5**
---Return the first and last matching byte positions. Enable `plain` to search literally.
---@param s string
---@param pattern string
---@param init? integer
---@param plain? boolean
---@return integer?
function string.find(s, pattern, init, plain) end

---**Lua 5.1–5.5**
---Format values with a printf-style template.
---@param s string
---@param ... any
---@return string
function string.format(s, ...) end

---**Lua 5.1–5.5**
---Iterate over successive matches or captures.
---@param s string
---@param pattern string
---@param init? integer
---@return function
function string.gmatch(s, pattern, init) end

---**Lua 5.1–5.5**
---Replace matches and return the new string and substitution count.
---@param s string
---@param pattern string
---@param repl string|table|function
---@param n? integer
---@return string
---@return integer
function string.gsub(s, pattern, repl, n) end

---**Lua 5.1–5.5**
---Count bytes, including embedded zeros.
---@param s string
---@return integer
function string.len(s) end

---**Lua 5.1–5.5**
---Convert uppercase letters according to the current locale.
---@param s string
---@return string
function string.lower(s) end

---**Lua 5.1–5.5**
---Return the first match or its captures.
---@param s string
---@param pattern string
---@param init? integer
---@return string?
function string.match(s, pattern, init) end

---**Lua 5.3–5.5**
---Encode values into a binary string according to the format.
---@param fmt string
---@param ... any
---@return string
function string.pack(fmt, ...) end

---**Lua 5.3–5.5**
---Calculate the size of a fixed-width packing format in bytes.
---@param fmt string
---@return integer
function string.packsize(fmt) end

---**Lua 5.1–5.5**
---Repeat the string, optionally separating copies.
---@param s string
---@param n integer
---@param sep? string
---@return string
function string.rep(s, n, sep) end

---**Lua 5.1–5.5**
---Reverse the order of bytes in the string.
---@param s string
---@return string
function string.reverse(s) end

---**Lua 5.1–5.5**
---Extract bytes from `i` through `j`, inclusive. Negative offsets count from the end.
---@param s string
---@param i integer First byte, starting at 1.
---@param j? integer Last byte. Defaults to -1.
---@return string
function string.sub(s, i, j) end

---**Lua 5.3–5.5**
---Decode binary data. The last result is the next unread byte position.
---@param fmt string
---@param s string
---@param pos? integer
---@return any
function string.unpack(fmt, s, pos) end

---**Lua 5.1–5.5**
---Convert lowercase letters according to the current locale.
---@param s string
---@return string
function string.upper(s) end

---**Lua 5.1–5.5**
---Lua 5.3 added `strip` to omit debug information.
---@param f function
---@param strip? boolean
---@return string
function string.dump(f, strip) end

return string
