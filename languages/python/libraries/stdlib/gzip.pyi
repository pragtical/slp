"""
Functions that read and write gzipped files.
"""

READ: object
"""
Reference `gzip.READ` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'READ')` on other platforms.
"""

WRITE: object
"""
Reference `gzip.WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'WRITE')` on other platforms.
"""

FTEXT: int
"""
Reference `gzip.FTEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'FTEXT')` on other platforms.
"""

FHCRC: int
"""
Reference `gzip.FHCRC` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'FHCRC')` on other platforms.
"""

FEXTRA: int
"""
Reference `gzip.FEXTRA` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'FEXTRA')` on other platforms.
"""

FNAME: int
"""
Reference `gzip.FNAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'FNAME')` on other platforms.
"""

FCOMMENT: int
"""
Reference `gzip.FCOMMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(gzip, 'FCOMMENT')` on other platforms.
"""

def open(filename: StrOrBytesPath | _ReadableFileobj, mode: _ReadBinaryMode='rb', compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> GzipFile:
  """
  Open a gzip-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath | _WritableFileobj, mode: _WriteBinaryMode, compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> GzipFile:
  """
  Open a gzip-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath | _ReadableFileobj | _WritableFileobj, mode: _OpenTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Open a gzip-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath | _ReadableFileobj | _WritableFileobj, mode: str, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> GzipFile | TextIOWrapper:
  """
  Open a gzip-compressed file in binary or text mode.
  """
  ...

class BadGzipFile(OSError):
  """
  Exception raised in some cases for invalid gzip files.
  """

class GzipFile(BaseStream):
  """
  The GzipFile class simulates most of the methods of a file object with the exception of the truncate() method.
  """

  myfileobj: FileIO | None
  """
  Read `value.myfileobj` on a `GzipFile` instance. Handle `None` before using the value.
  """

  mode: object
  """
  `'rb'` for reading and `'wb'` for writing.
  """

  name: str
  """
  The path to the gzip file on disk, as a `str` or `bytes`. Equivalent to the output of `os.fspath` on the original input path, with no other normalization, resolution or expansion.
  """

  compress: zlib._Compress
  """
  Read `value.compress` on a `GzipFile` instance. The annotated type is `zlib._Compress`.
  """

  fileobj: _ReadableFileobj | _WritableFileobj
  """
  Read `value.fileobj` on a `GzipFile` instance. The annotated type is `_ReadableFileobj | _WritableFileobj`.
  """

  filename: str
  """
  Filename exposed by `GzipFile`. Read it from the instance as `obj.filename`.
  """

  mtime: int | None
  """
  When decompressing, this attribute is set to the last timestamp in the most recently read header.  It is an integer, holding the number of seconds since the Unix epoch (00:00:00 UTC, January 1, 1970). The initial value before reading any headers is `None`.
  """

  crc: int
  """
  Read `value.crc` on a `GzipFile` instance. The annotated type is `int`.
  """

  def write(self, data: ReadableBuffer) -> int:
    """
    Write buffer b to the IO stream.
    """
    ...

  def read(self, size: int | None=-1) -> bytes:
    """
    Read and return up to n bytes.
    """
    ...

  def read1(self, size: int=-1) -> bytes:
    """
    Implements BufferedIOBase.read1()
    """
    ...

  def peek(self, n: int) -> bytes:
    """
    Read *n* uncompressed bytes without advancing the file position. The number of bytes returned may be more or less than requested.
    """
    ...

  def close(self) -> None:
    """
    Flush and close the IO object.
    """
    ...

  def flush(self, zlib_mode: int=2) -> None:
    """
    Flush write buffers, if applicable.
    """
    ...

  def fileno(self) -> int:
    """
    Invoke the underlying file object's fileno() method.
    """
    ...

  def rewind(self) -> None:
    """
    Return the uncompressed stream file position indicator to the beginning of the file
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Change the stream position to the given byte offset.
    """
    ...

  def readline(self, size: int | None=-1) -> bytes:
    """
    Read and return a line from the stream.
    """
    ...

  def readinto(self, b: WriteableBuffer) -> int:
    """
    Readinto for `GzipFile`. For a `GzipFile` instance, call `obj.readinto(b)`.
    """
    ...

  def readinto1(self, b: WriteableBuffer) -> int:
    """
    Readinto1 for `GzipFile`. For a `GzipFile` instance, call `obj.readinto1(b)`.
    """
    ...

def compress(data: SizedBuffer, compresslevel: int=6, *, mtime: float=0) -> bytes:
  """
  Compress data in one shot and return the compressed string.
  """
  ...

def compress(data: SizedBuffer, compresslevel: int=9, *, mtime: float=0) -> bytes:
  """
  Compress data in one shot and return the compressed string.
  """
  ...

def compress(data: SizedBuffer, compresslevel: int=9, *, mtime: float | None=None) -> bytes:
  """
  Compress data in one shot and return the compressed string.
  """
  ...

def decompress(data: ReadableBuffer) -> bytes:
  """
  Decompress a gzip compressed string in one shot. Return the decompressed string.
  """
  ...
