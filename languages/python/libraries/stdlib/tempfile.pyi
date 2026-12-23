"""
Temporary files.
"""

TMP_MAX: int
"""
Reference `tempfile.TMP_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(tempfile, 'TMP_MAX')` on other platforms.
"""

tempdir: str | None
"""
When set to a value other than `None`, this variable defines the default value for the *dir* argument to the functions defined in this module, including its type, bytes or str.  It cannot be a
"""

template: str
"""
Access `tempfile.template` as a `str` value after importing `tempfile`.
"""

def NamedTemporaryFile(mode: OpenTextMode, buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, delete: bool=True, *, errors: str | None=None, delete_on_close: bool=True) -> _TemporaryFileWrapper[str]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1). 'encoding' -- the encoding argument to io.open (default None) 'newline' -- the newline argument to io.open (default None) 'delete' -- whether the file is automatically deleted (default True).
  """
  ...

def NamedTemporaryFile(mode: OpenBinaryMode='w+b', buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, delete: bool=True, *, errors: str | None=None, delete_on_close: bool=True) -> _TemporaryFileWrapper[bytes]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1). 'encoding' -- the encoding argument to io.open (default None) 'newline' -- the newline argument to io.open (default None) 'delete' -- whether the file is automatically deleted (default True).
  """
  ...

def NamedTemporaryFile(mode: str='w+b', buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, delete: bool=True, *, errors: str | None=None, delete_on_close: bool=True) -> _TemporaryFileWrapper[Any]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1). 'encoding' -- the encoding argument to io.open (default None) 'newline' -- the newline argument to io.open (default None) 'delete' -- whether the file is automatically deleted (default True).
  """
  ...

def NamedTemporaryFile(mode: OpenTextMode, buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, delete: bool=True, *, errors: str | None=None) -> _TemporaryFileWrapper[str]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1). 'encoding' -- the encoding argument to io.open (default None) 'newline' -- the newline argument to io.open (default None) 'delete' -- whether the file is automatically deleted (default True).
  """
  ...

def NamedTemporaryFile(mode: OpenBinaryMode='w+b', buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, delete: bool=True, *, errors: str | None=None) -> _TemporaryFileWrapper[bytes]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1). 'encoding' -- the encoding argument to io.open (default None) 'newline' -- the newline argument to io.open (default None) 'delete' -- whether the file is automatically deleted (default True).
  """
  ...

def NamedTemporaryFile(mode: str='w+b', buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, delete: bool=True, *, errors: str | None=None) -> _TemporaryFileWrapper[Any]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1). 'encoding' -- the encoding argument to io.open (default None) 'newline' -- the newline argument to io.open (default None) 'delete' -- whether the file is automatically deleted (default True).
  """
  ...

TemporaryFile: NamedTemporaryFile
"""
Declared as `TemporaryFile = NamedTemporaryFile`.
"""

def TemporaryFile(mode: OpenTextMode, buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, *, errors: str | None=None) -> io.TextIOWrapper:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

def TemporaryFile(mode: OpenBinaryMode, buffering: Literal[0], encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, *, errors: str | None=None) -> io.FileIO:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

def TemporaryFile(*, buffering: Literal[0], encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, errors: str | None=None) -> io.FileIO:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

def TemporaryFile(mode: OpenBinaryModeWriting, buffering: Literal[-1, 1]=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, *, errors: str | None=None) -> io.BufferedWriter:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

def TemporaryFile(mode: OpenBinaryModeReading, buffering: Literal[-1, 1]=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, *, errors: str | None=None) -> io.BufferedReader:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

def TemporaryFile(mode: OpenBinaryModeUpdating='w+b', buffering: Literal[-1, 1]=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, *, errors: str | None=None) -> io.BufferedRandom:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

def TemporaryFile(mode: str='w+b', buffering: int=-1, encoding: str | None=None, newline: str | None=None, suffix: AnyStr | None=None, prefix: AnyStr | None=None, dir: GenericPath[AnyStr] | None=None, *, errors: str | None=None) -> IO[Any]:
  """
  Create and return a temporary file. Arguments: 'prefix', 'suffix', 'dir' -- as for mkstemp. 'mode' -- the mode argument to io.open (default "w+b"). 'buffering' -- the buffer size argument to io.open (default -1).
  """
  ...

class SpooledTemporaryFile(_SpooledTemporaryFileBase):
  """
  Temporary file wrapper, specialized to switch from BytesIO or StringIO to a real file when it exceeds a certain size or when a fileno is needed.
  """

  encoding: str
  """
  Returns `self._file.encoding`.
  """

  newlines: str | tuple[str, ...] | None
  """
  Returns `self._file.newlines`.
  """

  errors: str | None
  """
  Returns `self._file.errors`.
  """

  def rollover(self) -> None:
    """
    The resulting file has one additional method, `!rollover`, which causes the file to roll over to an on-disk file regardless of its size.
    """
    ...

  def close(self) -> None:
    """
    Flush and close the IO object.
    """
    ...

  def fileno(self) -> int:
    """
    Return underlying file descriptor if one exists.
    """
    ...

  def flush(self) -> None:
    """
    Flush write buffers, if applicable.
    """
    ...

  def isatty(self) -> bool:
    """
    Return whether this is an 'interactive' stream.
    """
    ...

  def read1(self, size: int=..., /) -> AnyStr:
    """
    Returns `self._file.read1(*args)`.
    """
    ...

  def readinto(self, b: WriteableBuffer) -> int:
    """
    Returns `self._file.readinto(b)`.
    """
    ...

  def readinto1(self, b: WriteableBuffer) -> int:
    """
    Returns `self._file.readinto1(b)`.
    """
    ...

  def detach(self) -> io.RawIOBase:
    """
    Returns `self._file.detach()`.
    """
    ...

  def read(self, n: int=..., /) -> AnyStr:
    """
    Returns `self._file.read(*args)`.
    """
    ...

  def readline(self, limit: int | None=..., /) -> AnyStr:
    """
    Read and return a line from the stream.
    """
    ...

  def readlines(self, hint: int=..., /) -> list[AnyStr]:
    """
    Return a list of lines from the stream.
    """
    ...

  def seek(self, offset: int, whence: int=...) -> int:
    """
    Change the stream position to the given byte offset.
    """
    ...

  def tell(self) -> int:
    """
    Return current stream position.
    """
    ...

  def truncate(self, size: int | None=None) -> int:
    """
    Truncate file to size bytes.
    """
    ...

  def truncate(self, size: int | None=None) -> None:
    """
    Truncate file to size bytes.
    """
    ...

  def write(self, s: str) -> int:
    """
    Send data to the output configured on `SpooledTemporaryFile`.
    """
    ...

  def write(self, s: ReadableBuffer) -> int:
    """
    Send data to the output configured on `SpooledTemporaryFile`.
    """
    ...

  def write(self, s: AnyStr) -> int:
    """
    Send data to the output configured on `SpooledTemporaryFile`.
    """
    ...

  def writelines(self, iterable: Iterable[str]) -> None:
    """
    Write a list of lines to stream.
    """
    ...

  def writelines(self, iterable: Iterable[ReadableBuffer]) -> None:
    """
    Write a list of lines to stream.
    """
    ...

  def writelines(self, iterable: Iterable[AnyStr]) -> None:
    """
    Write a list of lines to stream.
    """
    ...

  def readable(self) -> bool:
    """
    Return whether object was opened for reading.
    """
    ...

  def seekable(self) -> bool:
    """
    Return whether object supports random access.
    """
    ...

  def writable(self) -> bool:
    """
    Return whether object was opened for writing.
    """
    ...

class TemporaryDirectory:
  """
  with TemporaryDirectory() as tmpdir: ...
  """

  name: AnyStr
  """
  The directory name can be retrieved from the `!name` attribute of the returned object.  When the returned object is used as a `context manager`, the
  """

  def cleanup(self) -> None:
    """
    The directory can be explicitly cleaned up by calling the
    """
    ...

def mkstemp(suffix: str | None=None, prefix: str | None=None, dir: StrPath | None=None, text: bool=False) -> tuple[int, str]:
  """
  User-callable function to create and return a unique temporary file. The return value is a pair (fd, name) where fd is the file descriptor returned by os.open, and name is the filename.
  """
  ...

def mkstemp(suffix: bytes | None=None, prefix: bytes | None=None, dir: BytesPath | None=None, text: bool=False) -> tuple[int, bytes]:
  """
  User-callable function to create and return a unique temporary file. The return value is a pair (fd, name) where fd is the file descriptor returned by os.open, and name is the filename.
  """
  ...

def mkdtemp(suffix: str | None=None, prefix: str | None=None, dir: StrPath | None=None) -> str:
  """
  User-callable function to create and return a unique temporary directory. The return value is the pathname of the directory.
  """
  ...

def mkdtemp(suffix: bytes | None=None, prefix: bytes | None=None, dir: BytesPath | None=None) -> bytes:
  """
  User-callable function to create and return a unique temporary directory. The return value is the pathname of the directory.
  """
  ...

def mktemp(suffix: str='', prefix: str='tmp', dir: StrPath | None=None) -> str:
  """
  User-callable function to return a unique temporary file name. The file is not created.
  """
  ...

def gettempdirb() -> bytes:
  """
  Returns tempfile.tempdir as bytes.
  """
  ...

def gettempprefixb() -> bytes:
  """
  The default prefix for temporary directories as bytes.
  """
  ...

def gettempdir() -> str:
  """
  Returns tempfile.tempdir as str.
  """
  ...

def gettempprefix() -> str:
  """
  The default prefix for temporary directories as string.
  """
  ...
