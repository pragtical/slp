"""
Memory-mapped file support.
"""

ACCESS_DEFAULT: int
"""
Declared as `ACCESS_DEFAULT = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

ACCESS_READ: int
"""
Declared as `ACCESS_READ = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

ACCESS_WRITE: int
"""
Declared as `ACCESS_WRITE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

ACCESS_COPY: int
"""
Declared as `ACCESS_COPY = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

ALLOCATIONGRANULARITY: int
"""
Reference `mmap.ALLOCATIONGRANULARITY` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'ALLOCATIONGRANULARITY')` on other platforms.
"""

MAP_DENYWRITE: int
"""
Reference `mmap.MAP_DENYWRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_DENYWRITE')` on other platforms.
"""

MAP_EXECUTABLE: int
"""
Reference `mmap.MAP_EXECUTABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_EXECUTABLE')` on other platforms.
"""

MAP_POPULATE: int
"""
Reference `mmap.MAP_POPULATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_POPULATE')` on other platforms.
"""

MAP_STACK: int
"""
Reference `mmap.MAP_STACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_STACK')` on other platforms.
"""

MAP_ANON: int
"""
Reference `mmap.MAP_ANON` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_ANON')` on other platforms.
"""

MAP_ANONYMOUS: int
"""
Reference `mmap.MAP_ANONYMOUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_ANONYMOUS')` on other platforms.
"""

MAP_PRIVATE: int
"""
Reference `mmap.MAP_PRIVATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_PRIVATE')` on other platforms.
"""

MAP_SHARED: int
"""
Reference `mmap.MAP_SHARED` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_SHARED')` on other platforms.
"""

PROT_EXEC: int
"""
Reference `mmap.PROT_EXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'PROT_EXEC')` on other platforms.
"""

PROT_READ: int
"""
Memory protection flags accepted by the *prot* argument of `mmap`.
"""

PROT_WRITE: int
"""
Reference `mmap.PROT_WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'PROT_WRITE')` on other platforms.
"""

MS_ASYNC: int
"""
Reference `mmap.MS_ASYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MS_ASYNC')` on other platforms.
"""

MS_INVALIDATE: int
"""
Reference `mmap.MS_INVALIDATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MS_INVALIDATE')` on other platforms.
"""

MS_SYNC: int
"""
Reference `mmap.MS_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MS_SYNC')` on other platforms.
"""

PAGESIZE: int
"""
Reference `mmap.PAGESIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'PAGESIZE')` on other platforms.
"""

class mmap:
  """
  Windows: mmap(fileno, length[, tagname[, access[, offset]]])
  """

  def close(self) -> None:
    """
    Closes the mmap. Subsequent calls to other methods of the object will result in a ValueError exception being raised. This will not close the open file.
    """
    ...

  def flush(self, offset: int=0, size: int=..., /, *, flags: int=0) -> None:
    """
    Flushes changes made to the in-memory copy of a file back to disk. Without use of this call there is no guarantee that changes are written back before the object is destroyed.  If *offset* and *size* are specified, only changes to the given range of bytes will be flushed to disk; otherwise, the whole extent of the mapping is flushed.  *offset* must be a multiple of the
    """
    ...

  def flush(self, offset: int=0, size: int=..., /) -> None:
    """
    Flushes changes made to the in-memory copy of a file back to disk. Without use of this call there is no guarantee that changes are written back before the object is destroyed.  If *offset* and *size* are specified, only changes to the given range of bytes will be flushed to disk; otherwise, the whole extent of the mapping is flushed.  *offset* must be a multiple of the
    """
    ...

  def move(self, dest: int, src: int, count: int, /) -> None:
    """
    Copy the *count* bytes starting at offset *src* to the destination index *dest*.  If the mmap was created with `ACCESS_READ`, then calls to move will raise a `TypeError` exception.
    """
    ...

  def read_byte(self) -> int:
    """
    Returns a byte at the current file position as an integer, and advances the file position by 1.
    """
    ...

  def readline(self) -> bytes:
    """
    Returns a single line, starting at the current file position and up to the next newline. The file position is updated to point after the bytes that were returned.
    """
    ...

  def resize(self, newsize: int, /) -> None:
    """
    Resizes the map and the underlying file, if any.
    """
    ...

  def seek(self, pos: int, whence: Literal[0, 1, 2, 3, 4]=os.SEEK_SET, /) -> None:
    """
    Set the file's current position.  *whence* argument is optional and defaults to `os.SEEK_SET` or `0` (absolute file positioning); other values are `os.SEEK_CUR` or `1` (seek relative to the current position) and `os.SEEK_END` or `2` (seek relative to the file's end).
    """
    ...

  def seek(self, pos: int, whence: Literal[0, 1, 2]=os.SEEK_SET, /) -> None:
    """
    Set the file's current position.  *whence* argument is optional and defaults to `os.SEEK_SET` or `0` (absolute file positioning); other values are `os.SEEK_CUR` or `1` (seek relative to the current position) and `os.SEEK_END` or `2` (seek relative to the file's end).
    """
    ...

  def size(self) -> int:
    """
    Return the length of the file, which can be larger than the size of the memory-mapped area.
    """
    ...

  def tell(self) -> int:
    """
    Returns the current position of the file pointer.
    """
    ...

  def write_byte(self, byte: int, /) -> None:
    """
    Write the integer *byte* into memory at the current position of the file pointer; the file position is advanced by `1`. If the mmap was created with `ACCESS_READ`, then writing to it will raise a `TypeError` exception.
    """
    ...

  closed: bool
  """
  `True` if the file is closed.
  """

  def madvise(self, option: int, start: int=0, length: int | None=None, /) -> None:
    """
    Send advice *option* to the kernel about the memory region beginning at *start* and extending *length* bytes.  *option* must be one of the
    """
    ...

  def madvise(self, option: int, start: int=0, length: int=..., /) -> None:
    """
    Send advice *option* to the kernel about the memory region beginning at *start* and extending *length* bytes.  *option* must be one of the
    """
    ...

  def find(self, view: ReadableBuffer, start: int | None=None, end: int | None=None, /) -> int:
    """
    Returns the lowest index in the object where the subsequence *sub* is found, such that *sub* is contained in the range [*start*, *end*]. Optional arguments *start* and *end* are interpreted as in slice notation. Returns `-1` on failure.
    """
    ...

  def rfind(self, view: ReadableBuffer, start: int | None=None, end: int | None=None, /) -> int:
    """
    Returns the highest index in the object where the subsequence *sub* is found, such that *sub* is contained in the range [*start*, *end*]. Optional arguments *start* and *end* are interpreted as in slice notation. Returns `-1` on failure.
    """
    ...

  def find(self, view: ReadableBuffer, start: int=..., end: int=..., /) -> int:
    """
    Returns the lowest index in the object where the subsequence *sub* is found, such that *sub* is contained in the range [*start*, *end*]. Optional arguments *start* and *end* are interpreted as in slice notation. Returns `-1` on failure.
    """
    ...

  def rfind(self, view: ReadableBuffer, start: int=..., end: int=..., /) -> int:
    """
    Returns the highest index in the object where the subsequence *sub* is found, such that *sub* is contained in the range [*start*, *end*]. Optional arguments *start* and *end* are interpreted as in slice notation. Returns `-1` on failure.
    """
    ...

  def read(self, n: int | None=None, /) -> bytes:
    """
    Return a `bytes` containing up to *n* bytes starting from the current file position. If the argument is omitted, `None` or negative, return all bytes from the current file position to the end of the mapping. The file position is updated to point after the bytes that were returned.
    """
    ...

  def write(self, bytes: ReadableBuffer, /) -> int:
    """
    Write the bytes in *bytes* into memory at the current position of the file pointer and return the number of bytes written (never less than `len(bytes)`, since if the write fails, a `ValueError` will be raised).  The file position is updated to point after the bytes that were written.  If the mmap was created with `ACCESS_READ`, then writing to it will raise a `TypeError` exception.
    """
    ...

  def set_name(self, name: str, /) -> None:
    """
    Set name for `mmap`.
    """
    ...

  def seekable(self) -> Literal[True]:
    """
    Return whether the file supports seeking, and the return value is always `True`.
    """
    ...

MADV_NORMAL: int
"""
Reference `mmap.MADV_NORMAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_NORMAL')` on other platforms.
"""

MADV_RANDOM: int
"""
Reference `mmap.MADV_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_RANDOM')` on other platforms.
"""

MADV_SEQUENTIAL: int
"""
Reference `mmap.MADV_SEQUENTIAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_SEQUENTIAL')` on other platforms.
"""

MADV_WILLNEED: int
"""
Reference `mmap.MADV_WILLNEED` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_WILLNEED')` on other platforms.
"""

MADV_DONTNEED: int
"""
Reference `mmap.MADV_DONTNEED` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_DONTNEED')` on other platforms.
"""

MADV_FREE: int
"""
Reference `mmap.MADV_FREE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_FREE')` on other platforms.
"""

MADV_REMOVE: int
"""
Reference `mmap.MADV_REMOVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_REMOVE')` on other platforms.
"""

MADV_DONTFORK: int
"""
Reference `mmap.MADV_DONTFORK` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_DONTFORK')` on other platforms.
"""

MADV_DOFORK: int
"""
Reference `mmap.MADV_DOFORK` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_DOFORK')` on other platforms.
"""

MADV_HWPOISON: int
"""
Reference `mmap.MADV_HWPOISON` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_HWPOISON')` on other platforms.
"""

MADV_MERGEABLE: int
"""
Reference `mmap.MADV_MERGEABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_MERGEABLE')` on other platforms.
"""

MADV_UNMERGEABLE: int
"""
Reference `mmap.MADV_UNMERGEABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_UNMERGEABLE')` on other platforms.
"""

MADV_HUGEPAGE: int
"""
Reference `mmap.MADV_HUGEPAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_HUGEPAGE')` on other platforms.
"""

MADV_NOHUGEPAGE: int
"""
Reference `mmap.MADV_NOHUGEPAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_NOHUGEPAGE')` on other platforms.
"""

MADV_DONTDUMP: int
"""
Reference `mmap.MADV_DONTDUMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_DONTDUMP')` on other platforms.
"""

MADV_DODUMP: int
"""
Reference `mmap.MADV_DODUMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_DODUMP')` on other platforms.
"""

MADV_NOSYNC: int
"""
Reference `mmap.MADV_NOSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_NOSYNC')` on other platforms.
"""

MADV_AUTOSYNC: int
"""
Reference `mmap.MADV_AUTOSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_AUTOSYNC')` on other platforms.
"""

MADV_NOCORE: int
"""
Reference `mmap.MADV_NOCORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_NOCORE')` on other platforms.
"""

MADV_CORE: int
"""
Reference `mmap.MADV_CORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_CORE')` on other platforms.
"""

MADV_PROTECT: int
"""
Reference `mmap.MADV_PROTECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_PROTECT')` on other platforms.
"""

MADV_FREE_REUSABLE: int
"""
Reference `mmap.MADV_FREE_REUSABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_FREE_REUSABLE')` on other platforms.
"""

MADV_FREE_REUSE: int
"""
Reference `mmap.MADV_FREE_REUSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MADV_FREE_REUSE')` on other platforms.
"""

MAP_32BIT: int
"""
Reference `mmap.MAP_32BIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(mmap, 'MAP_32BIT')` on other platforms.
"""

MAP_NORESERVE: int
"""
Declared as `MAP_NORESERVE = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_NOEXTEND: int
"""
Declared as `MAP_NOEXTEND = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_HASSEMAPHORE: int
"""
Declared as `MAP_HASSEMAPHORE = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_NOCACHE: int
"""
Declared as `MAP_NOCACHE = 1024`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_JIT: int
"""
Declared as `MAP_JIT = 2048`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_RESILIENT_CODESIGN: int
"""
Declared as `MAP_RESILIENT_CODESIGN = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_RESILIENT_MEDIA: int
"""
Declared as `MAP_RESILIENT_MEDIA = 16384`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_TRANSLATED_ALLOW_EXECUTE: int
"""
Declared as `MAP_TRANSLATED_ALLOW_EXECUTE = 131072`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_UNIX03: int
"""
Declared as `MAP_UNIX03 = 262144`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_TPRO: int
"""
Declared as `MAP_TPRO = 524288`. Use the symbolic name because values can differ between platforms or releases.
"""

MAP_NORESERVE: int
"""
Declared as `MAP_NORESERVE = 16384`. Use the symbolic name because values can differ between platforms or releases.
"""
