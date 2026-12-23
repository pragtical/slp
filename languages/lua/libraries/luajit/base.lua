---@meta
---@version JIT

---Report the current Lua heap size in KiB, rounded down. This is a
---compatibility function. Use `collectgarbage("count")` for a fractional size.
---@return integer
function gcinfo() end

---Create a userdata with no payload. Pass `true` to create a fresh
---metatable, or an existing proxy to share its metatable. Other userdata
---raise an error. For example, `local sentinel = newproxy()` creates a
---unique identity suitable for use as a table key.
---@param prototype? boolean|userdata
---@return userdata
function newproxy(prototype) end
