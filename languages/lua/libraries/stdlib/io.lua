---@meta

---Open streams and select default input and output. Check both results of `io.open` before reading a file.
---@class iolib
---@field stdin file # Standard input stream. Read one line with `io.stdin:read("l")` on Lua 5.3 and later.
---@field stdout file # Standard output stream. Use `io.stdout:flush()` after writing an interactive prompt without a newline.
---@field stderr file # Standard error stream. Use `io.stderr:write(message, "\n")` to keep diagnostics separate from ordinary output.
io = {}

---**Lua 5.1–5.5**
---Close a file or the current output stream.
---@param file? file
---@return boolean?
function io.close(file) end

---**Lua 5.1–5.5**
---Flush buffered writes to the default output stream.
---@return boolean?
function io.flush() end

---**Lua 5.1–5.5**
---Get or set the default input stream.
---@param file? string|file
---@return file
function io.input(file) end

---**Lua 5.1–5.5**
---Iterate over lines or formatted records, closing a named file at end of input.
---@param filename? string
---@param ... any
---@return function
function io.lines(filename, ...) end

---**Lua 5.1–5.5**
---Open a file. On failure the second result describes the error.
---@param filename string Path of the file to open.
---@param mode? string Use `"r"` to read, `"w"` to truncate, or `"a"` to append. Add `"b"` for binary data.
---@return file?
function io.open(filename, mode) end

---**Lua 5.1–5.5**
---Get or set the default output stream.
---@param file? string|file
---@return file
function io.output(file) end

---**Lua 5.1–5.5**
---Start a process and open a pipe for reading or writing where supported.
---@param prog string
---@param mode? string
---@return file?
function io.popen(prog, mode) end

---**Lua 5.1–5.5**
---Read from the current input stream using the supplied formats.
---@param ... any
---@return any
function io.read(...) end

---**Lua 5.1–5.5**
---Open a temporary file that is removed when closed.
---@return file?
function io.tmpfile() end

---**Lua 5.1–5.5**
---Distinguish open files, closed files and other values.
---@param file any
---@return "file" | "closed file" | nil
function io.type(file) end

---**Lua 5.1–5.5**
---Write values to the default output stream without a trailing newline.
---@param ... string|number
---@return file?
function io.write(...) end

---A stream returned by `io.open` or `io.popen`. Use colon calls such as `file:read()` and close the handle after use.
---@class file
local file = {}

---**Lua 5.1–5.5**
---Close this stream and flush buffered output.
---@return boolean?
function file:close() end

---**Lua 5.1–5.5**
---Send pending output to the underlying stream.
---@return boolean?
function file:flush() end

---**Lua 5.1–5.5**
---Iterate over records without closing the stream automatically.
---@param ... any
---@return function
function file:lines(...) end

---**Lua 5.1–5.5**
---Read a line, a byte count or formatted data from the stream.
---@param ... any
---@return any
function file:read(...) end

---**Lua 5.1–5.5**
---Query or change the byte position relative to `"set"`, `"cur"` or `"end"`.
---@param whence? string
---@param offset? integer
---@return integer?
function file:seek(whence, offset) end

---**Lua 5.1–5.5**
---Select unbuffered, full or line buffering for the file.
---@param mode string
---@param size? integer
---@return boolean?
function file:setvbuf(mode, size) end

---**Lua 5.1–5.5**
---Write each argument and return the stream on success.
---@param ... string|number
---@return file?
function file:write(...) end

return io
