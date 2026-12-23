---@meta
---@version JIT

---Inspect the running LuaJIT engine and control trace compilation.
jit = {}

---Human-readable LuaJIT version, including the release identifier.
---@type string
jit.version = nil

---Numeric version for comparisons, for example `20100` for LuaJIT 2.1.
---@type integer
jit.version_num = nil

---Target operating system of the VM.
---@type string
jit.os = nil

---Target CPU architecture of the VM.
---@type string
jit.arch = nil

---Enable the compiler globally or for a function. Pass `true` for the caller and a second `true` to include nested functions.
---@param func? function|boolean
---@param recursive? boolean
function jit.on(func, recursive) end

---Disable compilation globally or for a function. Pass `true` for the caller and a second `true` to include nested functions.
---@param func? function|boolean
---@param recursive? boolean
function jit.off(func, recursive) end

---Discard compiled traces globally, for a function, or by trace number.
---@overload fun(trace: integer)
---@param func? function|boolean
---@param recursive? boolean
function jit.flush(func, recursive) end

---Get the compiler's enabled state followed by CPU features and active optimization flags.
---@return boolean
---@return ...string
function jit.status() end

---Subscribe to a VM event such as `trace` or `record`. Omit the event to detach this callback.
---@param callback function
---@param event? string
function jit.attach(callback, event) end

---Get the build's security level for a setting such as `strhash`, `strid`, `prng` or `mcode`.
---@param option string
---@return integer
function jit.security(option) end
