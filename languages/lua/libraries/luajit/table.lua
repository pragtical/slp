---@meta
---@version JIT

---Visit all key-value pairs in unspecified order. Iteration stops when
---the callback returns a non-nil value, including `false`. For new code
---use a `pairs` loop so early returns are explicit.
---@param t table
---@param callback fun(key: any, value: any): any
---@return any
function table.foreach(t, callback) end

---Visit the sequence in index order, passing the index and value to the
---callback. Return its first non-nil result. Prefer `ipairs` for new code.
---@param t table
---@param callback fun(index: integer, value: any): any
---@return any
function table.foreachi(t, callback) end

---Return the sequence length as with `#t`. Holes make the boundary
---ambiguous. Track an explicit count for sparse tables.
---@param t table
---@return integer
function table.getn(t) end
