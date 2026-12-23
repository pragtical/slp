"""
Import `compression.gzip` to access `READ`, `WRITE`, `FTEXT`, `FHCRC`.
"""

READ: object
"""
Reference `compression.gzip.READ` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'READ')` on other platforms.
"""

WRITE: object
"""
Reference `compression.gzip.WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'WRITE')` on other platforms.
"""

FTEXT: int
"""
Reference `compression.gzip.FTEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'FTEXT')` on other platforms.
"""

FHCRC: int
"""
Reference `compression.gzip.FHCRC` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'FHCRC')` on other platforms.
"""

FEXTRA: int
"""
Reference `compression.gzip.FEXTRA` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'FEXTRA')` on other platforms.
"""

FNAME: int
"""
Reference `compression.gzip.FNAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'FNAME')` on other platforms.
"""

FCOMMENT: int
"""
Reference `compression.gzip.FCOMMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.gzip, 'FCOMMENT')` on other platforms.
"""

def open(filename: StrOrBytesPath | _ReadableFileobj, mode: _ReadBinaryMode='rb', compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> GzipFile:
  """
  Call `compression.gzip.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `GzipFile`.
  """
  ...

def open(filename: StrOrBytesPath | _WritableFileobj, mode: _WriteBinaryMode, compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> GzipFile:
  """
  Call `compression.gzip.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `GzipFile`.
  """
  ...

def open(filename: StrOrBytesPath | _ReadableFileobj | _WritableFileobj, mode: _OpenTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Call `compression.gzip.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `TextIOWrapper`.
  """
  ...

def open(filename: StrOrBytesPath | _ReadableFileobj | _WritableFileobj, mode: str, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> GzipFile | TextIOWrapper:
  """
  Call `compression.gzip.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `GzipFile | TextIOWrapper`.
  """
  ...

class BadGzipFile(OSError):
  """
  Use `compression.gzip.BadGzipFile` in annotations or in `isinstance(value, compression.gzip.BadGzipFile)` for runtime classes. Base types: `OSError`.
  """

class GzipFile(BaseStream):
  """
  Use `compression.gzip.GzipFile` in annotations or in `isinstance(value, compression.gzip.GzipFile)` for runtime classes. Base types: `BaseStream`.
  """

  myfileobj: FileIO | None
  """
  Read `value.myfileobj` on a `GzipFile` instance. Handle `None` before using the value.
  """

  mode: object
  """
  Read `value.mode` on a `GzipFile` instance. The annotated type is `object`.
  """

  name: str
  """
  Read `value.name` on a `GzipFile` instance. The annotated type is `str`.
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
  Read `value.filename` on a `GzipFile` instance. The annotated type is `str`.
  """

  mtime: int | None
  """
  Read `value.mtime` on a `GzipFile` instance. Handle `None` before using the value.
  """

  crc: int
  """
  Read `value.crc` on a `GzipFile` instance. The annotated type is `int`.
  """

  def write(self, data: ReadableBuffer) -> int:
    """
    Call `obj.write(data)` on a `GzipFile` instance. The annotated result is `int`.
    """
    ...

  def read(self, size: int | None=-1) -> bytes:
    """
    Call `obj.read(size)` on a `GzipFile` instance. The annotated result is `bytes`.
    """
    ...

  def read1(self, size: int=-1) -> bytes:
    """
    Call `obj.read1(size)` on a `GzipFile` instance. The annotated result is `bytes`.
    """
    ...

  def peek(self, n: int) -> bytes:
    """
    Call `obj.peek(n)` on a `GzipFile` instance. The annotated result is `bytes`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `GzipFile` instance. The operation returns no value.
    """
    ...

  def flush(self, zlib_mode: int=2) -> None:
    """
    Call `obj.flush(zlib_mode)` on a `GzipFile` instance. The operation returns no value.
    """
    ...

  def fileno(self) -> int:
    """
    Call `obj.fileno()` on a `GzipFile` instance. The annotated result is `int`.
    """
    ...

  def rewind(self) -> None:
    """
    Call `obj.rewind()` on a `GzipFile` instance. The operation returns no value.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Call `obj.seek(offset, whence)` on a `GzipFile` instance. The annotated result is `int`.
    """
    ...

  def readline(self, size: int | None=-1) -> bytes:
    """
    Call `obj.readline(size)` on a `GzipFile` instance. The annotated result is `bytes`.
    """
    ...

  def readinto(self, b: WriteableBuffer) -> int:
    """
    Call `obj.readinto(b)` on a `GzipFile` instance. The annotated result is `int`.
    """
    ...

  def readinto1(self, b: WriteableBuffer) -> int:
    """
    Call `obj.readinto1(b)` on a `GzipFile` instance. The annotated result is `int`.
    """
    ...

def compress(data: SizedBuffer, compresslevel: int=6, *, mtime: float=0) -> bytes:
  """
  Call `compression.gzip.compress(data, compresslevel, mtime)`. The annotated result is `bytes`.
  """
  ...

def compress(data: SizedBuffer, compresslevel: int=9, *, mtime: float=0) -> bytes:
  """
  Call `compression.gzip.compress(data, compresslevel, mtime)`. The annotated result is `bytes`.
  """
  ...

def compress(data: SizedBuffer, compresslevel: int=9, *, mtime: float | None=None) -> bytes:
  """
  Call `compression.gzip.compress(data, compresslevel, mtime)`. The annotated result is `bytes`.
  """
  ...

def decompress(data: ReadableBuffer) -> bytes:
  """
  Call `compression.gzip.decompress(data)`. The annotated result is `bytes`.
  """
  ...
