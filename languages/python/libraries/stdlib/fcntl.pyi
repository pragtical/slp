"""
This module performs file control and I/O control on file descriptors. It is an interface to the fcntl() and ioctl() Unix routines. File descriptors can be obtained with the fileno() method of a file or socket object.
"""

FASYNC: int
"""
Reference `fcntl.FASYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'FASYNC')` on other platforms.
"""

FD_CLOEXEC: int
"""
Reference `fcntl.FD_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'FD_CLOEXEC')` on other platforms.
"""

F_DUPFD: int
"""
Reference `fcntl.F_DUPFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_DUPFD')` on other platforms.
"""

F_DUPFD_CLOEXEC: int
"""
Reference `fcntl.F_DUPFD_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_DUPFD_CLOEXEC')` on other platforms.
"""

F_GETFD: int
"""
Reference `fcntl.F_GETFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETFD')` on other platforms.
"""

F_GETFL: int
"""
Reference `fcntl.F_GETFL` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETFL')` on other platforms.
"""

F_GETLK: int
"""
Reference `fcntl.F_GETLK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETLK')` on other platforms.
"""

F_GETOWN: int
"""
Reference `fcntl.F_GETOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETOWN')` on other platforms.
"""

F_RDLCK: int
"""
Reference `fcntl.F_RDLCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_RDLCK')` on other platforms.
"""

F_SETFD: int
"""
Reference `fcntl.F_SETFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETFD')` on other platforms.
"""

F_SETFL: int
"""
Reference `fcntl.F_SETFL` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETFL')` on other platforms.
"""

F_SETLK: int
"""
Reference `fcntl.F_SETLK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETLK')` on other platforms.
"""

F_SETLKW: int
"""
Reference `fcntl.F_SETLKW` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETLKW')` on other platforms.
"""

F_SETOWN: int
"""
Reference `fcntl.F_SETOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETOWN')` on other platforms.
"""

F_UNLCK: int
"""
Reference `fcntl.F_UNLCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_UNLCK')` on other platforms.
"""

F_WRLCK: int
"""
Reference `fcntl.F_WRLCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_WRLCK')` on other platforms.
"""

F_GETLEASE: int
"""
Reference `fcntl.F_GETLEASE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETLEASE')` on other platforms.
"""

F_SETLEASE: int
"""
Reference `fcntl.F_SETLEASE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETLEASE')` on other platforms.
"""

F_FULLFSYNC: int
"""
Reference `fcntl.F_FULLFSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_FULLFSYNC')` on other platforms.
"""

F_NOCACHE: int
"""
Reference `fcntl.F_NOCACHE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_NOCACHE')` on other platforms.
"""

F_GETPATH: int
"""
Reference `fcntl.F_GETPATH` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETPATH')` on other platforms.
"""

F_SETLKW64: int
"""
Reference `fcntl.F_SETLKW64` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETLKW64')` on other platforms.
"""

F_SETSIG: int
"""
Reference `fcntl.F_SETSIG` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETSIG')` on other platforms.
"""

F_SHLCK: int
"""
Reference `fcntl.F_SHLCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SHLCK')` on other platforms.
"""

F_SETLK64: int
"""
Reference `fcntl.F_SETLK64` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETLK64')` on other platforms.
"""

F_GETSIG: int
"""
Reference `fcntl.F_GETSIG` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETSIG')` on other platforms.
"""

F_NOTIFY: int
"""
Reference `fcntl.F_NOTIFY` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_NOTIFY')` on other platforms.
"""

F_EXLCK: int
"""
Reference `fcntl.F_EXLCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_EXLCK')` on other platforms.
"""

F_GETLK64: int
"""
Reference `fcntl.F_GETLK64` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETLK64')` on other platforms.
"""

F_ADD_SEALS: int
"""
Reference `fcntl.F_ADD_SEALS` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_ADD_SEALS')` on other platforms.
"""

F_GET_SEALS: int
"""
Reference `fcntl.F_GET_SEALS` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GET_SEALS')` on other platforms.
"""

F_SEAL_GROW: int
"""
Reference `fcntl.F_SEAL_GROW` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SEAL_GROW')` on other platforms.
"""

F_SEAL_SEAL: int
"""
Reference `fcntl.F_SEAL_SEAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SEAL_SEAL')` on other platforms.
"""

F_SEAL_SHRINK: int
"""
Reference `fcntl.F_SEAL_SHRINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SEAL_SHRINK')` on other platforms.
"""

F_SEAL_WRITE: int
"""
Reference `fcntl.F_SEAL_WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SEAL_WRITE')` on other platforms.
"""

F_OFD_GETLK: int
"""
Declared as `F_OFD_GETLK = 92`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OFD_SETLK: int
"""
Declared as `F_OFD_SETLK = 90`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OFD_SETLKW: int
"""
Declared as `F_OFD_SETLKW = 91`. Use the symbolic name because values can differ between platforms or releases.
"""

F_GETPIPE_SZ: int
"""
Reference `fcntl.F_GETPIPE_SZ` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETPIPE_SZ')` on other platforms.
"""

F_SETPIPE_SZ: int
"""
Reference `fcntl.F_SETPIPE_SZ` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETPIPE_SZ')` on other platforms.
"""

DN_ACCESS: int
"""
Reference `fcntl.DN_ACCESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_ACCESS')` on other platforms.
"""

DN_ATTRIB: int
"""
Reference `fcntl.DN_ATTRIB` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_ATTRIB')` on other platforms.
"""

DN_CREATE: int
"""
Reference `fcntl.DN_CREATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_CREATE')` on other platforms.
"""

DN_DELETE: int
"""
Reference `fcntl.DN_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_DELETE')` on other platforms.
"""

DN_MODIFY: int
"""
Reference `fcntl.DN_MODIFY` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_MODIFY')` on other platforms.
"""

DN_MULTISHOT: int
"""
Reference `fcntl.DN_MULTISHOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_MULTISHOT')` on other platforms.
"""

DN_RENAME: int
"""
Reference `fcntl.DN_RENAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'DN_RENAME')` on other platforms.
"""

LOCK_EX: int
"""
Acquire an exclusive lock.
"""

LOCK_NB: int
"""
Bitwise OR with any of the other three `LOCK_*` constants to make the request non-blocking.
"""

LOCK_SH: int
"""
Acquire a shared lock.
"""

LOCK_UN: int
"""
Release an existing lock.
"""

LOCK_MAND: int
"""
Reference `fcntl.LOCK_MAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'LOCK_MAND')` on other platforms.
"""

LOCK_READ: int
"""
Reference `fcntl.LOCK_READ` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'LOCK_READ')` on other platforms.
"""

LOCK_RW: int
"""
Reference `fcntl.LOCK_RW` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'LOCK_RW')` on other platforms.
"""

LOCK_WRITE: int
"""
Reference `fcntl.LOCK_WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'LOCK_WRITE')` on other platforms.
"""

I_ATMARK: int
"""
Reference `fcntl.I_ATMARK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_ATMARK')` on other platforms.
"""

I_CANPUT: int
"""
Reference `fcntl.I_CANPUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_CANPUT')` on other platforms.
"""

I_CKBAND: int
"""
Reference `fcntl.I_CKBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_CKBAND')` on other platforms.
"""

I_FDINSERT: int
"""
Reference `fcntl.I_FDINSERT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_FDINSERT')` on other platforms.
"""

I_FIND: int
"""
Reference `fcntl.I_FIND` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_FIND')` on other platforms.
"""

I_FLUSH: int
"""
Reference `fcntl.I_FLUSH` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_FLUSH')` on other platforms.
"""

I_FLUSHBAND: int
"""
Reference `fcntl.I_FLUSHBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_FLUSHBAND')` on other platforms.
"""

I_GETBAND: int
"""
Reference `fcntl.I_GETBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_GETBAND')` on other platforms.
"""

I_GETCLTIME: int
"""
Reference `fcntl.I_GETCLTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_GETCLTIME')` on other platforms.
"""

I_GETSIG: int
"""
Reference `fcntl.I_GETSIG` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_GETSIG')` on other platforms.
"""

I_GRDOPT: int
"""
Reference `fcntl.I_GRDOPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_GRDOPT')` on other platforms.
"""

I_GWROPT: int
"""
Reference `fcntl.I_GWROPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_GWROPT')` on other platforms.
"""

I_LINK: int
"""
Reference `fcntl.I_LINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_LINK')` on other platforms.
"""

I_LIST: int
"""
Reference `fcntl.I_LIST` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_LIST')` on other platforms.
"""

I_LOOK: int
"""
Reference `fcntl.I_LOOK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_LOOK')` on other platforms.
"""

I_NREAD: int
"""
Reference `fcntl.I_NREAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_NREAD')` on other platforms.
"""

I_PEEK: int
"""
Reference `fcntl.I_PEEK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_PEEK')` on other platforms.
"""

I_PLINK: int
"""
Reference `fcntl.I_PLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_PLINK')` on other platforms.
"""

I_POP: int
"""
Reference `fcntl.I_POP` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_POP')` on other platforms.
"""

I_PUNLINK: int
"""
Reference `fcntl.I_PUNLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_PUNLINK')` on other platforms.
"""

I_PUSH: int
"""
Reference `fcntl.I_PUSH` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_PUSH')` on other platforms.
"""

I_RECVFD: int
"""
Reference `fcntl.I_RECVFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_RECVFD')` on other platforms.
"""

I_SENDFD: int
"""
Reference `fcntl.I_SENDFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_SENDFD')` on other platforms.
"""

I_SETCLTIME: int
"""
Reference `fcntl.I_SETCLTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_SETCLTIME')` on other platforms.
"""

I_SETSIG: int
"""
Reference `fcntl.I_SETSIG` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_SETSIG')` on other platforms.
"""

I_SRDOPT: int
"""
Reference `fcntl.I_SRDOPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_SRDOPT')` on other platforms.
"""

I_STR: int
"""
Reference `fcntl.I_STR` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_STR')` on other platforms.
"""

I_SWROPT: int
"""
Reference `fcntl.I_SWROPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_SWROPT')` on other platforms.
"""

I_UNLINK: int
"""
Reference `fcntl.I_UNLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'I_UNLINK')` on other platforms.
"""

FICLONE: int
"""
Reference `fcntl.FICLONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'FICLONE')` on other platforms.
"""

FICLONERANGE: int
"""
Reference `fcntl.FICLONERANGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'FICLONERANGE')` on other platforms.
"""

F_OWNER_TID: int
"""
Declared as `F_OWNER_TID = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OWNER_PID: int
"""
Declared as `F_OWNER_PID = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OWNER_PGRP: int
"""
Declared as `F_OWNER_PGRP = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

F_SETOWN_EX: int
"""
Declared as `F_SETOWN_EX = 15`. Use the symbolic name because values can differ between platforms or releases.
"""

F_GETOWN_EX: int
"""
Declared as `F_GETOWN_EX = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

F_SEAL_FUTURE_WRITE: int
"""
Declared as `F_SEAL_FUTURE_WRITE = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

F_GET_RW_HINT: int
"""
Declared as `F_GET_RW_HINT = 1035`. Use the symbolic name because values can differ between platforms or releases.
"""

F_SET_RW_HINT: int
"""
Declared as `F_SET_RW_HINT = 1036`. Use the symbolic name because values can differ between platforms or releases.
"""

F_GET_FILE_RW_HINT: int
"""
Declared as `F_GET_FILE_RW_HINT = 1037`. Use the symbolic name because values can differ between platforms or releases.
"""

F_SET_FILE_RW_HINT: int
"""
Declared as `F_SET_FILE_RW_HINT = 1038`. Use the symbolic name because values can differ between platforms or releases.
"""

RWH_WRITE_LIFE_NOT_SET: int
"""
Declared as `RWH_WRITE_LIFE_NOT_SET = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

RWH_WRITE_LIFE_NONE: int
"""
Declared as `RWH_WRITE_LIFE_NONE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

RWH_WRITE_LIFE_SHORT: int
"""
Declared as `RWH_WRITE_LIFE_SHORT = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

RWH_WRITE_LIFE_MEDIUM: int
"""
Declared as `RWH_WRITE_LIFE_MEDIUM = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

RWH_WRITE_LIFE_LONG: int
"""
Declared as `RWH_WRITE_LIFE_LONG = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

RWH_WRITE_LIFE_EXTREME: int
"""
Declared as `RWH_WRITE_LIFE_EXTREME = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OFD_SETLK: int
"""
Declared as `F_OFD_SETLK = 90`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OFD_SETLKW: int
"""
Declared as `F_OFD_SETLKW = 91`. Use the symbolic name because values can differ between platforms or releases.
"""

F_OFD_GETLK: int
"""
Declared as `F_OFD_GETLK = 92`. Use the symbolic name because values can differ between platforms or releases.
"""

F_GETNOSIGPIPE: int
"""
Reference `fcntl.F_GETNOSIGPIPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_GETNOSIGPIPE')` on other platforms.
"""

F_SETNOSIGPIPE: int
"""
Reference `fcntl.F_SETNOSIGPIPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_SETNOSIGPIPE')` on other platforms.
"""

F_RDAHEAD: int
"""
Reference `fcntl.F_RDAHEAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(fcntl, 'F_RDAHEAD')` on other platforms.
"""

def fcntl(fd: FileDescriptorLike, cmd: int, arg: int=0, /) -> int:
  """
  Perform the operation cmd on file descriptor fd.
  """
  ...

def fcntl(fd: FileDescriptorLike, cmd: int, arg: str | ReadOnlyBuffer, /) -> bytes:
  """
  Perform the operation cmd on file descriptor fd.
  """
  ...

def ioctl(fd: FileDescriptorLike, request: int, arg: int=0, mutate_flag: bool=True, /) -> int:
  """
  Perform the operation request on file descriptor fd.
  """
  ...

def ioctl(fd: FileDescriptorLike, request: int, arg: bytes, mutate_flag: bool=True, /) -> bytes:
  """
  Perform the operation request on file descriptor fd.
  """
  ...

def ioctl(fd: FileDescriptorLike, request: int, arg: WriteableBuffer, mutate_flag: Literal[False], /) -> bytes:
  """
  Perform the operation request on file descriptor fd.
  """
  ...

def ioctl(fd: FileDescriptorLike, request: int, arg: Buffer, mutate_flag: bool=True, /) -> Any:
  """
  Perform the operation request on file descriptor fd.
  """
  ...

def flock(fd: FileDescriptorLike, operation: int, /) -> None:
  """
  Perform the lock operation on file descriptor fd.
  """
  ...

def lockf(fd: FileDescriptorLike, cmd: int, len: int=0, start: int=0, whence: int=0, /) -> Any:
  """
  A wrapper around the fcntl() locking calls.
  """
  ...
