"""
Useful routines from the MS VC++ runtime.
"""

CRT_ASSEMBLY_VERSION: str
"""
The CRT Assembly version, from the `crtassem.h` header file.
"""

LK_UNLCK: int
"""
Declared as `LK_UNLCK = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

LK_LOCK: int
"""
Declared as `LK_LOCK = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

LK_NBLCK: int
"""
Declared as `LK_NBLCK = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

LK_RLCK: int
"""
Declared as `LK_RLCK = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

LK_NBRLCK: int
"""
Declared as `LK_NBRLCK = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SEM_FAILCRITICALERRORS: Any
"""
Declared as `SEM_FAILCRITICALERRORS = 0x0001`. Use the symbolic name because values can differ between platforms or releases.
"""

SEM_NOALIGNMENTFAULTEXCEPT: Any
"""
Declared as `SEM_NOALIGNMENTFAULTEXCEPT = 0x0004`. Use the symbolic name because values can differ between platforms or releases.
"""

SEM_NOGPFAULTERRORBOX: Any
"""
Declared as `SEM_NOGPFAULTERRORBOX = 0x0002`. Use the symbolic name because values can differ between platforms or releases.
"""

SEM_NOOPENFILEERRORBOX: Any
"""
Declared as `SEM_NOOPENFILEERRORBOX = 0x8000`. Use the symbolic name because values can differ between platforms or releases.
"""

def locking(fd: int, mode: int, nbytes: int, /) -> None:
  """
  Lock part of a file based on file descriptor *fd* from the C runtime. Raises
  """
  ...

def setmode(fd: int, mode: int, /) -> int:
  """
  Set the line-end translation mode for the file descriptor *fd*. To set it to text mode, *flags* should be `os.O_TEXT`; for binary, it should be
  """
  ...

def open_osfhandle(handle: int, flags: int, /) -> int:
  """
  Create a C runtime file descriptor from the file handle *handle*. The *flags* parameter should be a bitwise OR of `os.O_APPEND`,
  """
  ...

def get_osfhandle(fd: int, /) -> int:
  """
  Return the file handle for the file descriptor *fd*. Raises `OSError` if *fd* is not recognized.
  """
  ...

def kbhit() -> bool:
  """
  Returns a nonzero value if a keypress is waiting to be read. Otherwise, return 0.
  """
  ...

def getch() -> bytes:
  """
  Read a keypress and return the resulting character as a byte string. Nothing is echoed to the console. This call will block if a keypress is not already available, but will not wait for `Enter` to be pressed. If the pressed key was a special function key, this will return `'\\000'` or `'\\xe0'`; the next call will return the keycode. The `Control-C` keypress cannot be read with this function.
  """
  ...

def getwch() -> str:
  """
  Wide char variant of `getch`, returning a Unicode value.
  """
  ...

def getche() -> bytes:
  """
  Similar to `getch`, but the keypress will be echoed if it represents a printable character.
  """
  ...

def getwche() -> str:
  """
  Wide char variant of `getche`, returning a Unicode value.
  """
  ...

def putch(char: bytes | bytearray, /) -> None:
  """
  Print the byte string *char* to the console without buffering.
  """
  ...

def putwch(unicode_char: str, /) -> None:
  """
  Wide char variant of `putch`, accepting a Unicode value.
  """
  ...

def ungetch(char: bytes | bytearray, /) -> None:
  """
  Cause the byte string *char* to be "pushed back" into the console buffer; it will be the next character read by `getch` or `getche`.
  """
  ...

def ungetwch(unicode_char: str, /) -> None:
  """
  Wide char variant of `ungetch`, accepting a Unicode value.
  """
  ...

def heapmin() -> None:
  """
  Force the `malloc` heap to clean itself up and return unused blocks to the operating system. On failure, this raises `OSError`.
  """
  ...

def SetErrorMode(mode: int, /) -> int:
  """
  Set error mode for `msvcrt`.
  """
  ...

def GetErrorMode() -> int:
  """
  Read error mode from `msvcrt`.
  """
  ...
