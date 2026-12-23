---@meta

---**Lua 5.3+** Iterate over UTF-8 code points with `utf8.codes`. String indices still count bytes.
utf8 = {}

---Pattern matching one complete UTF-8 byte sequence in a valid string.
---@type string
utf8.charpattern = ""

---**Lua 5.3–5.5**
---Encode code points into a UTF-8 string.
---@param ... integer
---@return string
function utf8.char(...) end

---**Lua 5.3–5.5**
---Iterate byte positions and Unicode code points.
---@param s string
---@param lax? boolean
---@return function
function utf8.codes(s, lax) end

---**Lua 5.3–5.5**
---Decode the characters starting within a byte range.
---@param s string
---@param i? integer
---@param j? integer
---@param lax? boolean
---@return integer
function utf8.codepoint(s, i, j, lax) end

---**Lua 5.3–5.5**
---Count code points. Malformed input returns nil and the first invalid byte position.
---@param s string UTF-8 encoded text.
---@param i? integer Start of the byte range.
---@param j? integer Last byte to include.
---@param lax? boolean Allow code points outside the Unicode range.
---@return integer?
function utf8.len(s, i, j, lax) end

---**Lua 5.3–5.5**
---Find the byte position of a character relative to a starting byte.
---@param s string
---@param n integer
---@param i? integer
---@return integer? firstByte
---@return integer? lastByte Added in Lua 5.5.
function utf8.offset(s, n, i) end

return utf8
