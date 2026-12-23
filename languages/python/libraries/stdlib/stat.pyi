"""
Import `stat` to access `FILE_ATTRIBUTE_ARCHIVE`, `FILE_ATTRIBUTE_COMPRESSED`, `FILE_ATTRIBUTE_DEVICE`, `FILE_ATTRIBUTE_DIRECTORY`.
"""

FILE_ATTRIBUTE_ARCHIVE: int
"""
Declared as `FILE_ATTRIBUTE_ARCHIVE = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_COMPRESSED: int
"""
Declared as `FILE_ATTRIBUTE_COMPRESSED = 2048`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_DEVICE: int
"""
Declared as `FILE_ATTRIBUTE_DEVICE = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_DIRECTORY: int
"""
Declared as `FILE_ATTRIBUTE_DIRECTORY = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_ENCRYPTED: int
"""
Declared as `FILE_ATTRIBUTE_ENCRYPTED = 16384`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_HIDDEN: int
"""
Declared as `FILE_ATTRIBUTE_HIDDEN = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_INTEGRITY_STREAM: int
"""
Declared as `FILE_ATTRIBUTE_INTEGRITY_STREAM = 32768`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_NORMAL: int
"""
Declared as `FILE_ATTRIBUTE_NORMAL = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_NOT_CONTENT_INDEXED: int
"""
Declared as `FILE_ATTRIBUTE_NOT_CONTENT_INDEXED = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_NO_SCRUB_DATA: int
"""
Declared as `FILE_ATTRIBUTE_NO_SCRUB_DATA = 131072`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_OFFLINE: int
"""
Declared as `FILE_ATTRIBUTE_OFFLINE = 4096`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_READONLY: int
"""
Declared as `FILE_ATTRIBUTE_READONLY = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_REPARSE_POINT: int
"""
Declared as `FILE_ATTRIBUTE_REPARSE_POINT = 1024`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_SPARSE_FILE: int
"""
Declared as `FILE_ATTRIBUTE_SPARSE_FILE = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_SYSTEM: int
"""
Declared as `FILE_ATTRIBUTE_SYSTEM = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_TEMPORARY: int
"""
Declared as `FILE_ATTRIBUTE_TEMPORARY = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

FILE_ATTRIBUTE_VIRTUAL: int
"""
Declared as `FILE_ATTRIBUTE_VIRTUAL = 65536`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_RESTRICTED: Any
"""
Declared as `SF_RESTRICTED = 0x00080000`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_COMPRESSED: Any
"""
Declared as `STATX_ATTR_COMPRESSED = 0x00000004`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_IMMUTABLE: Any
"""
Declared as `STATX_ATTR_IMMUTABLE = 0x00000010`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_APPEND: Any
"""
Declared as `STATX_ATTR_APPEND = 0x00000020`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_NODUMP: Any
"""
Declared as `STATX_ATTR_NODUMP = 0x00000040`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_ENCRYPTED: Any
"""
Declared as `STATX_ATTR_ENCRYPTED = 0x00000800`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_AUTOMOUNT: Any
"""
Declared as `STATX_ATTR_AUTOMOUNT = 0x00001000`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_MOUNT_ROOT: Any
"""
Declared as `STATX_ATTR_MOUNT_ROOT = 0x00002000`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_VERITY: Any
"""
Declared as `STATX_ATTR_VERITY = 0x00100000`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_DAX: Any
"""
Declared as `STATX_ATTR_DAX = 0x00200000`. Use the symbolic name because values can differ between platforms or releases.
"""

STATX_ATTR_WRITE_ATOMIC: Any
"""
Declared as `STATX_ATTR_WRITE_ATOMIC = 0x00400000`. Use the symbolic name because values can differ between platforms or releases.
"""

S_ENFMT: int
"""
Declared as `S_ENFMT = 1024`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IEXEC: int
"""
Declared as `S_IEXEC = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFBLK: int
"""
Declared as `S_IFBLK = 24576`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFCHR: int
"""
Declared as `S_IFCHR = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFDIR: int
"""
Declared as `S_IFDIR = 16384`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFDOOR: int
"""
Reference `stat.S_IFDOOR` by name instead of assuming a particular numeric value. Check availability with `hasattr(stat, 'S_IFDOOR')` on other platforms.
"""

S_IFIFO: int
"""
Declared as `S_IFIFO = 4096`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFLNK: int
"""
Declared as `S_IFLNK = 40960`. Use the symbolic name because values can differ between platforms or releases.
"""

def S_IFMT(mode: int, /) -> int:
  """
  Return the portion of the file's mode that describes the file type (used by the
  """
  ...

S_IFPORT: int
"""
Reference `stat.S_IFPORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(stat, 'S_IFPORT')` on other platforms.
"""

S_IFREG: int
"""
Declared as `S_IFREG = 32768`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFSOCK: int
"""
Declared as `S_IFSOCK = 49152`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IFWHT: int
"""
Reference `stat.S_IFWHT` by name instead of assuming a particular numeric value. Check availability with `hasattr(stat, 'S_IFWHT')` on other platforms.
"""

def S_IMODE(mode: int, /) -> int:
  """
  Return the portion of the file's mode that can be set by
  """
  ...

S_IREAD: int
"""
Declared as `S_IREAD = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IRGRP: int
"""
Declared as `S_IRGRP = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IROTH: int
"""
Declared as `S_IROTH = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IRUSR: int
"""
Declared as `S_IRUSR = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IRWXG: int
"""
Declared as `S_IRWXG = 56`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IRWXO: int
"""
Declared as `S_IRWXO = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IRWXU: int
"""
Declared as `S_IRWXU = 448`. Use the symbolic name because values can differ between platforms or releases.
"""

def S_ISBLK(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a block special device file.
  """
  ...

def S_ISCHR(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a character special device file.
  """
  ...

def S_ISDIR(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a directory.
  """
  ...

def S_ISDOOR(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a door.
  """
  ...

def S_ISFIFO(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a FIFO (named pipe).
  """
  ...

S_ISGID: int
"""
Declared as `S_ISGID = 1024`. Use the symbolic name because values can differ between platforms or releases.
"""

def S_ISLNK(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a symbolic link.
  """
  ...

def S_ISPORT(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from an event port.
  """
  ...

def S_ISREG(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a regular file.
  """
  ...

def S_ISSOCK(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a socket.
  """
  ...

S_ISUID: int
"""
Declared as `S_ISUID = 2048`. Use the symbolic name because values can differ between platforms or releases.
"""

S_ISVTX: int
"""
Declared as `S_ISVTX = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

def S_ISWHT(mode: int, /) -> bool:
  """
  Return non-zero if the mode is from a whiteout.
  """
  ...

S_IWGRP: int
"""
Declared as `S_IWGRP = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IWOTH: int
"""
Declared as `S_IWOTH = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IWRITE: int
"""
Declared as `S_IWRITE = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IWUSR: int
"""
Declared as `S_IWUSR = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IXGRP: int
"""
Declared as `S_IXGRP = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IXOTH: int
"""
Declared as `S_IXOTH = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

S_IXUSR: int
"""
Declared as `S_IXUSR = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_APPEND: Any
"""
Declared as `SF_APPEND = 0x00040000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_ARCHIVED: Any
"""
Declared as `SF_ARCHIVED = 0x00010000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_IMMUTABLE: Any
"""
Declared as `SF_IMMUTABLE = 0x00020000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_NOUNLINK: Any
"""
Declared as `SF_NOUNLINK = 0x00100000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_SNAPSHOT: Any
"""
Declared as `SF_SNAPSHOT = 0x00200000`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_ATIME: int
"""
Declared as `ST_ATIME = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_CTIME: int
"""
Declared as `ST_CTIME = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_DEV: int
"""
Declared as `ST_DEV = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_GID: int
"""
Declared as `ST_GID = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_INO: int
"""
Declared as `ST_INO = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_MODE: int
"""
Declared as `ST_MODE = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_MTIME: int
"""
Declared as `ST_MTIME = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_NLINK: int
"""
Declared as `ST_NLINK = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_SIZE: int
"""
Declared as `ST_SIZE = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_UID: int
"""
Declared as `ST_UID = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_APPEND: Any
"""
Declared as `UF_APPEND = 0x00000004`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_COMPRESSED: Any
"""
Declared as `UF_COMPRESSED = 0x00000020`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_HIDDEN: Any
"""
Declared as `UF_HIDDEN = 0x00008000`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_IMMUTABLE: Any
"""
Declared as `UF_IMMUTABLE = 0x00000002`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_NODUMP: Any
"""
Declared as `UF_NODUMP = 0x00000001`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_NOUNLINK: Any
"""
Declared as `UF_NOUNLINK = 0x00000010`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_OPAQUE: Any
"""
Declared as `UF_OPAQUE = 0x00000008`. Use the symbolic name because values can differ between platforms or releases.
"""

def filemode(mode: int, /) -> str:
  """
  Convert a file's mode to a string of the form '-rwxrwxrwx'.
  """
  ...

IO_REPARSE_TAG_APPEXECLINK: Any
"""
Declared as `IO_REPARSE_TAG_APPEXECLINK = 0x8000001B`. Use the symbolic name because values can differ between platforms or releases.
"""

IO_REPARSE_TAG_MOUNT_POINT: Any
"""
Declared as `IO_REPARSE_TAG_MOUNT_POINT = 0xA0000003`. Use the symbolic name because values can differ between platforms or releases.
"""

IO_REPARSE_TAG_SYMLINK: Any
"""
Declared as `IO_REPARSE_TAG_SYMLINK = 0xA000000C`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_DATALESS: Any
"""
Declared as `SF_DATALESS = 0x40000000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_FIRMLINK: Any
"""
Declared as `SF_FIRMLINK = 0x00800000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_SETTABLE: int
"""
All super-user changeable flags
"""

UF_DATAVAULT: Any
"""
Declared as `UF_DATAVAULT = 0x00000080`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_SETTABLE: Any
"""
Declared as `UF_SETTABLE = 0x0000FFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

UF_TRACKED: Any
"""
Declared as `UF_TRACKED = 0x00000040`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_SUPPORTED: Any
"""
Declared as `SF_SUPPORTED = 0x9F0000`. Use the symbolic name because values can differ between platforms or releases.
"""

SF_SYNTHETIC: Any
"""
Declared as `SF_SYNTHETIC = 0xC0000000`. Use the symbolic name because values can differ between platforms or releases.
"""
