---@meta

---Work with sequences. For example, `table.insert(items, value)` appends a value and `table.remove(items)` pops it.
table = {}

---**Lua 5.1–5.5**
---Join a range of array elements with a separator.
---@param list table
---@param sep? string
---@param i? integer
---@param j? integer
---@return string
function table.concat(list, sep, i, j) end

---**Lua 5.1–5.5**
---Insert a value at a position, or omit the position to append.
---@param list table
---@param pos? integer
---@param value any
function table.insert(list, pos, value) end

---**Lua 5.3–5.5**
---Copy a range, allowing overlapping source and destination.
---@param a1 table
---@param f integer
---@param e integer
---@param t integer
---@param a2? table
---@return table
function table.move(a1, f, e, t, a2) end

---**Lua 5.2–5.5**
---Collect arguments into a table with their count in `n`.
---@param ... any
---@return table
function table.pack(...) end

---**Lua 5.1–5.5**
---Remove and return an element, defaulting to the last one.
---@param list table
---@param pos? integer
---@return any
function table.remove(list, pos) end

---**Lua 5.1–5.5**
---Sort the sequence **in place** using an optional less-than comparator.
---@param list table
---@param comp? function
function table.sort(list, comp) end

---**Lua 5.2–5.5**
---Return elements of an array range as separate results.
---@param list table
---@param i? integer
---@param j? integer
---@return any
function table.unpack(list, i, j) end

---**Lua 5.5**
---Reserve space for a sequence and optional record fields in a new table (Lua 5.5).
---@param nseq integer Initial number of array slots.
---@param nrec? integer Expected number of other keys.
---@return table
function table.create(nseq, nrec) end

---**Lua 5.1 and LuaJIT** Find the largest positive numeric key, or zero
---when none exists. Unlike `#t`, this scans the entire table including holes.
---@param t table
---@return number
function table.maxn(t) end

return table
