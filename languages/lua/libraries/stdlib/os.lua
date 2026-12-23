---@meta

---Access the host clock, environment and filesystem. Check the error result of operations such as `os.rename`.
os = {}

---**Lua 5.1–5.5**
---Measure CPU time consumed by the process in seconds.
---@return number
function os.clock() end

---**Lua 5.1–5.5**
---Format a timestamp. Use `"*t"` to obtain a table of date fields.
---@param format? string
---@param time? integer
---@return string|table
function os.date(format, time) end

---**Lua 5.1–5.5**
---Compute the difference between two timestamps in seconds.
---@param t2 integer
---@param t1 integer
---@return number
function os.difftime(t2, t1) end

---**Lua 5.1–5.5**
---Run a system command, or check for a command processor when called without arguments.
---@param command? string
---@return boolean?
function os.execute(command) end

---**Lua 5.1–5.5**
---Terminate the process with the specified status.
---@param code? integer|boolean
---@param close? boolean
---@return never
function os.exit(code, close) end

---**Lua 5.1–5.5**
---Look up an environment variable by name.
---@param varname string
---@return string?
function os.getenv(varname) end

---**Lua 5.1–5.5**
---Remove a file or empty directory.
---@param filename string
---@return boolean?
function os.remove(filename) end

---**Lua 5.1–5.5**
---Move or rename a file or directory.
---@param oldname string
---@param newname string
---@return boolean?
function os.rename(oldname, newname) end

---**Lua 5.1–5.5**
---Change a locale category, or pass nil to query the current locale.
---@param locale string?
---@param category? string
---@return string?
function os.setlocale(locale, category) end

---**Lua 5.1–5.5**
---Get the current timestamp or construct one from local date fields.
---@param date? table
---@return integer
function os.time(date) end

---**Lua 5.1–5.5**
---Request a name for a temporary file.
---@return string
function os.tmpname() end

return os
