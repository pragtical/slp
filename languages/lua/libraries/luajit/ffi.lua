---@meta ffi
---@version JIT

---Declare C types and call native libraries through the LuaJIT FFI.
ffi = {}

---Access symbols declared with `ffi.cdef` in the default C namespace.
---@type ffi.namespace
ffi.C = nil

---Operating system targeted by this LuaJIT build.
---@type string
ffi.os = nil

---CPU architecture targeted by this LuaJIT build.
---@type string
ffi.arch = nil

---Register C declarations, including types and function prototypes. Preprocess headers before passing them here.
---@param declarations string
function ffi.cdef(declarations) end

---Load a shared library and return its C namespace. On POSIX, `global` exposes its symbols to other libraries.
---@param name string
---@param global? boolean
---@return ffi.namespace
function ffi.load(name, global) end

---Allocate a C value. For a variable-length type, supply the element count before any initializers.
---@param ct string|ctype
---@param ... any
---@return cdata
function ffi.new(ct, ...) end

---Resolve a C type once and reuse the result as a constructor. Extra arguments replace `$` placeholders.
---@param ct string|ctype
---@param ... any
---@return ctype
function ffi.typeof(ct, ...) end

---Convert a value with C cast semantics, including explicit pointer conversions.
---@param ct string|ctype
---@param value any
---@return cdata
function ffi.cast(ct, value) end

---Permanently attach a metatable to a C type and return its constructor.
---@param ct string|ctype
---@param metatable table
---@return ctype
function ffi.metatype(ct, metatable) end

---Associate a finalizer with the object and return it. Pass `nil` to remove the finalizer.
---@param object cdata
---@param finalizer function|cdata|nil
---@return cdata
function ffi.gc(object, finalizer) end

---Get the size in bytes. Supply `count` for a variable-length type. An unknown size yields `nil`.
---@param ct string|ctype|cdata
---@param count? integer
---@return integer?
function ffi.sizeof(ct, count) end

---Get the alignment requirement of a C type in bytes.
---@param ct string|ctype|cdata
---@return integer
function ffi.alignof(ct) end

---Find the byte offset of a member. Bit fields also return a bit position and width.
---@param ct string|ctype|cdata
---@param field string
---@return integer?
---@return integer?
---@return integer?
function ffi.offsetof(ct, field) end

---Test whether a value is compatible with the specified C type.
---@param ct string|ctype
---@param value any
---@return boolean
function ffi.istype(ct, value) end

---Read the saved C error number and optionally replace it. Check the C function's return value first.
---@param newerr? integer
---@return integer
function ffi.errno(newerr) end

---Copy `len` bytes into a Lua string, or read up to the first zero byte when the length is omitted.
---@param ptr cdata
---@param len? integer
---@return string
function ffi.string(ptr, len) end

---Copy bytes to writable memory. Omitting `len` for a Lua string includes its terminating zero byte.
---@param dst cdata
---@param src cdata|string
---@param len? integer
function ffi.copy(dst, src, len) end

---Write `len` copies of a byte to writable memory. The default byte is zero.
---@param dst cdata
---@param len integer
---@param byte? integer
function ffi.fill(dst, len, byte) end

---Test a target ABI property such as `64bit`, `le`, `be` or `fpu`.
---@param flag string
---@return boolean
function ffi.abi(flag) end

---Inspect an internal C type ID. The result format depends on the LuaJIT build.
---@param id integer
---@return table?
function ffi.typeinfo(id) end
