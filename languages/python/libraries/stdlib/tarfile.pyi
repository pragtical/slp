"""
Read from and write to tar format archives.
"""

NUL: Any
"""
Declared as `NUL = b'\0'`. Use the symbolic name because values can differ between platforms or releases.
"""

BLOCKSIZE: int
"""
Declared as `BLOCKSIZE = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

RECORDSIZE: int
"""
Declared as `RECORDSIZE = 10240`. Use the symbolic name because values can differ between platforms or releases.
"""

GNU_MAGIC: Any
"""
Declared as `GNU_MAGIC = b'ustar  \0'`. Use the symbolic name because values can differ between platforms or releases.
"""

POSIX_MAGIC: Any
"""
Declared as `POSIX_MAGIC = b'ustar\x0000'`. Use the symbolic name because values can differ between platforms or releases.
"""

LENGTH_NAME: int
"""
Declared as `LENGTH_NAME = 100`. Use the symbolic name because values can differ between platforms or releases.
"""

LENGTH_LINK: int
"""
Declared as `LENGTH_LINK = 100`. Use the symbolic name because values can differ between platforms or releases.
"""

LENGTH_PREFIX: int
"""
Declared as `LENGTH_PREFIX = 155`. Use the symbolic name because values can differ between platforms or releases.
"""

REGTYPE: Any
"""
Declared as `REGTYPE = b'0'`. Use the symbolic name because values can differ between platforms or releases.
"""

AREGTYPE: Any
"""
Declared as `AREGTYPE = b'\0'`. Use the symbolic name because values can differ between platforms or releases.
"""

LNKTYPE: Any
"""
Declared as `LNKTYPE = b'1'`. Use the symbolic name because values can differ between platforms or releases.
"""

SYMTYPE: Any
"""
Declared as `SYMTYPE = b'2'`. Use the symbolic name because values can differ between platforms or releases.
"""

CHRTYPE: Any
"""
Declared as `CHRTYPE = b'3'`. Use the symbolic name because values can differ between platforms or releases.
"""

BLKTYPE: Any
"""
Declared as `BLKTYPE = b'4'`. Use the symbolic name because values can differ between platforms or releases.
"""

DIRTYPE: Any
"""
Declared as `DIRTYPE = b'5'`. Use the symbolic name because values can differ between platforms or releases.
"""

FIFOTYPE: Any
"""
Declared as `FIFOTYPE = b'6'`. Use the symbolic name because values can differ between platforms or releases.
"""

CONTTYPE: Any
"""
Declared as `CONTTYPE = b'7'`. Use the symbolic name because values can differ between platforms or releases.
"""

GNUTYPE_LONGNAME: Any
"""
Declared as `GNUTYPE_LONGNAME = b'L'`. Use the symbolic name because values can differ between platforms or releases.
"""

GNUTYPE_LONGLINK: Any
"""
Declared as `GNUTYPE_LONGLINK = b'K'`. Use the symbolic name because values can differ between platforms or releases.
"""

GNUTYPE_SPARSE: Any
"""
Declared as `GNUTYPE_SPARSE = b'S'`. Use the symbolic name because values can differ between platforms or releases.
"""

XHDTYPE: Any
"""
Declared as `XHDTYPE = b'x'`. Use the symbolic name because values can differ between platforms or releases.
"""

XGLTYPE: Any
"""
Declared as `XGLTYPE = b'g'`. Use the symbolic name because values can differ between platforms or releases.
"""

SOLARIS_XHDTYPE: Any
"""
Declared as `SOLARIS_XHDTYPE = b'X'`. Use the symbolic name because values can differ between platforms or releases.
"""

USTAR_FORMAT: int
"""
Declared as `USTAR_FORMAT = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

GNU_FORMAT: int
"""
Declared as `GNU_FORMAT = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

PAX_FORMAT: int
"""
Declared as `PAX_FORMAT = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_FORMAT: PAX_FORMAT
"""
Declared as `DEFAULT_FORMAT = PAX_FORMAT`. Use the symbolic name because values can differ between platforms or releases.
"""

SUPPORTED_TYPES: tuple[bytes, ...]
"""
Reference `tarfile.SUPPORTED_TYPES` by name instead of assuming a particular numeric value. Check availability with `hasattr(tarfile, 'SUPPORTED_TYPES')` on other platforms.
"""

REGULAR_TYPES: tuple[bytes, ...]
"""
Reference `tarfile.REGULAR_TYPES` by name instead of assuming a particular numeric value. Check availability with `hasattr(tarfile, 'REGULAR_TYPES')` on other platforms.
"""

GNU_TYPES: tuple[bytes, ...]
"""
Reference `tarfile.GNU_TYPES` by name instead of assuming a particular numeric value. Check availability with `hasattr(tarfile, 'GNU_TYPES')` on other platforms.
"""

PAX_FIELDS: tuple[str, ...]
"""
Reference `tarfile.PAX_FIELDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(tarfile, 'PAX_FIELDS')` on other platforms.
"""

PAX_NUMBER_FIELDS: dict[str, type]
"""
Reference `tarfile.PAX_NUMBER_FIELDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(tarfile, 'PAX_NUMBER_FIELDS')` on other platforms.
"""

PAX_NAME_FIELDS: set[str]
"""
Reference `tarfile.PAX_NAME_FIELDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(tarfile, 'PAX_NAME_FIELDS')` on other platforms.
"""

ENCODING: str
"""
The default character encoding: `'utf-8'` on Windows, the value returned by
"""

class ExFileObject:
  """
  Represents ex file object in `tarfile`. Refer to it as `tarfile.ExFileObject` in annotations and type checks.
  """

class TarFile:
  """
  The TarFile Class provides an interface to tar archives.
  """

  OPEN_METH: ClassVar[Mapping[str, str]]
  """
  Class attribute. Access it on the class with `tarfile.TarFile.OPEN_METH`.
  """

  name: StrOrBytesPath | None
  """
  Read `value.name` on a `TarFile` instance. Handle `None` before using the value.
  """

  mode: Literal['r', 'a', 'w', 'x']
  """
  Read `value.mode` on a `TarFile` instance. The annotated type is `Literal['r', 'a', 'w', 'x']`.
  """

  fileobj: _Fileobj
  """
  Read `value.fileobj` on a `TarFile` instance. The annotated type is `_Fileobj`.
  """

  format: _TarFormat
  """
  Read `value.format` on a `TarFile` instance. The annotated type is `_TarFormat`.
  """

  tarinfo: type[TarInfo]
  """
  Read `value.tarinfo` on a `TarFile` instance. The annotated type is `type[TarInfo]`.
  """

  dereference: bool
  """
  Read `value.dereference` on a `TarFile` instance. The annotated type is `bool`.
  """

  ignore_zeros: bool
  """
  Read `value.ignore_zeros` on a `TarFile` instance. The annotated type is `bool`.
  """

  encoding: str
  """
  Read `value.encoding` on a `TarFile` instance. The annotated type is `str`.
  """

  errors: str
  """
  Read `value.errors` on a `TarFile` instance. The annotated type is `str`.
  """

  fileobject: type[ExFileObject]
  """
  Read `value.fileobject` on a `TarFile` instance. The annotated type is `type[ExFileObject]`.
  """

  pax_headers: Mapping[str, str]
  """
  A dictionary containing key-value pairs of pax global headers.
  """

  debug: Literal[0, 1, 2, 3]
  """
  Read `value.debug` on a `TarFile` instance. The annotated type is `Literal[0, 1, 2, 3]`.
  """

  errorlevel: Literal[0, 1, 2]
  """
  If *errorlevel* is `0`, errors are ignored when using `TarFile.extract` and `TarFile.extractall`. Nevertheless, they appear as error messages in the debug output when *debug* is greater than 0. If `1` (the default), all *fatal* errors are raised as `OSError` or
  """

  offset: int
  """
  Read `value.offset` on a `TarFile` instance. The annotated type is `int`.
  """

  extraction_filter: _FilterFunction | None
  """
  Read `value.extraction_filter` on a `TarFile` instance. Handle `None` before using the value.
  """

  stream: bool
  """
  Read `value.stream` on a `TarFile` instance. The annotated type is `bool`.
  """

  def open(self, name: StrOrBytesPath | None=None, mode: Literal['r', 'r:*', 'r:', 'r:gz', 'r:bz2', 'r:xz']='r', fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None, mode: Literal['r:zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, level: None=None, options: Mapping[int, int] | None=None, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None, mode: Literal['x', 'x:', 'a', 'a:', 'w', 'w:', 'w:tar'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None=None, *, mode: Literal['x', 'x:', 'a', 'a:', 'w', 'w:', 'w:tar'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None, mode: Literal['x:gz', 'x:bz2', 'w:gz', 'w:bz2'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, compresslevel: int=9) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None=None, *, mode: Literal['x:gz', 'x:bz2', 'w:gz', 'w:bz2'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, compresslevel: int=9) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None, mode: Literal['x:xz', 'w:xz'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, preset: Literal[0, 1, 2, 3, 4, 5, 6, 7, 8, 9] | None=...) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None=None, *, mode: Literal['x:xz', 'w:xz'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, preset: Literal[0, 1, 2, 3, 4, 5, 6, 7, 8, 9] | None=...) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None, mode: Literal['x:zst', 'w:zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, options: Mapping[int, int] | None=None, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | None=None, *, mode: Literal['x:zst', 'w:zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, options: Mapping[int, int] | None=None, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | ReadableBuffer | None, mode: Literal['r|*', 'r|', 'r|gz', 'r|bz2', 'r|xz', 'r|zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | ReadableBuffer | None=None, *, mode: Literal['r|*', 'r|', 'r|gz', 'r|bz2', 'r|xz', 'r|zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | WriteableBuffer | None, mode: Literal['w|', 'w|xz', 'w|zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | WriteableBuffer | None=None, *, mode: Literal['w|', 'w|xz', 'w|zst'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | WriteableBuffer | None, mode: Literal['w|gz', 'w|bz2'], fileobj: _Fileobj | None=None, bufsize: int=10240, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, compresslevel: int=9) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def open(self, name: StrOrBytesPath | WriteableBuffer | None=None, *, mode: Literal['w|gz', 'w|bz2'], fileobj: _Fileobj | None=None, bufsize: int=10240, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., errors: str=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None, compresslevel: int=9) -> TarFile:
    """
    Open a tar archive for reading, writing or appending. Return an appropriate TarFile class.
    """
    ...

  def taropen(self, name: StrOrBytesPath | None, mode: Literal['r', 'a', 'w', 'x']='r', fileobj: _Fileobj | None=None, *, compresslevel: int=..., format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open uncompressed tar archive name for reading or writing.
    """
    ...

  def gzopen(self, name: StrOrBytesPath | None, mode: Literal['r']='r', fileobj: _GzipReadableFileobj | None=None, compresslevel: int=9, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open gzip compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def gzopen(self, name: StrOrBytesPath | None, mode: Literal['w', 'x'], fileobj: _GzipWritableFileobj | None=None, compresslevel: int=9, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open gzip compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def bz2open(self, name: StrOrBytesPath | None, mode: Literal['w', 'x'], fileobj: _Bz2WritableFileobj | None=None, compresslevel: int=9, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open bzip2 compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def bz2open(self, name: StrOrBytesPath | None, mode: Literal['r']='r', fileobj: _Bz2ReadableFileobj | None=None, compresslevel: int=9, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open bzip2 compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def xzopen(self, name: StrOrBytesPath | None, mode: Literal['r', 'w', 'x']='r', fileobj: IO[bytes] | None=None, preset: int | None=None, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open lzma compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def zstopen(self, name: StrOrBytesPath | None, mode: Literal['r']='r', fileobj: IO[bytes] | None=None, level: None=None, options: Mapping[int, int] | None=None, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open zstd compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def zstopen(self, name: StrOrBytesPath | None, mode: Literal['w', 'x'], fileobj: IO[bytes] | None=None, level: int | None=None, options: Mapping[int, int] | None=None, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None, *, format: int | None=..., tarinfo: type[TarInfo] | None=..., dereference: bool | None=..., ignore_zeros: bool | None=..., encoding: str | None=..., pax_headers: Mapping[str, str] | None=..., debug: Literal[0, 1, 2, 3] | None=None, errorlevel: Literal[0, 1, 2] | None=None) -> TarFile:
    """
    Open zstd compressed tar archive name for reading or writing. Appending is not allowed.
    """
    ...

  def getmember(self, name: str) -> TarInfo:
    """
    Return a TarInfo object for member 'name'. If 'name' can not be found in the archive, KeyError is raised. If a member occurs more than once in the archive, its last occurrence is assumed to be the most up-to-date version.
    """
    ...

  def getmembers(self) -> _list[TarInfo]:
    """
    Return the members of the archive as a list of TarInfo objects. The list has the same order as the members in the archive.
    """
    ...

  def getnames(self) -> _list[str]:
    """
    Return the members of the archive as a list of their names. It has the same order as the list returned by getmembers().
    """
    ...

  def list(self, verbose: bool=True, *, members: Iterable[TarInfo] | None=None) -> None:
    """
    Print a table of contents to sys.stdout.
    """
    ...

  def next(self) -> TarInfo | None:
    """
    Return the next member of the archive as a TarInfo object, when TarFile is opened for reading. Return None if there is no more available.
    """
    ...

  def extractall(self, path: StrOrBytesPath='.', members: Iterable[TarInfo] | None=None, *, numeric_owner: bool=False, filter: _TarfileFilter | None=None) -> None:
    """
    Extract all members from the archive to the current working directory and set owner, modification time and permissions on directories afterwards. 'path' specifies a different directory to extract to. 'members' is optional and must be a subset of the list returned by getmembers(). If 'numeric_owner' is True, only the numbers for user/group names are used and not the names.
    """
    ...

  def extract(self, member: str | TarInfo, path: StrOrBytesPath='', set_attrs: bool=True, *, numeric_owner: bool=False, filter: _TarfileFilter | None=None) -> None:
    """
    Extract a member from the archive to the current working directory, using its full name. Its file information is extracted as accurately as possible. 'member' may be a filename or a TarInfo object. You can specify a different directory using 'path'. File attributes (owner, mtime, mode) are set unless 'set_attrs' is False. If 'numeric_owner' is True, only the numbers for user/group names are used and not the names.
    """
    ...

  def extractfile(self, member: str | TarInfo) -> IO[bytes] | None:
    """
    Extract a member from the archive as a file object. 'member' may be a filename or a TarInfo object. If 'member' is a regular file or a link, an io.BufferedReader object is returned. For all other existing members, None is returned. If 'member' does not appear in the archive, KeyError is raised.
    """
    ...

  def makedir(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Make a directory called targetpath.
    """
    ...

  def makefile(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Make a file called targetpath.
    """
    ...

  def makeunknown(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Make a file from a TarInfo object with an unknown type at targetpath.
    """
    ...

  def makefifo(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Make a fifo called targetpath.
    """
    ...

  def makedev(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Make a character or block device called targetpath.
    """
    ...

  def makelink(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Make a (symbolic) link called targetpath. If it cannot be created (platform limitation), we try to make a copy of the referenced file instead of a link.
    """
    ...

  def makelink_with_filter(self, tarinfo: TarInfo, targetpath: StrOrBytesPath, filter_function: _FilterFunction, extraction_root: str) -> None:
    """
    Make a (symbolic) link called targetpath. If it cannot be created (platform limitation), we try to make a copy of the referenced file instead of a link.
    """
    ...

  def chown(self, tarinfo: TarInfo, targetpath: StrOrBytesPath, numeric_owner: bool) -> None:
    """
    Set owner of targetpath according to tarinfo. If numeric_owner is True, use .gid/.uid instead of .gname/.uname. If numeric_owner is False, fall back to .gid/.uid when the search based on name fails.
    """
    ...

  def chmod(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Set file permissions of targetpath according to tarinfo.
    """
    ...

  def utime(self, tarinfo: TarInfo, targetpath: StrOrBytesPath) -> None:
    """
    Set modification time of targetpath according to tarinfo.
    """
    ...

  def add(self, name: StrPath, arcname: StrPath | None=None, recursive: bool=True, *, filter: Callable[[TarInfo], TarInfo | None] | None=None) -> None:
    """
    Add the file 'name' to the archive. 'name' may be any type of file (directory, fifo, symbolic link, etc.). If given, 'arcname' specifies an alternative name for the file in the archive. Directories are added recursively by default. This can be avoided by setting 'recursive' to False.
    """
    ...

  def addfile(self, tarinfo: TarInfo, fileobj: SupportsRead[bytes] | None=None) -> None:
    """
    Add the TarInfo object 'tarinfo' to the archive.
    """
    ...

  def gettarinfo(self, name: StrOrBytesPath | None=None, arcname: str | None=None, fileobj: IO[bytes] | None=None) -> TarInfo:
    """
    Create a TarInfo object from the result of os.stat or equivalent on an existing file. The file is either named by 'name', or specified as a file object 'fileobj' with a file descriptor. If given, 'arcname' specifies an alternative name for the file in the archive, otherwise, the name is taken from the 'name' attribute of 'fileobj', or the 'name' argument. The name should be a text string.
    """
    ...

  def close(self) -> None:
    """
    Close the TarFile. In write-mode, two finishing zero blocks are appended to the archive.
    """
    ...

open: TarFile.open
"""
Declared as `open = TarFile.open`.
"""

def is_tarfile(name: StrOrBytesPath | IO[bytes]) -> bool:
  """
  Return True if name points to a tar archive that we are able to handle, else return False.
  """
  ...

class TarError(Exception):
  """
  Base exception.
  """

class ReadError(TarError):
  """
  Exception for unreadable tar archives.
  """

class CompressionError(TarError):
  """
  Exception for unavailable compression methods.
  """

class StreamError(TarError):
  """
  Exception for unsupported operations on stream-like TarFiles.
  """

class ExtractError(TarError):
  """
  General exception for extract errors.
  """

class HeaderError(TarError):
  """
  Base exception for header errors.
  """

class FilterError(TarError):
  """
  Base class for members refused by filters.
  """

  tarinfo: TarInfo
  """
  Information about the member that the filter refused to extract, as TarInfo.
  """

class AbsolutePathError(FilterError):
  """
  Raised to refuse extracting a member with an absolute path.
  """

class OutsideDestinationError(FilterError):
  """
  Raised to refuse extracting a member outside the destination directory.
  """

class SpecialFileError(FilterError):
  """
  Raised to refuse extracting a special file (e.g. a device or pipe).
  """

class AbsoluteLinkError(FilterError):
  """
  Raised to refuse extracting a symbolic link with an absolute path.
  """

class LinkOutsideDestinationError(FilterError):
  """
  Raised to refuse extracting a symbolic link pointing outside the destination directory.
  """

class LinkFallbackError(FilterError):
  """
  Raised to refuse emulating a link (hard or symbolic) by extracting another archive member, when that member would be rejected by the filter location. The exception that was raised to reject the replacement member is available as `!BaseException.__context__`.
  """

def fully_trusted_filter(member: TarInfo, dest_path: str) -> TarInfo:
  """
  Return *member* unchanged.
  """
  ...

def tar_filter(member: TarInfo, dest_path: str) -> TarInfo:
  """
  Implements the `'tar'` filter.
  """
  ...

def data_filter(member: TarInfo, dest_path: str) -> TarInfo:
  """
  Data filter for `tarfile`. Call `tarfile.data_filter(member, dest_path)`.
  """
  ...

class TarInfo:
  """
  Informational class which holds the details about an archive member given by a tar header block. TarInfo objects are returned by TarFile.getmember(), TarFile.getmembers() and TarFile.gettarinfo() and are usually created internally.
  """

  name: str
  """
  Name of the archive member.
  """

  path: str
  """
  Read `value.path` on a `TarInfo` instance. The annotated type is `str`.
  """

  size: int
  """
  Read `value.size` on a `TarInfo` instance. The annotated type is `int`.
  """

  mtime: int | float
  """
  Time of last modification in seconds since the epoch, as in `os.stat_result.st_mtime`.
  """

  chksum: int
  """
  Header checksum.
  """

  devmajor: int
  """
  Device major number.
  """

  devminor: int
  """
  Device minor number.
  """

  offset: int
  """
  The tar header starts here.
  """

  offset_data: int
  """
  The file's data starts here.
  """

  sparse: bytes | None
  """
  Sparse member information.
  """

  mode: int
  """
  Permission bits, as for `os.chmod`.
  """

  type: bytes
  """
  File type.  *type* is usually one of these constants: `REGTYPE`,
  """

  linkname: str
  """
  Name of the target file name, which is only present in `TarInfo` objects of type `LNKTYPE` and `SYMTYPE`.
  """

  uid: int
  """
  User ID of the user who originally stored this member.
  """

  gid: int
  """
  Group ID of the user who originally stored this member.
  """

  uname: str
  """
  Read `value.uname` on a `TarInfo` instance. The annotated type is `str`.
  """

  gname: str
  """
  Read `value.gname` on a `TarInfo` instance. The annotated type is `str`.
  """

  pax_headers: Mapping[str, str]
  """
  A dictionary containing key-value pairs of an associated pax extended header.
  """

  tarfile: TarFile | None
  """
  Tarfile exposed by `TarInfo`. The value can be absent. Check for `None` before use.
  """

  def tarfile(self, tarfile: TarFile | None) -> None:
    """
    Tarfile for `TarInfo`. For a `TarInfo` instance, call `obj.tarfile(tarfile)`.
    """
    ...

  def frombuf(self, buf: bytes | bytearray, encoding: str, errors: str) -> TarInfo:
    """
    Construct a TarInfo object from a 512 byte bytes object.
    """
    ...

  def fromtarfile(self, tarfile: TarFile) -> TarInfo:
    """
    Return the next TarInfo object from TarFile object tarfile.
    """
    ...

  linkpath: str
  """
  In pax headers, "linkname" is called "linkpath".
  """

  def linkpath(self, linkname: str) -> None:
    """
    In pax headers, "linkname" is called "linkpath".
    """
    ...

  def replace(self, *, name: str=..., mtime: float=..., mode: int=..., linkname: str=..., uid: int=..., gid: int=..., uname: str=..., gname: str=..., deep: bool=True) -> TarInfo:
    """
    Return a deep copy of self with the given attributes replaced.
    """
    ...

  def get_info(self) -> Mapping[str, str | int | bytes | Mapping[str, str]]:
    """
    Return the TarInfo's attributes as a dictionary.
    """
    ...

  def tobuf(self, format: _TarFormat | None=2, encoding: str | None='utf-8', errors: str='surrogateescape') -> bytes:
    """
    Return a tar header as a string of 512 byte blocks.
    """
    ...

  def create_ustar_header(self, info: Mapping[str, str | int | bytes | Mapping[str, str]], encoding: str, errors: str) -> bytes:
    """
    Return the object as a ustar header block.
    """
    ...

  def create_gnu_header(self, info: Mapping[str, str | int | bytes | Mapping[str, str]], encoding: str, errors: str) -> bytes:
    """
    Return the object as a GNU header block sequence.
    """
    ...

  def create_pax_header(self, info: Mapping[str, str | int | bytes | Mapping[str, str]], encoding: str) -> bytes:
    """
    Return the object as a ustar header block. If it cannot be represented this way, prepend a pax extended header sequence with supplement information.
    """
    ...

  def create_pax_global_header(self, pax_headers: Mapping[str, str]) -> bytes:
    """
    Return the object as a pax global header block sequence.
    """
    ...

  def isfile(self) -> bool:
    """
    Return True if the Tarinfo object is a regular file.
    """
    ...

  def isreg(self) -> bool:
    """
    Return True if the Tarinfo object is a regular file.
    """
    ...

  def issparse(self) -> bool:
    """
    Returns `self.sparse is not None`.
    """
    ...

  def isdir(self) -> bool:
    """
    Return True if it is a directory.
    """
    ...

  def issym(self) -> bool:
    """
    Return True if it is a symbolic link.
    """
    ...

  def islnk(self) -> bool:
    """
    Return True if it is a hard link.
    """
    ...

  def ischr(self) -> bool:
    """
    Return True if it is a character device.
    """
    ...

  def isblk(self) -> bool:
    """
    Return True if it is a block device.
    """
    ...

  def isfifo(self) -> bool:
    """
    Return True if it is a FIFO.
    """
    ...

  def isdev(self) -> bool:
    """
    Return True if it is one of character device, block device or FIFO.
    """
    ...
