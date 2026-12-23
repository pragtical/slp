---@meta string.buffer
---@version JIT

---Use `require('string.buffer')` for mutable byte buffers and binary serialization.
string.buffer = {}

---Create an empty buffer. Optionally preallocate bytes or supply serialization dictionaries.
---@overload fun(options: table): string.buffer.Buffer
---@param size? integer
---@param options? table
---@return string.buffer.Buffer
function string.buffer.new(size, options) end

---Serialize a supported Lua value to a binary string.
---@param value any
---@return string
function string.buffer.encode(value) end

---Read one serialized Lua value from a binary string.
---@param data string
---@return any
function string.buffer.decode(data) end

---Discard all bytes while keeping the allocation for reuse.
---@return string.buffer.Buffer
function string.buffer.Buffer:reset() end

---Release the allocation. The empty buffer can be reused.
---@return string.buffer.Buffer
function string.buffer.Buffer:free() end

---Append strings, numbers or other buffers in argument order.
---@param ... any
---@return string.buffer.Buffer
function string.buffer.Buffer:put(...) end

---Format arguments as in `string.format` and append the result.
---@param fmt string
---@param ... any
---@return string.buffer.Buffer
function string.buffer.Buffer:putf(fmt, ...) end

---Copy `len` bytes from a C pointer into the buffer.
---@param ptr cdata
---@param len integer
---@return string.buffer.Buffer
function string.buffer.Buffer:putcdata(ptr, len) end

---Replace the contents by referencing a string or a C memory region. Supply a length for a pointer.
---@param source string|cdata
---@param len? integer
---@return string.buffer.Buffer
function string.buffer.Buffer:set(source, len) end

---Get a writable pointer and available byte count. Call `commit` after writing.
---@param size integer
---@return cdata
---@return integer
function string.buffer.Buffer:reserve(size) end

---Append the number of bytes written into space obtained from `reserve`.
---@param used integer
---@return string.buffer.Buffer
function string.buffer.Buffer:commit(used) end

---Get a pointer to the readable bytes and their length. Use the pointer before modifying the buffer.
---@return cdata
---@return integer
function string.buffer.Buffer:ref() end

---Consume up to `len` bytes from the front.
---@param len integer
---@return string.buffer.Buffer
function string.buffer.Buffer:skip(len) end

---Consume one string per requested length, or all remaining bytes with no arguments.
---@param ... integer
---@return string
---@return ...string
function string.buffer.Buffer:get(...) end

---Copy the readable bytes to a string without consuming them.
---@return string
function string.buffer.Buffer:tostring() end

---Append a serialized Lua value to this buffer.
---@param value any
---@return string.buffer.Buffer
function string.buffer.Buffer:encode(value) end

---Consume the next serialized value, leaving any following bytes in the buffer.
---@return any
function string.buffer.Buffer:decode() end
