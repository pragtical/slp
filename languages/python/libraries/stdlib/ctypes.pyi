"""
create and manipulate C data types in Python
"""

def POINTER(cls: str) -> type[Any]:
  """
  Create and return a new ctypes pointer type.
  """
  ...

def POINTER(cls: None) -> type[c_void_p]:
  """
  Create and return a new ctypes pointer type.
  """
  ...

def POINTER(cls: type[_CT]) -> type[_Pointer[_CT]]:
  """
  Create and return a new ctypes pointer type.
  """
  ...

def pointer(obj: _CT) -> _Pointer[_CT]:
  """
  Create a new pointer instance, pointing to 'obj'.
  """
  ...

CField: _CField
"""
Declared as `CField = _CField`.
"""

DEFAULT_MODE: int
"""
The default mode which is used to load shared libraries.  On OSX 10.3, this is *RTLD_GLOBAL*, otherwise it is the same as *RTLD_LOCAL*.
"""

class ArgumentError(Exception):
  """
  Common base class for all non-exit exceptions.
  """

class CDLL:
  """
  An instance of this class represents a loaded dll/shared library, exporting functions using the standard C calling convention (named 'cdecl' on Windows).
  """

class OleDLL(CDLL):
  """
  See `ctypes.CDLL`, the superclass, for common information.
  """

class WinDLL(CDLL):
  """
  See `ctypes.CDLL`, the superclass, for common information.
  """

class PyDLL(CDLL):
  """
  This class represents the Python library itself. It allows accessing Python API functions. The GIL is not released, and Python exceptions are handled correctly.
  """

class LibraryLoader:
  """
  Class which loads shared libraries.  *dlltype* should be one of the
  """

  def LoadLibrary(self, name: str) -> _DLLT:
    """
    Load a shared library into the process and return it.  This method always returns a new instance of the library.
    """
    ...

cdll: LibraryLoader[CDLL]
"""
Creates `CDLL` instances.
"""

windll: LibraryLoader[WinDLL]
"""
Creates `WinDLL` instances.
"""

oledll: LibraryLoader[OleDLL]
"""
Creates `OleDLL` instances.
"""

pydll: LibraryLoader[PyDLL]
"""
Creates `PyDLL` instances.
"""

pythonapi: PyDLL
"""
An instance of `PyDLL` that exposes Python C API functions as attributes.  Note that all these functions are assumed to return C
"""

def CFUNCTYPE(restype: type[_CData | _CDataType] | None, *argtypes: type[_CData | _CDataType], use_errno: bool=False, use_last_error: bool=False) -> type[_CFunctionType]:
  """
  restype: the result type argtypes: a sequence specifying the argument types
  """
  ...

def WINFUNCTYPE(restype: type[_CData | _CDataType] | None, *argtypes: type[_CData | _CDataType], use_errno: bool=False, use_last_error: bool=False) -> type[_CFunctionType]:
  """
  The returned function prototype creates functions that use the `stdcall` calling convention.  The function will release the GIL during the call.  *use_errno* and *use_last_error* have the same meaning as above.
  """
  ...

def PYFUNCTYPE(restype: type[_CData | _CDataType] | None, *argtypes: type[_CData | _CDataType]) -> type[_CFunctionType]:
  """
  The returned function prototype creates functions that use the Python calling convention.  Unlike `CFUNCTYPE` and `WINFUNCTYPE`, ctypes does *not* release the GIL before calling the foreign function, so the function may safely use the Python C API. Note that this does not prevent the GIL from being released *during* the call.
  """
  ...

def cast(obj: _CData | _CDataType | _CArgObject | int, typ: type[_CastT]) -> _CastT:
  """
  This function is similar to the cast operator in C. It returns a new instance of *type* which points to the same memory block as *obj*.  *type* must be a pointer type, and *obj* must be an object that can be interpreted as a pointer.
  """
  ...

def create_string_buffer(init: int | bytes, size: int | None=None) -> Array[c_char]:
  """
  This function creates a mutable character buffer. The returned object is a ctypes array of `c_char`.
  """
  ...

c_buffer: create_string_buffer
"""
Declared as `c_buffer = create_string_buffer`.
"""

def create_unicode_buffer(init: int | str, size: int | None=None) -> Array[c_wchar]:
  """
  This function creates a mutable unicode character buffer. The returned object is a ctypes array of `c_wchar`.
  """
  ...

def SetPointerType(pointer: type[_Pointer[Any]], cls: _CTypeBaseType) -> None:
  """
  Set pointer type for `ctypes`.
  """
  ...

def ARRAY(typ: _CT, len: int) -> Array[_CT]:
  """
  Create the array type `typ * len`. Call the returned type to allocate a fixed-length array of C values.
  """
  ...

def DllCanUnloadNow() -> int:
  """
  This function is a hook which allows implementing in-process COM servers with ctypes.  It is called from the DllCanUnloadNow function that the _ctypes extension dll exports.
  """
  ...

def DllGetClassObject(rclsid: Any, riid: Any, ppv: Any) -> int:
  """
  This function is a hook which allows implementing in-process COM servers with ctypes.  It is called from the DllGetClassObject function that the `_ctypes` extension dll exports.
  """
  ...

GetLastError: _GetLastErrorFunctionType
"""
Returns the last error code set by Windows in the calling thread. This function calls the Windows `GetLastError()` function directly, it does not return the ctypes-private copy of the error code.
"""

memmove: _MemmoveFunctionType
"""
Same as the standard C memmove library function: copies *count* bytes from *src* to *dst*. *dst* and *src* must be integers or ctypes instances that can be converted to pointers.
"""

memset: _MemsetFunctionType
"""
Same as the standard C memset library function: fills the memory block at address *dst* with *count* bytes of value *c*. *dst* must be an integer specifying an address, or a ctypes instance.
"""

def string_at(ptr: _CVoidConstPLike, size: int=-1) -> bytes:
  """
  Return the byte string at void *ptr.
  """
  ...

def WinError(code: int | None=None, descr: str | None=None) -> OSError:
  """
  Creates an instance of `OSError`.  If *code* is not specified,
  """
  ...

def wstring_at(ptr: _CVoidConstPLike, size: int=-1) -> str:
  """
  Return the wide-character string at void *ptr.
  """
  ...

def memoryview_at(ptr: _CVoidConstPLike, size: int, readonly: bool=False) -> memoryview:
  """
  Return a memoryview representing the memory at void *ptr.
  """
  ...

class py_object(_CanCastTo):
  """
  Store a Python object reference as a C `PyObject *`. Initialize it with the object to pass through a compatible C interface.
  """

class c_bool:
  """
  Represent the C `_Bool` type. Read or assign a Python Boolean through `.value`.
  """

class c_byte:
  """
  Wrap a C `signed char` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_byte)` to check its width on the current platform.
  """

class c_ubyte:
  """
  Wrap a C `unsigned char` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_ubyte)` to check its width on the current platform.
  """

class c_short:
  """
  Wrap a C `short` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_short)` to check its width on the current platform.
  """

class c_ushort:
  """
  Wrap a C `unsigned short` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_ushort)` to check its width on the current platform.
  """

class c_long:
  """
  Wrap a C `long` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_long)` to check its width on the current platform.
  """

class c_ulong:
  """
  Wrap a C `unsigned long` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_ulong)` to check its width on the current platform.
  """

class c_int:
  """
  Wrap a C `int` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_int)` to check its width on the current platform.
  """

class c_uint:
  """
  Wrap a C `unsigned int` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_uint)` to check its width on the current platform.
  """

class c_longlong:
  """
  Wrap a C `long long` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_longlong)` to check its width on the current platform.
  """

class c_ulonglong:
  """
  Wrap a C `unsigned long long` value for foreign function arguments and structure fields. Use `ctypes.sizeof(c_ulonglong)` to check its width on the current platform.
  """

c_int8: c_byte
"""
Declared as `c_int8 = c_byte`.
"""

c_uint8: c_ubyte
"""
Declared as `c_uint8 = c_ubyte`.
"""

class c_int16:
  """
  Fixed-width signed 16-bit integer. Use `c_int16` for a C `int16_t` field when the width must be independent of the platform.
  """

class c_uint16:
  """
  Fixed-width unsigned 16-bit integer. Use `c_uint16` for a C `uint16_t` field when the width must be independent of the platform.
  """

class c_int32:
  """
  Fixed-width signed 32-bit integer. Use `c_int32` for a C `int32_t` field when the width must be independent of the platform.
  """

class c_uint32:
  """
  Fixed-width unsigned 32-bit integer. Use `c_uint32` for a C `uint32_t` field when the width must be independent of the platform.
  """

class c_int64:
  """
  Fixed-width signed 64-bit integer. Use `c_int64` for a C `int64_t` field when the width must be independent of the platform.
  """

class c_uint64:
  """
  Fixed-width unsigned 64-bit integer. Use `c_uint64` for a C `uint64_t` field when the width must be independent of the platform.
  """

class c_ssize_t:
  """
  Signed pointer-sized integer for sizes and indices that can also use negative sentinel values.
  """

class c_size_t:
  """
  Unsigned C `size_t` used for lengths, allocation sizes and byte counts. Its width follows the target ABI.
  """

class c_float:
  """
  Wrap a C `float` value for foreign function arguments and structure fields. Read `.value` as a Python float. Conversion can lose precision.
  """

class c_double:
  """
  Wrap a C `double` value for foreign function arguments and structure fields. Read `.value` as a Python float. Conversion can lose precision.
  """

class c_longdouble:
  """
  Wrap a C `long double` value for foreign function arguments and structure fields. Read `.value` as a Python float. Conversion can lose precision.
  """

class c_double_complex:
  """
  C `double _Complex` value, available in Python 3.14 where the platform supports complex C types. The `value` attribute holds a Python complex number.
  """

class c_float_complex:
  """
  C `float _Complex` value, available in Python 3.14 where the platform supports complex C types. The `value` attribute holds a Python complex number.
  """

class c_longdouble_complex:
  """
  C `long double _Complex` value, available in Python 3.14 where the platform supports complex C types. The `value` attribute holds a Python complex number.
  """

class c_char:
  """
  Represent one C `char` with a single-byte `bytes` value. Use `c_char_p` for NUL-terminated strings.
  """

class c_char_p(_PointerLike):
  """
  Pointer to a NUL-terminated sequence of bytes. Use `POINTER(c_char)` with an explicit length for binary data.
  """

  def from_param(self, value: Any, /) -> Self | _CArgObject:
    """
    This method adapts *obj* to a ctypes type. It is called with the actual object used in a foreign function call when the type is present in the foreign function's `_CFuncPtr.argtypes` tuple; it must return an object that can be used as a function call parameter.
    """
    ...

class c_void_p(_PointerLike):
  """
  Generic C pointer represented by an integer address or `None` for a null pointer. Cast to a typed pointer before dereferencing.
  """

  def from_param(self, value: Any, /) -> Self | _CArgObject:
    """
    This method adapts *obj* to a ctypes type. It is called with the actual object used in a foreign function call when the type is present in the foreign function's `_CFuncPtr.argtypes` tuple; it must return an object that can be used as a function call parameter.
    """
    ...

c_voidp: c_void_p
"""
Declared as `c_voidp = c_void_p`.
"""

class c_wchar:
  """
  Represent one wide C character as a one-character Python string. The width of `wchar_t` depends on the platform.
  """

class c_wchar_p(_PointerLike):
  """
  Pointer to a NUL-terminated wide string. Pass a Python string and keep the storage alive for the duration of the foreign call.
  """

  def from_param(self, value: Any, /) -> Self | _CArgObject:
    """
    This method adapts *obj* to a ctypes type. It is called with the actual object used in a foreign function call when the type is present in the foreign function's `_CFuncPtr.argtypes` tuple; it must return an object that can be used as a function call parameter.
    """
    ...

class HRESULT:
  """
  Represents a `!HRESULT` value, which contains success or error information for a function or method call.
  """

c_time_t: type[c_int32 | c_int64 | c_int | c_long | c_longlong]
"""
Represents the C `time_t` datatype. Usually an alias for another integer type.
"""

RTLD_GLOBAL: int
"""
Flag to use as *mode* parameter.  On platforms where this flag is not available, it is defined as the integer zero.
"""

RTLD_LOCAL: int
"""
Flag to use as *mode* parameter.  On platforms where this is not available, it is the same as *RTLD_GLOBAL*.
"""

class Array:
  """
  Abstract base class for arrays.
  """

  raw: bytes
  """
  Read `value.raw` on a `Array` instance. The annotated type is `bytes`.
  """

  def raw(self, value: ReadableBuffer) -> None:
    """
    Call `obj.raw(value)` on a `Array` instance. The operation returns no value.
    """
    ...

  value: Any
  """
  Read `value.value` on a `Array` instance. The annotated type is `Any`.
  """

class Structure:
  """
  Abstract base class for structures in *native* byte order.
  """

class Union:
  """
  Abstract base class for unions in native byte order.
  """

def addressof(obj: _CData | _CDataType, /) -> int:
  """
  Returns the address of the memory buffer as integer.  *obj* must be an instance of a ctypes type.
  """
  ...

def alignment(obj_or_type: _CData | _CDataType | type[_CData | _CDataType], /) -> int:
  """
  Returns the alignment requirements of a ctypes type. *obj_or_type* must be a ctypes type or instance.
  """
  ...

def byref(obj: _CData | _CDataType, offset: int=0, /) -> _CArgObject:
  """
  Returns a light-weight pointer to *obj*, which must be an instance of a ctypes type.  *offset* defaults to zero, and must be an integer that will be added to the internal pointer value.
  """
  ...

def byref(obj: _CData | _CDataType, offset: int=0) -> _CArgObject:
  """
  Returns a light-weight pointer to *obj*, which must be an instance of a ctypes type.  *offset* defaults to zero, and must be an integer that will be added to the internal pointer value.
  """
  ...

def get_errno() -> int:
  """
  Returns the current value of the ctypes-private copy of the system
  """
  ...

def resize(obj: _CData | _CDataType, size: int, /) -> None:
  """
  This function resizes the internal memory buffer of *obj*, which must be an instance of a ctypes type.  It is not possible to make the buffer smaller than the native size of the objects type, as given by `sizeof(type(obj))`, but it is possible to enlarge the buffer.
  """
  ...

def set_errno(value: int, /) -> int:
  """
  Set the current value of the ctypes-private copy of the system `errno` variable in the calling thread to *value* and return the previous value.
  """
  ...

def sizeof(obj_or_type: _CData | _CDataType | type[_CData | _CDataType], /) -> int:
  """
  Returns the size in bytes of a ctypes type or instance memory buffer. Does the same as the C `sizeof` operator.
  """
  ...

class BigEndianStructure(Structure):
  """
  Abstract base class for structures in *big endian* byte order.
  """

class LittleEndianStructure(Structure):
  """
  Abstract base class for structures in *little endian* byte order.
  """

def FormatError(code: int=...) -> str:
  """
  Returns a textual description of the error code *code*.  If no error code is specified, the last error code is used by calling the Windows API function
  """
  ...

def get_last_error() -> int:
  """
  Returns the current value of the ctypes-private copy of the system
  """
  ...

def set_last_error(value: int) -> int:
  """
  Sets the current value of the ctypes-private copy of the system
  """
  ...

class COMError(Exception):
  """
  This exception is raised when a COM method call failed.
  """

  hresult: int
  """
  The integer value representing the error code.
  """

  text: str | None
  """
  The error message.
  """

  details: _COMError_Details
  """
  The 5-tuple `(descr, source, helpfile, helpcontext, progid)`.
  """

def CopyComPointer(src: _PointerLike, dst: _PointerLike | _CArgObject) -> int:
  """
  Copies a COM pointer from *src* to *dst* and returns the Windows specific
  """
  ...

class BigEndianUnion(Union):
  """
  Abstract base class for unions in *big endian* byte order.
  """

class LittleEndianUnion(Union):
  """
  Abstract base class for unions in *little endian* byte order.
  """
