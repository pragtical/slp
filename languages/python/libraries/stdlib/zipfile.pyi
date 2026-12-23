"""
Read and write ZIP files.
"""

class BadZipFile(Exception):
  """
  Common base class for all non-exit exceptions.
  """

BadZipfile: BadZipFile
"""
Declared as `BadZipfile = BadZipFile`.
"""

error: BadZipfile
"""
Declared as `error = BadZipfile`.
"""

class LargeZipFile(Exception):
  """
  Raised when writing a zipfile, the zipfile requires ZIP64 extensions and those extensions are disabled.
  """

class ZipExtFile:
  """
  File-like object for reading an archive member. Is returned by ZipFile.open().
  """

  MAX_N: int
  """
  Read `value.MAX_N` on a `ZipExtFile` instance. The annotated type is `int`.
  """

  MIN_READ_SIZE: int
  """
  Read `value.MIN_READ_SIZE` on a `ZipExtFile` instance. The annotated type is `int`.
  """

  MAX_SEEK_READ: int
  """
  Read `value.MAX_SEEK_READ` on a `ZipExtFile` instance. The annotated type is `int`.
  """

  newlines: list[bytes] | None
  """
  Read `value.newlines` on a `ZipExtFile` instance. Handle `None` before using the value.
  """

  mode: _ReadWriteMode
  """
  Read `value.mode` on a `ZipExtFile` instance. The annotated type is `_ReadWriteMode`.
  """

  name: str
  """
  Read `value.name` on a `ZipExtFile` instance. The annotated type is `str`.
  """

  def read(self, n: int | None=-1) -> bytes:
    """
    Read and return up to n bytes. If the argument is omitted, None, or negative, data is read and returned until EOF is reached.
    """
    ...

  def readline(self, limit: int=-1) -> bytes:
    """
    Read and return a line from the stream.
    """
    ...

  def peek(self, n: int=1) -> bytes:
    """
    Returns buffered bytes without advancing the position.
    """
    ...

  def read1(self, n: int | None) -> bytes:
    """
    Read up to n bytes with at most one read() system call.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Change the stream position to the given byte offset.
    """
    ...

class ZipFile:
  """
  Class with methods to open, read, write, close, list zip files.
  """

  filename: str | None
  """
  Name of the ZIP file.
  """

  debug: int
  """
  The level of debug output to use.  This may be set from `0` (the default, no output) to `3` (the most output).  Debugging information is written to `sys.stdout`.
  """

  comment: bytes
  """
  The comment associated with the ZIP file as a `bytes` object. If assigning a comment to a
  """

  filelist: list[ZipInfo]
  """
  Read `value.filelist` on a `ZipFile` instance. The annotated type is `list[ZipInfo]`.
  """

  fp: IO[bytes] | None
  """
  Read `value.fp` on a `ZipFile` instance. Handle `None` before using the value.
  """

  NameToInfo: dict[str, ZipInfo]
  """
  Read `value.NameToInfo` on a `ZipFile` instance. The annotated type is `dict[str, ZipInfo]`.
  """

  start_dir: int
  """
  Read `value.start_dir` on a `ZipFile` instance. The annotated type is `int`.
  """

  compression: int
  """
  Read `value.compression` on a `ZipFile` instance. The annotated type is `int`.
  """

  compresslevel: int | None
  """
  Read `value.compresslevel` on a `ZipFile` instance. Handle `None` before using the value.
  """

  mode: _ZipFileMode
  """
  Read `value.mode` on a `ZipFile` instance. The annotated type is `_ZipFileMode`.
  """

  pwd: bytes | None
  """
  Read `value.pwd` on a `ZipFile` instance. Handle `None` before using the value.
  """

  def close(self) -> None:
    """
    Close the file, and for mode 'w', 'x' and 'a' write the ending records.
    """
    ...

  def getinfo(self, name: str) -> ZipInfo:
    """
    Return the instance of ZipInfo given 'name'.
    """
    ...

  def infolist(self) -> list[ZipInfo]:
    """
    Return a list of class ZipInfo instances for files in the archive.
    """
    ...

  def namelist(self) -> list[str]:
    """
    Return a list of file names in the archive.
    """
    ...

  def open(self, name: str | ZipInfo, mode: _ReadWriteMode='r', pwd: bytes | None=None, *, force_zip64: bool=False) -> IO[bytes]:
    """
    Return file-like object for 'name'.
    """
    ...

  def extract(self, member: str | ZipInfo, path: StrPath | None=None, pwd: bytes | None=None) -> str:
    """
    Extract a member from the archive to the current working directory, using its full name. Its file information is extracted as accurately as possible. 'member' may be a filename or a ZipInfo object. You can specify a different directory using 'path'. You can specify the password to decrypt the file using 'pwd'.
    """
    ...

  def extractall(self, path: StrPath | None=None, members: Iterable[str | ZipInfo] | None=None, pwd: bytes | None=None) -> None:
    """
    Extract all members from the archive to the current working directory. 'path' specifies a different directory to extract to. 'members' is optional and must be a subset of the list returned by namelist(). You can specify the password to decrypt all files using 'pwd'.
    """
    ...

  def printdir(self, file: _Writer | None=None) -> None:
    """
    Print a table of contents for the zip file.
    """
    ...

  def setpassword(self, pwd: bytes) -> None:
    """
    Set default password for encrypted files.
    """
    ...

  def read(self, name: str | ZipInfo, pwd: bytes | None=None) -> bytes:
    """
    Return file bytes for name. 'pwd' is the password to decrypt encrypted files.
    """
    ...

  def testzip(self) -> str | None:
    """
    Read all the files and check the CRC.
    """
    ...

  def write(self, filename: StrPath, arcname: StrPath | None=None, compress_type: int | None=None, compresslevel: int | None=None) -> None:
    """
    Put the bytes from filename into the archive under the name arcname.
    """
    ...

  def writestr(self, zinfo_or_arcname: str | ZipInfo, data: SizedBuffer | str, compress_type: int | None=None, compresslevel: int | None=None) -> None:
    """
    Write a file into the archive. The contents is 'data', which may be either a 'str' or a 'bytes' instance; if it is a 'str', it is encoded as UTF-8 first. 'zinfo_or_arcname' is either a ZipInfo instance or the name of the file in the archive.
    """
    ...

  def mkdir(self, zinfo_or_directory_name: str | ZipInfo, mode: int=511) -> None:
    """
    Creates a directory inside the zip archive.
    """
    ...

class PyZipFile(ZipFile):
  """
  Class to create ZIP archives with Python library files and packages.
  """

  def writepy(self, pathname: str, basename: str='', filterfunc: Callable[[str], bool] | None=None) -> None:
    """
    Add all files from "pathname" to the ZIP archive.
    """
    ...

class ZipInfo:
  """
  Class with attributes describing each file in the ZIP archive.
  """

  filename: str
  """
  Name of the file in the archive.
  """

  date_time: _DateTuple
  """
  The time and date of the last modification to the archive member.  This is a tuple of six values representing the "last [modified] file time" and "last [modified] file date" fields from the ZIP file's central directory.
  """

  compress_type: int
  """
  Type of compression for the archive member.
  """

  comment: bytes
  """
  Comment for the individual archive member as a `bytes` object.
  """

  extra: bytes
  """
  Expansion field data.  The `PKZIP Application Note`_ contains some comments on the internal structure of the data contained in this
  """

  create_system: int
  """
  System which created ZIP archive.
  """

  create_version: int
  """
  PKZIP version which created ZIP archive.
  """

  extract_version: int
  """
  PKZIP version needed to extract archive.
  """

  reserved: int
  """
  Read `value.reserved` on a `ZipInfo` instance. The annotated type is `int`.
  """

  flag_bits: int
  """
  Read `value.flag_bits` on a `ZipInfo` instance. The annotated type is `int`.
  """

  volume: int
  """
  Volume number of file header.
  """

  internal_attr: int
  """
  Internal attributes.
  """

  external_attr: int
  """
  External file attributes.
  """

  header_offset: int
  """
  Byte offset to the file header.
  """

  CRC: int
  """
  CRC-32 of the uncompressed file.
  """

  compress_size: int
  """
  Size of the compressed data.
  """

  file_size: int
  """
  Size of the uncompressed file.
  """

  orig_filename: str
  """
  Read `value.orig_filename` on a `ZipInfo` instance. The annotated type is `str`.
  """

  compress_level: int | None
  """
  Read `value.compress_level` on a `ZipInfo` instance. Handle `None` before using the value.
  """

  def from_file(self, filename: StrPath, arcname: StrPath | None=None, *, strict_timestamps: bool=True) -> ZipInfo:
    """
    Construct an appropriate ZipInfo for a file on the filesystem.
    """
    ...

  def is_dir(self) -> bool:
    """
    Return True if this archive member is a directory.
    """
    ...

  def FileHeader(self, zip64: bool | None=None) -> bytes:
    """
    Return the per-file header as a bytes object.
    """
    ...

class CompleteDirs(ZipFile):
  """
  A ZipFile subclass that ensures that implied directories are always included in the namelist.
  """

  def resolve_dir(self, name: str) -> str:
    """
    If the name represents a directory, return that name as a directory (with the trailing slash).
    """
    ...

  def make(self, source: ZipFile) -> CompleteDirs:
    """
    Given a source (filename or zipfile), return an appropriate CompleteDirs subclass.
    """
    ...

  def make(self, source: StrPath | IO[bytes]) -> CompleteDirs:
    """
    Given a source (filename or zipfile), return an appropriate CompleteDirs subclass.
    """
    ...

class Path:
  """
  A :class:`importlib.resources.abc.Traversable` interface for zip files.
  """

  root: CompleteDirs
  """
  Read `value.root` on a `Path` instance. The annotated type is `CompleteDirs`.
  """

  at: str
  """
  Read `value.at` on a `Path` instance. The annotated type is `str`.
  """

  name: str
  """
  The final path component.
  """

  parent: PathLike[str]
  """
  Parent exposed by `Path`. Read it from the instance as `obj.parent`.
  """

  filename: PathLike[str]
  """
  Returns `pathlib.Path(self.root.filename).joinpath(self.at)`.
  """

  suffix: str
  """
  The last dot-separated portion of the final component, if any. This is commonly called the file extension.
  """

  suffixes: list[str]
  """
  A list of the path’s suffixes, commonly called file extensions.
  """

  stem: str
  """
  The final path component, without its suffix.
  """

  def open(self, mode: Literal['r', 'w']='r', encoding: str | None=None, errors: str | None=None, newline: str | None=None, line_buffering: bool=False, write_through: bool=False, *, pwd: bytes | None=None) -> TextIOWrapper:
    """
    Open this entry as text or binary following the semantics of ``pathlib.Path.open()`` by passing arguments through to io.TextIOWrapper().
    """
    ...

  def open(self, mode: Literal['rb', 'wb'], *, pwd: bytes | None=None) -> IO[bytes]:
    """
    Open this entry as text or binary following the semantics of ``pathlib.Path.open()`` by passing arguments through to io.TextIOWrapper().
    """
    ...

  def iterdir(self) -> Iterator[Self]:
    """
    Enumerate the children of the current directory.
    """
    ...

  def is_dir(self) -> bool:
    """
    Return `True` if the current context references a directory.
    """
    ...

  def is_file(self) -> bool:
    """
    Return `True` if the current context references a file.
    """
    ...

  def exists(self) -> bool:
    """
    Return `True` if the current context references a file or directory in the zip file.
    """
    ...

  def read_text(self, encoding: str | None=None, errors: str | None=None, newline: str | None=None, line_buffering: bool=False, write_through: bool=False) -> str:
    """
    Read the current file as unicode text. Positional and keyword arguments are passed through to
    """
    ...

  def read_bytes(self) -> bytes:
    """
    Read the current file as bytes.
    """
    ...

  def joinpath(self, *other: StrPath) -> Path:
    """
    Return a new Path object with each of the *other* arguments joined. The following are equivalent.
    """
    ...

def is_zipfile(filename: StrOrBytesPath | _SupportsReadSeekTell) -> bool:
  """
  Quickly see if a file is a ZIP file by checking the magic number.
  """
  ...

ZIP64_LIMIT: int
"""
Reference `zipfile.ZIP64_LIMIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'ZIP64_LIMIT')` on other platforms.
"""

ZIP_FILECOUNT_LIMIT: int
"""
Reference `zipfile.ZIP_FILECOUNT_LIMIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'ZIP_FILECOUNT_LIMIT')` on other platforms.
"""

ZIP_MAX_COMMENT: int
"""
Reference `zipfile.ZIP_MAX_COMMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'ZIP_MAX_COMMENT')` on other platforms.
"""

ZIP_STORED: int
"""
Declared as `ZIP_STORED = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

ZIP_DEFLATED: int
"""
Declared as `ZIP_DEFLATED = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

ZIP_BZIP2: int
"""
Declared as `ZIP_BZIP2 = 12`. Use the symbolic name because values can differ between platforms or releases.
"""

ZIP_LZMA: int
"""
Declared as `ZIP_LZMA = 14`. Use the symbolic name because values can differ between platforms or releases.
"""

ZIP_ZSTANDARD: int
"""
Declared as `ZIP_ZSTANDARD = 93`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_VERSION: int
"""
Reference `zipfile.DEFAULT_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'DEFAULT_VERSION')` on other platforms.
"""

ZIP64_VERSION: int
"""
Reference `zipfile.ZIP64_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'ZIP64_VERSION')` on other platforms.
"""

BZIP2_VERSION: int
"""
Reference `zipfile.BZIP2_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'BZIP2_VERSION')` on other platforms.
"""

LZMA_VERSION: int
"""
Reference `zipfile.LZMA_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'LZMA_VERSION')` on other platforms.
"""

ZSTANDARD_VERSION: int
"""
Reference `zipfile.ZSTANDARD_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'ZSTANDARD_VERSION')` on other platforms.
"""

MAX_EXTRACT_VERSION: int
"""
Reference `zipfile.MAX_EXTRACT_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(zipfile, 'MAX_EXTRACT_VERSION')` on other platforms.
"""
