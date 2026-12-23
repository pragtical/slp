"""
Import `ctypes.wintypes` for wintypes support. Its public interface includes `VARIANT_BOOL`, `WPARAM`, `LPARAM` and `RECT`.
"""

BYTE: c_ubyte
"""
Declared as `BYTE = c_ubyte`. Use the symbolic name because values can differ between platforms or releases.
"""

BYTE: c_byte
"""
Declared as `BYTE = c_byte`. Use the symbolic name because values can differ between platforms or releases.
"""

WORD: c_ushort
"""
Declared as `WORD = c_ushort`. Use the symbolic name because values can differ between platforms or releases.
"""

DWORD: c_ulong
"""
Declared as `DWORD = c_ulong`. Use the symbolic name because values can differ between platforms or releases.
"""

CHAR: c_char
"""
Declared as `CHAR = c_char`. Use the symbolic name because values can differ between platforms or releases.
"""

WCHAR: c_wchar
"""
Declared as `WCHAR = c_wchar`. Use the symbolic name because values can differ between platforms or releases.
"""

UINT: c_uint
"""
Declared as `UINT = c_uint`. Use the symbolic name because values can differ between platforms or releases.
"""

INT: c_int
"""
Declared as `INT = c_int`. Use the symbolic name because values can differ between platforms or releases.
"""

DOUBLE: c_double
"""
Declared as `DOUBLE = c_double`. Use the symbolic name because values can differ between platforms or releases.
"""

FLOAT: c_float
"""
Declared as `FLOAT = c_float`. Use the symbolic name because values can differ between platforms or releases.
"""

BOOLEAN: BYTE
"""
Declared as `BOOLEAN = BYTE`. Use the symbolic name because values can differ between platforms or releases.
"""

BOOL: c_long
"""
Declared as `BOOL = c_long`. Use the symbolic name because values can differ between platforms or releases.
"""

class VARIANT_BOOL:
  """
  A 16-bit Windows Automation Boolean. Read `.value` as a Python Boolean. The native representation uses −1 for true and zero for false.
  """

ULONG: c_ulong
"""
Declared as `ULONG = c_ulong`. Use the symbolic name because values can differ between platforms or releases.
"""

LONG: c_long
"""
Declared as `LONG = c_long`. Use the symbolic name because values can differ between platforms or releases.
"""

USHORT: c_ushort
"""
Declared as `USHORT = c_ushort`. Use the symbolic name because values can differ between platforms or releases.
"""

SHORT: c_short
"""
Declared as `SHORT = c_short`. Use the symbolic name because values can differ between platforms or releases.
"""

LARGE_INTEGER: c_longlong
"""
Declared as `LARGE_INTEGER = c_longlong`. Use the symbolic name because values can differ between platforms or releases.
"""

ULARGE_INTEGER: c_ulonglong
"""
Declared as `ULARGE_INTEGER = c_ulonglong`. Use the symbolic name because values can differ between platforms or releases.
"""

OLESTR: c_wchar_p
"""
Declared as `OLESTR = c_wchar_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPOLESTR: c_wchar_p
"""
Declared as `LPOLESTR = c_wchar_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPCOLESTR: c_wchar_p
"""
Declared as `LPCOLESTR = c_wchar_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPWSTR: c_wchar_p
"""
Declared as `LPWSTR = c_wchar_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPCWSTR: c_wchar_p
"""
Declared as `LPCWSTR = c_wchar_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPSTR: c_char_p
"""
Declared as `LPSTR = c_char_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPCSTR: c_char_p
"""
Declared as `LPCSTR = c_char_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPVOID: c_void_p
"""
Declared as `LPVOID = c_void_p`. Use the symbolic name because values can differ between platforms or releases.
"""

LPCVOID: c_void_p
"""
Declared as `LPCVOID = c_void_p`. Use the symbolic name because values can differ between platforms or releases.
"""

class WPARAM:
  """
  An unsigned integer type with the same size as `ctypes.c_void_p`.
  """

class LPARAM:
  """
  A signed integer type with the same size as `ctypes.c_void_p`.
  """

ATOM: WORD
"""
Declared as `ATOM = WORD`. Use the symbolic name because values can differ between platforms or releases.
"""

LANGID: WORD
"""
Declared as `LANGID = WORD`. Use the symbolic name because values can differ between platforms or releases.
"""

COLORREF: DWORD
"""
Declared as `COLORREF = DWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

LGRPID: DWORD
"""
Declared as `LGRPID = DWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

LCTYPE: DWORD
"""
Declared as `LCTYPE = DWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

LCID: DWORD
"""
Declared as `LCID = DWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

HANDLE: c_void_p
"""
Declared as `HANDLE = c_void_p`. Use the symbolic name because values can differ between platforms or releases.
"""

HACCEL: HANDLE
"""
Declared as `HACCEL = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HBITMAP: HANDLE
"""
Declared as `HBITMAP = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HBRUSH: HANDLE
"""
Declared as `HBRUSH = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HCOLORSPACE: HANDLE
"""
Declared as `HCOLORSPACE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HCONV: HANDLE
"""
Declared as `HCONV = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HCONVLIST: HANDLE
"""
Declared as `HCONVLIST = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HCURSOR: HANDLE
"""
Declared as `HCURSOR = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HDDEDATA: HANDLE
"""
Declared as `HDDEDATA = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HDROP: HANDLE
"""
Declared as `HDROP = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HFILE: INT
"""
Declared as `HFILE = INT`. Use the symbolic name because values can differ between platforms or releases.
"""

HRESULT: LONG
"""
Declared as `HRESULT = LONG`. Use the symbolic name because values can differ between platforms or releases.
"""

HSZ: HANDLE
"""
Declared as `HSZ = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HDC: HANDLE
"""
Declared as `HDC = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HDESK: HANDLE
"""
Declared as `HDESK = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HDWP: HANDLE
"""
Declared as `HDWP = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HENHMETAFILE: HANDLE
"""
Declared as `HENHMETAFILE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HFONT: HANDLE
"""
Declared as `HFONT = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HGDIOBJ: HANDLE
"""
Declared as `HGDIOBJ = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HGLOBAL: HANDLE
"""
Declared as `HGLOBAL = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HHOOK: HANDLE
"""
Declared as `HHOOK = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HICON: HANDLE
"""
Declared as `HICON = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HINSTANCE: HANDLE
"""
Declared as `HINSTANCE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HKEY: HANDLE
"""
Declared as `HKEY = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HKL: HANDLE
"""
Declared as `HKL = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HLOCAL: HANDLE
"""
Declared as `HLOCAL = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HMENU: HANDLE
"""
Declared as `HMENU = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HMETAFILE: HANDLE
"""
Declared as `HMETAFILE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HMODULE: HANDLE
"""
Declared as `HMODULE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HMONITOR: HANDLE
"""
Declared as `HMONITOR = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HPALETTE: HANDLE
"""
Declared as `HPALETTE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HPEN: HANDLE
"""
Declared as `HPEN = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HRGN: HANDLE
"""
Declared as `HRGN = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HRSRC: HANDLE
"""
Declared as `HRSRC = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HSTR: HANDLE
"""
Declared as `HSTR = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HTASK: HANDLE
"""
Declared as `HTASK = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HWINSTA: HANDLE
"""
Declared as `HWINSTA = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

HWND: HANDLE
"""
Declared as `HWND = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

SC_HANDLE: HANDLE
"""
Declared as `SC_HANDLE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

SERVICE_STATUS_HANDLE: HANDLE
"""
Declared as `SERVICE_STATUS_HANDLE = HANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

class RECT(Structure):
  """
  A rectangle with `left`, `top`, `right`, and `bottom` fields, all of type `LONG`.
  """

  left: _CIntLikeField[LONG]
  """
  Read `value.left` on a `RECT` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

  top: _CIntLikeField[LONG]
  """
  Read `value.top` on a `RECT` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

  right: _CIntLikeField[LONG]
  """
  Read `value.right` on a `RECT` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

  bottom: _CIntLikeField[LONG]
  """
  Read `value.bottom` on a `RECT` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

RECTL: RECT
"""
Declared as `RECTL = RECT`. Use the symbolic name because values can differ between platforms or releases.
"""

tagRECT: RECT
"""
Declared as `tagRECT = RECT`.
"""

SMALL_RECT: _SMALL_RECT
"""
Declared as `SMALL_RECT = _SMALL_RECT`. Use the symbolic name because values can differ between platforms or releases.
"""

class POINT(Structure):
  """
  A point with `x` and `y` fields, both of type `LONG`.
  """

  x: _CIntLikeField[LONG]
  """
  Read `value.x` on a `POINT` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

  y: _CIntLikeField[LONG]
  """
  Read `value.y` on a `POINT` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

POINTL: POINT
"""
Declared as `POINTL = POINT`. Use the symbolic name because values can differ between platforms or releases.
"""

tagPOINT: POINT
"""
Declared as `tagPOINT = POINT`.
"""

class SIZE(Structure):
  """
  Dimensions with `cx` and `cy` fields, both of type `LONG`.
  """

  cx: _CIntLikeField[LONG]
  """
  Read `value.cx` on a `SIZE` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

  cy: _CIntLikeField[LONG]
  """
  Read `value.cy` on a `SIZE` instance. The annotated type is `_CIntLikeField[LONG]`.
  """

SIZEL: SIZE
"""
Declared as `SIZEL = SIZE`. Use the symbolic name because values can differ between platforms or releases.
"""

tagSIZE: SIZE
"""
Declared as `tagSIZE = SIZE`.
"""

def RGB(red: int, green: int, blue: int) -> int:
  """
  Returns `red + (green << 8) + (blue << 16)`.
  """
  ...

class FILETIME(Structure):
  """
  A file time with `dwLowDateTime` and `dwHighDateTime` fields, both of type `DWORD`.
  """

  dwLowDateTime: _CIntLikeField[DWORD]
  """
  Read `value.dwLowDateTime` on a `FILETIME` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  dwHighDateTime: _CIntLikeField[DWORD]
  """
  Read `value.dwHighDateTime` on a `FILETIME` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

class MSG(Structure):
  """
  Windows message record. Inspect `hwnd`, `message`, `wParam` and `lParam` before dispatching the message.
  """

  hWnd: _CField[HWND, int | None, HWND | int | None]
  """
  Read `value.hWnd` on a `MSG` instance. Handle `None` before using the value.
  """

  message: _CIntLikeField[UINT]
  """
  Read `value.message` on a `MSG` instance. The annotated type is `_CIntLikeField[UINT]`.
  """

  wParam: _CIntLikeField[WPARAM]
  """
  Read `value.wParam` on a `MSG` instance. The annotated type is `_CIntLikeField[WPARAM]`.
  """

  lParam: _CIntLikeField[LPARAM]
  """
  Read `value.lParam` on a `MSG` instance. The annotated type is `_CIntLikeField[LPARAM]`.
  """

  time: _CIntLikeField[DWORD]
  """
  Read `value.time` on a `MSG` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  pt: _CField[POINT, POINT, POINT]
  """
  Read `value.pt` on a `MSG` instance. The annotated type is `_CField[POINT, POINT, POINT]`.
  """

tagMSG: MSG
"""
Declared as `tagMSG = MSG`.
"""

MAX_PATH: int
"""
Declared as `MAX_PATH = 260`. Use the symbolic name because values can differ between platforms or releases.
"""

class WIN32_FIND_DATAA(Structure):
  """
  Structures used by Windows file-search functions, with the following fields.  `WIN32_FIND_DATAA` uses `CHAR` for its file names, and `WIN32_FIND_DATAW` uses `WCHAR`.
  """

  dwFileAttributes: _CIntLikeField[DWORD]
  """
  Read `value.dwFileAttributes` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  ftCreationTime: _CField[FILETIME, FILETIME, FILETIME]
  """
  Read `value.ftCreationTime` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CField[FILETIME, FILETIME, FILETIME]`.
  """

  ftLastAccessTime: _CField[FILETIME, FILETIME, FILETIME]
  """
  Read `value.ftLastAccessTime` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CField[FILETIME, FILETIME, FILETIME]`.
  """

  ftLastWriteTime: _CField[FILETIME, FILETIME, FILETIME]
  """
  Read `value.ftLastWriteTime` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CField[FILETIME, FILETIME, FILETIME]`.
  """

  nFileSizeHigh: _CIntLikeField[DWORD]
  """
  Read `value.nFileSizeHigh` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  nFileSizeLow: _CIntLikeField[DWORD]
  """
  Read `value.nFileSizeLow` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  dwReserved0: _CIntLikeField[DWORD]
  """
  Read `value.dwReserved0` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  dwReserved1: _CIntLikeField[DWORD]
  """
  Read `value.dwReserved1` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  cFileName: _CField[Array[CHAR], bytes, bytes]
  """
  Read `value.cFileName` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CField[Array[CHAR], bytes, bytes]`.
  """

  cAlternateFileName: _CField[Array[CHAR], bytes, bytes]
  """
  Read `value.cAlternateFileName` on a `WIN32_FIND_DATAA` instance. The annotated type is `_CField[Array[CHAR], bytes, bytes]`.
  """

class WIN32_FIND_DATAW(Structure):
  """
  File metadata returned by the wide-character Windows search APIs. Read `cFileName` as Unicode and inspect `dwFileAttributes` for directory and file flags.
  """

  dwFileAttributes: _CIntLikeField[DWORD]
  """
  Read `value.dwFileAttributes` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  ftCreationTime: _CField[FILETIME, FILETIME, FILETIME]
  """
  Read `value.ftCreationTime` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CField[FILETIME, FILETIME, FILETIME]`.
  """

  ftLastAccessTime: _CField[FILETIME, FILETIME, FILETIME]
  """
  Read `value.ftLastAccessTime` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CField[FILETIME, FILETIME, FILETIME]`.
  """

  ftLastWriteTime: _CField[FILETIME, FILETIME, FILETIME]
  """
  Read `value.ftLastWriteTime` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CField[FILETIME, FILETIME, FILETIME]`.
  """

  nFileSizeHigh: _CIntLikeField[DWORD]
  """
  Read `value.nFileSizeHigh` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  nFileSizeLow: _CIntLikeField[DWORD]
  """
  Read `value.nFileSizeLow` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  dwReserved0: _CIntLikeField[DWORD]
  """
  Read `value.dwReserved0` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  dwReserved1: _CIntLikeField[DWORD]
  """
  Read `value.dwReserved1` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CIntLikeField[DWORD]`.
  """

  cFileName: _CField[Array[WCHAR], str, str]
  """
  Read `value.cFileName` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CField[Array[WCHAR], str, str]`.
  """

  cAlternateFileName: _CField[Array[WCHAR], str, str]
  """
  Read `value.cAlternateFileName` on a `WIN32_FIND_DATAW` instance. The annotated type is `_CField[Array[WCHAR], str, str]`.
  """

class PSHORT:
  """
  Windows pointer to `SHORT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `SHORT` instance and keep it alive throughout the call.
  """

class PUSHORT:
  """
  Windows pointer to `USHORT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `USHORT` instance and keep it alive throughout the call.
  """

PWORD: PUSHORT
"""
Declared as `PWORD = PUSHORT`. Use the symbolic name because values can differ between platforms or releases.
"""

LPWORD: PUSHORT
"""
Declared as `LPWORD = PUSHORT`. Use the symbolic name because values can differ between platforms or releases.
"""

class PLONG:
  """
  Windows pointer to `LONG`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `LONG` instance and keep it alive throughout the call.
  """

LPLONG: PLONG
"""
Declared as `LPLONG = PLONG`. Use the symbolic name because values can differ between platforms or releases.
"""

PBOOL: PLONG
"""
Declared as `PBOOL = PLONG`. Use the symbolic name because values can differ between platforms or releases.
"""

LPBOOL: PLONG
"""
Declared as `LPBOOL = PLONG`. Use the symbolic name because values can differ between platforms or releases.
"""

class PULONG:
  """
  Windows pointer to `ULONG`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `ULONG` instance and keep it alive throughout the call.
  """

PDWORD: PULONG
"""
Declared as `PDWORD = PULONG`. Use the symbolic name because values can differ between platforms or releases.
"""

LPDWORD: PDWORD
"""
Declared as `LPDWORD = PDWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

LPCOLORREF: PDWORD
"""
Declared as `LPCOLORREF = PDWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

PLCID: PDWORD
"""
Declared as `PLCID = PDWORD`. Use the symbolic name because values can differ between platforms or releases.
"""

class PINT:
  """
  Windows pointer to `INT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `INT` instance and keep it alive throughout the call.
  """

LPINT: PINT
"""
Declared as `LPINT = PINT`. Use the symbolic name because values can differ between platforms or releases.
"""

class PUINT:
  """
  Windows pointer to `UINT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `UINT` instance and keep it alive throughout the call.
  """

LPUINT: PUINT
"""
Declared as `LPUINT = PUINT`. Use the symbolic name because values can differ between platforms or releases.
"""

class PFLOAT:
  """
  Windows pointer to `FLOAT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `FLOAT` instance and keep it alive throughout the call.
  """

class PLARGE_INTEGER:
  """
  Windows pointer to `LARGE_INTEGER`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `LARGE_INTEGER` instance and keep it alive throughout the call.
  """

class PULARGE_INTEGER:
  """
  Windows pointer to `ULARGE_INTEGER`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `ULARGE_INTEGER` instance and keep it alive throughout the call.
  """

class PBYTE:
  """
  Windows pointer to `BYTE`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `BYTE` instance and keep it alive throughout the call.
  """

LPBYTE: PBYTE
"""
Declared as `LPBYTE = PBYTE`. Use the symbolic name because values can differ between platforms or releases.
"""

PBOOLEAN: PBYTE
"""
Declared as `PBOOLEAN = PBYTE`. Use the symbolic name because values can differ between platforms or releases.
"""

class PCHAR:
  """
  Windows pointer to `CHAR`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `CHAR` instance and keep it alive throughout the call.
  """

  def from_param(self, value: Any, /) -> Self | _CArgObject:
    """
    Adapt an argument for a foreign function call. Raise a type error when the object cannot be converted to the expected C type.
    """
    ...

class PWCHAR:
  """
  Windows pointer to `WCHAR`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `WCHAR` instance and keep it alive throughout the call.
  """

  def from_param(self, value: Any, /) -> Self | _CArgObject:
    """
    Adapt an argument for a foreign function call. Raise a type error when the object cannot be converted to the expected C type.
    """
    ...

class PHANDLE:
  """
  Windows pointer to `HANDLE`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `HANDLE` instance and keep it alive throughout the call.
  """

LPHANDLE: PHANDLE
"""
Declared as `LPHANDLE = PHANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

PHKEY: PHANDLE
"""
Declared as `PHKEY = PHANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

LPHKL: PHANDLE
"""
Declared as `LPHKL = PHANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

LPSC_HANDLE: PHANDLE
"""
Declared as `LPSC_HANDLE = PHANDLE`. Use the symbolic name because values can differ between platforms or releases.
"""

class PFILETIME:
  """
  Windows pointer to `FILETIME`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `FILETIME` instance and keep it alive throughout the call.
  """

LPFILETIME: PFILETIME
"""
Declared as `LPFILETIME = PFILETIME`. Use the symbolic name because values can differ between platforms or releases.
"""

class PMSG:
  """
  Windows pointer to `MSG`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `MSG` instance and keep it alive throughout the call.
  """

LPMSG: PMSG
"""
Declared as `LPMSG = PMSG`. Use the symbolic name because values can differ between platforms or releases.
"""

class PPOINT:
  """
  Windows pointer to `POINT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `POINT` instance and keep it alive throughout the call.
  """

LPPOINT: PPOINT
"""
Declared as `LPPOINT = PPOINT`. Use the symbolic name because values can differ between platforms or releases.
"""

PPOINTL: PPOINT
"""
Declared as `PPOINTL = PPOINT`. Use the symbolic name because values can differ between platforms or releases.
"""

class PRECT:
  """
  Windows pointer to `RECT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `RECT` instance and keep it alive throughout the call.
  """

LPRECT: PRECT
"""
Declared as `LPRECT = PRECT`. Use the symbolic name because values can differ between platforms or releases.
"""

PRECTL: PRECT
"""
Declared as `PRECTL = PRECT`. Use the symbolic name because values can differ between platforms or releases.
"""

LPRECTL: PRECT
"""
Declared as `LPRECTL = PRECT`. Use the symbolic name because values can differ between platforms or releases.
"""

class PSIZE:
  """
  Windows pointer to `SIZE`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `SIZE` instance and keep it alive throughout the call.
  """

LPSIZE: PSIZE
"""
Declared as `LPSIZE = PSIZE`. Use the symbolic name because values can differ between platforms or releases.
"""

PSIZEL: PSIZE
"""
Declared as `PSIZEL = PSIZE`. Use the symbolic name because values can differ between platforms or releases.
"""

LPSIZEL: PSIZE
"""
Declared as `LPSIZEL = PSIZE`. Use the symbolic name because values can differ between platforms or releases.
"""

class PSMALL_RECT:
  """
  Windows pointer to `SMALL_RECT`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `SMALL_RECT` instance and keep it alive throughout the call.
  """

class PWIN32_FIND_DATAA:
  """
  Windows pointer to `WIN32_FIND_DATAA`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `WIN32_FIND_DATAA` instance and keep it alive throughout the call.
  """

LPWIN32_FIND_DATAA: PWIN32_FIND_DATAA
"""
Declared as `LPWIN32_FIND_DATAA = PWIN32_FIND_DATAA`. Use the symbolic name because values can differ between platforms or releases.
"""

class PWIN32_FIND_DATAW:
  """
  Windows pointer to `WIN32_FIND_DATAW`. When the caller owns the storage, pass `ctypes.byref(value)` for an existing `WIN32_FIND_DATAW` instance and keep it alive throughout the call.
  """

LPWIN32_FIND_DATAW: PWIN32_FIND_DATAW
"""
Declared as `LPWIN32_FIND_DATAW = PWIN32_FIND_DATAW`. Use the symbolic name because values can differ between platforms or releases.
"""
