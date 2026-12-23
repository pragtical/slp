"""
Text and binary I/O. Use a `with` block to close a stream even if an exception is raised.
"""

SEEK_SET: int
"""
Declared as `SEEK_SET = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_CUR: int
"""
Declared as `SEEK_CUR = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_END: int
"""
Declared as `SEEK_END = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

class UnsupportedOperation(OSError, ValueError):
  """
  An exception inheriting `OSError` and `ValueError` that is raised when an unsupported operation is called on a stream.
  """

class IOBase:
  """
  The abstract base class for all I/O classes.
  """

  def close(self) -> None:
    """
    Flush and close this stream. This method has no effect if the file is already closed. Once the file is closed, any operation on the file (e.g. reading or writing) will raise a `ValueError`.
    """
    ...

  def fileno(self) -> int:
    """
    Return the underlying file descriptor (an integer) of the stream if it exists.  An `OSError` is raised if the IO object does not use a file descriptor.
    """
    ...

  def flush(self) -> None:
    """
    Flush the write buffers of the stream if applicable.  This does nothing for read-only and non-blocking streams.
    """
    ...

  def isatty(self) -> bool:
    """
    Return `True` if the stream is interactive (i.e., connected to a terminal/tty device).
    """
    ...

  def readable(self) -> bool:
    """
    Return `True` if the stream can be read from. If `False`, `!read` will raise `OSError`.
    """
    ...

  read: Callable[..., Any]
  """
  Read `value.read` on a `IOBase` instance. The annotated type is `Callable[..., Any]`.
  """

  def readlines(self, hint: int=-1, /) -> list[bytes]:
    """
    Read and return a list of lines from the stream.  *hint* can be specified to control the number of lines read: no more lines will be read if the total size (in bytes/characters) of all lines so far exceeds *hint*.
    """
    ...

  def seek(self, offset: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(offset, whence)` on a `IOBase` instance. The annotated result is `int`.
    """
    ...

  def seekable(self) -> bool:
    """
    Return `True` if the stream supports random access.  If `False`,
    """
    ...

  def tell(self) -> int:
    """
    Return the current stream position.
    """
    ...

  def truncate(self, size: int | None=None, /) -> int:
    """
    Resize the stream to the given *size* in bytes (or the current position if *size* is not specified).  The current stream position isn't changed. This resizing can extend or reduce the current file size.  In case of extension, the contents of the new file area depend on the platform (on most systems, additional bytes are zero-filled).  The new file size is returned.
    """
    ...

  def writable(self) -> bool:
    """
    Return `True` if the stream supports writing.  If `False`,
    """
    ...

  write: Callable[..., Any]
  """
  Read `value.write` on a `IOBase` instance. The annotated type is `Callable[..., Any]`.
  """

  def writelines(self, lines: Iterable[ReadableBuffer], /) -> None:
    """
    Write a list of lines to the stream.  Line separators are not added, so it is usual for each of the lines provided to have a line separator at the end.
    """
    ...

  def readline(self, size: int | None=-1, /) -> bytes:
    """
    Read and return one line from the stream.  If *size* is specified, at most *size* bytes will be read.
    """
    ...

  closed: bool
  """
  `True` if the stream is closed.
  """

class RawIOBase(IOBase):
  """
  Base class for raw binary streams.  It inherits from `IOBase`.
  """

  def readall(self) -> bytes:
    """
    Read and return all the bytes from the stream until EOF, using multiple calls to the stream if necessary.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int | MaybeNone:
    """
    Read bytes into a pre-allocated, writable
    """
    ...

  def write(self, b: ReadableBuffer, /) -> int | MaybeNone:
    """
    Write the given `bytes-like object`, *b*, to the underlying raw stream, and return the number of bytes written.  This can be less than the length of *b* in bytes, depending on specifics of the underlying raw stream, and especially if it is in non-blocking mode.  `None` is returned if the raw stream is set not to block and no single byte could be readily written to it.
    """
    ...

  def read(self, size: int=-1, /) -> bytes | MaybeNone:
    """
    Read up to *size* bytes from the object and return them.  As a convenience, if *size* is unspecified or -1, all bytes until EOF are returned.
    """
    ...

class BufferedIOBase(IOBase):
  """
  Base class for binary streams that support some kind of buffering. It inherits from `IOBase`.
  """

  def detach(self) -> RawIOBase:
    """
    Separate the underlying raw stream from the buffer and return it.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int:
    """
    Read bytes into a pre-allocated, writable
    """
    ...

  def write(self, buffer: ReadableBuffer, /) -> int:
    """
    Write the given `bytes-like object`, *b*, and return the number of bytes written (always equal to the length of *b* in bytes, since if the write fails an `OSError` will be raised).  Depending on the actual implementation, these bytes may be readily written to the underlying stream, or held in a buffer for performance and latency reasons.
    """
    ...

  def readinto1(self, buffer: WriteableBuffer, /) -> int:
    """
    Read bytes into a pre-allocated, writable
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes:
    """
    Read and return up to *size* bytes. If the argument is omitted, `None`, or negative read as much as possible.
    """
    ...

  def read1(self, size: int=-1, /) -> bytes:
    """
    Read and return up to *size* bytes, calling `RawIOBase.readinto` which may retry if `errno.EINTR` is encountered per
    """
    ...

class TextIOBase(IOBase):
  """
  Base class for text streams.  This class provides a character and line based interface to stream I/O.  It inherits from `IOBase`.
  """

  encoding: str
  """
  The name of the encoding used to decode the stream's bytes into strings, and to encode strings into bytes.
  """

  errors: str | None
  """
  The error setting of the decoder or encoder.
  """

  newlines: str | tuple[str, ...] | None
  """
  A string, a tuple of strings, or `None`, indicating the newlines translated so far.  Depending on the implementation and the initial constructor flags, this may not be available.
  """

  def detach(self) -> BinaryIO:
    """
    Separate the underlying binary buffer from the `TextIOBase` and return it.
    """
    ...

  def write(self, s: str, /) -> int:
    """
    Write the string *s* to the stream and return the number of characters written.
    """
    ...

  def writelines(self, lines: Iterable[str], /) -> None:
    """
    Call `obj.writelines(lines)` on a `TextIOBase` instance. The operation returns no value.
    """
    ...

  def readline(self, size: int=-1, /) -> str:
    """
    Read until newline or EOF and return a single `str`.  If the stream is already at EOF, an empty string is returned.
    """
    ...

  def readlines(self, hint: int=-1, /) -> list[str]:
    """
    Call `obj.readlines(hint)` on a `TextIOBase` instance. The annotated result is `list[str]`.
    """
    ...

  def read(self, size: int | None=-1, /) -> str:
    """
    Read and return at most *size* characters from the stream as a single
    """
    ...

class Reader:
  """
  Generic protocol for reading from a file or other input stream. `T` will usually be `str` or `bytes`, but can be any type that is read from the stream.
  """

  def read(self, size: int=..., /) -> _T_co:
    """
    Read data from the input stream and return it. If *size* is specified, it should be an integer, and at most *size* items (bytes/characters) will be read.
    """
    ...

class Writer:
  """
  Generic protocol for writing to a file or other output stream. `T` will usually be `str` or `bytes`, but can be any type that can be written to the stream.
  """

  def write(self, data: _T_contra, /) -> int:
    """
    Write *data* to the output stream and return the number of items (bytes/characters) written.
    """
    ...

DEFAULT_BUFFER_SIZE: int
"""
Declared as `DEFAULT_BUFFER_SIZE = 131072`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_BUFFER_SIZE: int
"""
Declared as `DEFAULT_BUFFER_SIZE = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

BlockingIOError: builtins.BlockingIOError
"""
Declared as `BlockingIOError = builtins.BlockingIOError`.
"""

class BufferedRandom(BufferedIOBase, BinaryIO):
  """
  A buffered binary stream implementing `BufferedIOBase` interfaces providing higher-level access to a seekable `RawIOBase` raw binary stream.
  """

  mode: str
  """
  Read `value.mode` on a `BufferedRandom` instance. The annotated type is `str`.
  """

  name: Any
  """
  Read `value.name` on a `BufferedRandom` instance. The annotated type is `Any`.
  """

  raw: RawIOBase
  """
  Read `value.raw` on a `BufferedRandom` instance. The annotated type is `RawIOBase`.
  """

  def seek(self, target: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(target, whence)` on a `BufferedRandom` instance. The annotated result is `int`.
    """
    ...

  def peek(self, size: int=0, /) -> bytes:
    """
    Call `obj.peek(size)` on a `BufferedRandom` instance. The annotated result is `bytes`.
    """
    ...

  def truncate(self, pos: int | None=None, /) -> int:
    """
    Call `obj.truncate(pos)` on a `BufferedRandom` instance. The annotated result is `int`.
    """
    ...

  def detach(self) -> RawIOBase:
    """
    Call `obj.detach()` on a `BufferedRandom` instance. The annotated result is `RawIOBase`.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto(buffer)` on a `BufferedRandom` instance. The annotated result is `int`.
    """
    ...

  def write(self, buffer: ReadableBuffer, /) -> int:
    """
    Call `obj.write(buffer)` on a `BufferedRandom` instance. The annotated result is `int`.
    """
    ...

  def readinto1(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto1(buffer)` on a `BufferedRandom` instance. The annotated result is `int`.
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes:
    """
    Call `obj.read(size)` on a `BufferedRandom` instance. The annotated result is `bytes`.
    """
    ...

  def read1(self, size: int=-1, /) -> bytes:
    """
    Call `obj.read1(size)` on a `BufferedRandom` instance. The annotated result is `bytes`.
    """
    ...

class BufferedReader(BufferedIOBase, BinaryIO):
  """
  A buffered binary stream providing higher-level access to a readable, non seekable `RawIOBase` raw binary stream.  It inherits from
  """

  raw: _BufferedReaderStreamT
  """
  Read `value.raw` on a `BufferedReader` instance. The annotated type is `_BufferedReaderStreamT`.
  """

  def peek(self, size: int=0, /) -> bytes:
    """
    Return bytes from the stream without advancing the position. The number of bytes returned may be less or more than requested. If the underlying raw stream is non-blocking and the operation would block, returns empty bytes.
    """
    ...

  def seek(self, target: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(target, whence)` on a `BufferedReader` instance. The annotated result is `int`.
    """
    ...

  def truncate(self, pos: int | None=None, /) -> int:
    """
    Call `obj.truncate(pos)` on a `BufferedReader` instance. The annotated result is `int`.
    """
    ...

  def detach(self) -> RawIOBase:
    """
    Call `obj.detach()` on a `BufferedReader` instance. The annotated result is `RawIOBase`.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto(buffer)` on a `BufferedReader` instance. The annotated result is `int`.
    """
    ...

  def write(self, buffer: ReadableBuffer, /) -> int:
    """
    Call `obj.write(buffer)` on a `BufferedReader` instance. The annotated result is `int`.
    """
    ...

  def readinto1(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto1(buffer)` on a `BufferedReader` instance. The annotated result is `int`.
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes:
    """
    In `BufferedReader` this is the same as `io.BufferedIOBase.read`
    """
    ...

  def read1(self, size: int=-1, /) -> bytes:
    """
    In `BufferedReader` this is the same as `io.BufferedIOBase.read1`
    """
    ...

class BufferedRWPair(BufferedIOBase):
  """
  A buffered binary stream providing higher-level access to two non seekable
  """

  def peek(self, size: int=0, /) -> bytes:
    """
    Call `obj.peek(size)` on a `BufferedRWPair` instance. The annotated result is `bytes`.
    """
    ...

  def detach(self) -> RawIOBase:
    """
    Call `obj.detach()` on a `BufferedRWPair` instance. The annotated result is `RawIOBase`.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto(buffer)` on a `BufferedRWPair` instance. The annotated result is `int`.
    """
    ...

  def write(self, buffer: ReadableBuffer, /) -> int:
    """
    Call `obj.write(buffer)` on a `BufferedRWPair` instance. The annotated result is `int`.
    """
    ...

  def readinto1(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto1(buffer)` on a `BufferedRWPair` instance. The annotated result is `int`.
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes:
    """
    Call `obj.read(size)` on a `BufferedRWPair` instance. The annotated result is `bytes`.
    """
    ...

  def read1(self, size: int=-1, /) -> bytes:
    """
    Call `obj.read1(size)` on a `BufferedRWPair` instance. The annotated result is `bytes`.
    """
    ...

class BufferedWriter(BufferedIOBase, BinaryIO):
  """
  A buffered binary stream providing higher-level access to a writeable, non seekable `RawIOBase` raw binary stream.  It inherits from
  """

  raw: _BufferedWriterStreamT
  """
  Read `value.raw` on a `BufferedWriter` instance. The annotated type is `_BufferedWriterStreamT`.
  """

  def write(self, buffer: ReadableBuffer, /) -> int:
    """
    Write the `bytes-like object`, *b*, and return the number of bytes written.  When in non-blocking mode, a
    """
    ...

  def seek(self, target: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(target, whence)` on a `BufferedWriter` instance. The annotated result is `int`.
    """
    ...

  def truncate(self, pos: int | None=None, /) -> int:
    """
    Call `obj.truncate(pos)` on a `BufferedWriter` instance. The annotated result is `int`.
    """
    ...

  def detach(self) -> RawIOBase:
    """
    Call `obj.detach()` on a `BufferedWriter` instance. The annotated result is `RawIOBase`.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto(buffer)` on a `BufferedWriter` instance. The annotated result is `int`.
    """
    ...

  def readinto1(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto1(buffer)` on a `BufferedWriter` instance. The annotated result is `int`.
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes:
    """
    Call `obj.read(size)` on a `BufferedWriter` instance. The annotated result is `bytes`.
    """
    ...

  def read1(self, size: int=-1, /) -> bytes:
    """
    Call `obj.read1(size)` on a `BufferedWriter` instance. The annotated result is `bytes`.
    """
    ...

class BytesIO(BufferedIOBase, BinaryIO):
  """
  A binary stream using an in-memory bytes buffer.  It inherits from
  """

  name: Any
  """
  Read `value.name` on a `BytesIO` instance. The annotated type is `Any`.
  """

  def getvalue(self) -> bytes:
    """
    Return `bytes` containing the entire contents of the buffer.
    """
    ...

  def getbuffer(self) -> memoryview:
    """
    Call `obj.getbuffer()` on a `BytesIO` instance. The annotated result is `memoryview`.
    """
    ...

  def read1(self, size: int | None=-1, /) -> bytes:
    """
    In `BytesIO`, this is the same as `BufferedIOBase.read`.
    """
    ...

  def readlines(self, size: int | None=None, /) -> list[bytes]:
    """
    Call `obj.readlines(size)` on a `BytesIO` instance. The annotated result is `list[bytes]`.
    """
    ...

  def seek(self, pos: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(pos, whence)` on a `BytesIO` instance. The annotated result is `int`.
    """
    ...

  def detach(self) -> RawIOBase:
    """
    Call `obj.detach()` on a `BytesIO` instance. The annotated result is `RawIOBase`.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int:
    """
    Call `obj.readinto(buffer)` on a `BytesIO` instance. The annotated result is `int`.
    """
    ...

  def write(self, buffer: ReadableBuffer, /) -> int:
    """
    Call `obj.write(buffer)` on a `BytesIO` instance. The annotated result is `int`.
    """
    ...

  def readinto1(self, buffer: WriteableBuffer, /) -> int:
    """
    In `BytesIO`, this is the same as `BufferedIOBase.readinto`.
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes:
    """
    Call `obj.read(size)` on a `BytesIO` instance. The annotated result is `bytes`.
    """
    ...

class FileIO(RawIOBase, BinaryIO):
  """
  A raw binary stream representing an OS-level file containing bytes data.  It inherits from `RawIOBase` and implements its low-level access design. This means `RawIOBase.write` does not guarantee all bytes are written and `RawIOBase.read` may read less bytes than requested even when more bytes may be present in the underlying file. To get "write all" and "read at least" behavior, use `binary-io`.
  """

  mode: str
  """
  The mode as given in the constructor.
  """

  name: Any
  """
  The file name.  This is the file descriptor of the file when no name is given in the constructor.
  """

  closefd: bool
  """
  Read `value.closefd` on a `FileIO` instance. The annotated type is `bool`.
  """

  def seek(self, pos: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(pos, whence)` on a `FileIO` instance. The annotated result is `int`.
    """
    ...

  def read(self, size: int | None=-1, /) -> bytes | MaybeNone:
    """
    Call `obj.read(size)` on a `FileIO` instance. Check for `None` before using the result.
    """
    ...

  def readall(self) -> bytes:
    """
    Call `obj.readall()` on a `FileIO` instance. The annotated result is `bytes`.
    """
    ...

  def readinto(self, buffer: WriteableBuffer, /) -> int | MaybeNone:
    """
    Call `obj.readinto(buffer)` on a `FileIO` instance. Check for `None` before using the result.
    """
    ...

  def write(self, b: ReadableBuffer, /) -> int | MaybeNone:
    """
    Call `obj.write(b)` on a `FileIO` instance. Check for `None` before using the result.
    """
    ...

class IncrementalNewlineDecoder:
  """
  A helper codec that decodes newlines for `universal newlines` mode. It inherits from `codecs.IncrementalDecoder`.
  """

  def decode(self, input: ReadableBuffer | str, final: bool=False) -> str:
    """
    Call `obj.decode(input, final)` on a `IncrementalNewlineDecoder` instance. The annotated result is `str`.
    """
    ...

  newlines: str | tuple[str, ...] | None
  """
  Read `value.newlines` on a `IncrementalNewlineDecoder` instance. Handle `None` before using the value.
  """

  def getstate(self) -> tuple[bytes, int]:
    """
    Call `obj.getstate()` on a `IncrementalNewlineDecoder` instance. The annotated result is `tuple[bytes, int]`.
    """
    ...

  def reset(self) -> None:
    """
    Call `obj.reset()` on a `IncrementalNewlineDecoder` instance. The operation returns no value.
    """
    ...

  def setstate(self, state: tuple[bytes, int], /) -> None:
    """
    Call `obj.setstate(state)` on a `IncrementalNewlineDecoder` instance. The operation returns no value.
    """
    ...

class StringIO(TextIOBase, TextIO):
  """
  A text stream using an in-memory text buffer.  It inherits from
  """

  name: Any
  """
  Read `value.name` on a `StringIO` instance. The annotated type is `Any`.
  """

  def getvalue(self) -> str:
    """
    Return a `str` containing the entire contents of the buffer. Newlines are decoded as if by `TextIOBase.read`, although the stream position is not changed.
    """
    ...

  line_buffering: bool
  """
  Read `value.line_buffering` on a `StringIO` instance. The annotated type is `bool`.
  """

  def seek(self, pos: int, whence: int=0, /) -> int:
    """
    Call `obj.seek(pos, whence)` on a `StringIO` instance. The annotated result is `int`.
    """
    ...

  def truncate(self, pos: int | None=None, /) -> int:
    """
    Call `obj.truncate(pos)` on a `StringIO` instance. The annotated result is `int`.
    """
    ...

  encoding: str
  """
  Read `value.encoding` on a `StringIO` instance. The annotated type is `str`.
  """

  errors: str | None
  """
  Read `value.errors` on a `StringIO` instance. Handle `None` before using the value.
  """

  newlines: str | tuple[str, ...] | None
  """
  Read `value.newlines` on a `StringIO` instance. Handle `None` before using the value.
  """

  def detach(self) -> BinaryIO:
    """
    Call `obj.detach()` on a `StringIO` instance. The annotated result is `BinaryIO`.
    """
    ...

  def write(self, s: str, /) -> int:
    """
    Call `obj.write(s)` on a `StringIO` instance. The annotated result is `int`.
    """
    ...

  def writelines(self, lines: Iterable[str], /) -> None:
    """
    Call `obj.writelines(lines)` on a `StringIO` instance. The operation returns no value.
    """
    ...

  def readline(self, size: int=-1, /) -> str:
    """
    Call `obj.readline(size)` on a `StringIO` instance. The annotated result is `str`.
    """
    ...

  def readlines(self, hint: int=-1, /) -> list[str]:
    """
    Call `obj.readlines(hint)` on a `StringIO` instance. The annotated result is `list[str]`.
    """
    ...

  def read(self, size: int | None=-1, /) -> str:
    """
    Call `obj.read(size)` on a `StringIO` instance. The annotated result is `str`.
    """
    ...

class TextIOWrapper(TextIOBase, TextIO):
  """
  A buffered text stream providing higher-level access to a
  """

  buffer: _BufferT_co
  """
  Read `value.buffer` on a `TextIOWrapper` instance. The annotated type is `_BufferT_co`.
  """

  line_buffering: bool
  """
  Whether line buffering is enabled.
  """

  write_through: bool
  """
  Whether writes are passed immediately to the underlying binary buffer.
  """

  def reconfigure(self, *, encoding: str | None=None, errors: str | None=None, newline: str | None=None, line_buffering: bool | None=None, write_through: bool | None=None) -> None:
    """
    Reconfigure this text stream using new settings for *encoding*, *errors*, *newline*, *line_buffering* and *write_through*.
    """
    ...

  def readline(self, size: int=-1, /) -> str:
    """
    Call `obj.readline(size)` on a `TextIOWrapper` instance. The annotated result is `str`.
    """
    ...

  def detach(self) -> _BufferT_co:
    """
    Call `obj.detach()` on a `TextIOWrapper` instance. The annotated result is `_BufferT_co`.
    """
    ...

  def seek(self, cookie: int, whence: int=0, /) -> int:
    """
    Set the stream position. Return the new stream position as an `int`.
    """
    ...

  def truncate(self, pos: int | None=None, /) -> int:
    """
    Call `obj.truncate(pos)` on a `TextIOWrapper` instance. The annotated result is `int`.
    """
    ...

  encoding: str
  """
  Read `value.encoding` on a `TextIOWrapper` instance. The annotated type is `str`.
  """

  errors: str | None
  """
  Read `value.errors` on a `TextIOWrapper` instance. Handle `None` before using the value.
  """

  newlines: str | tuple[str, ...] | None
  """
  Read `value.newlines` on a `TextIOWrapper` instance. Handle `None` before using the value.
  """

  def write(self, s: str, /) -> int:
    """
    Call `obj.write(s)` on a `TextIOWrapper` instance. The annotated result is `int`.
    """
    ...

  def writelines(self, lines: Iterable[str], /) -> None:
    """
    Call `obj.writelines(lines)` on a `TextIOWrapper` instance. The operation returns no value.
    """
    ...

  def readlines(self, hint: int=-1, /) -> list[str]:
    """
    Call `obj.readlines(hint)` on a `TextIOWrapper` instance. The annotated result is `list[str]`.
    """
    ...

  def read(self, size: int | None=-1, /) -> str:
    """
    Call `obj.read(size)` on a `TextIOWrapper` instance. The annotated result is `str`.
    """
    ...

open: builtins.open
"""
Declared as `open = builtins.open`.
"""

def open_code(path: str) -> IO[bytes]:
  """
  Opens the provided file with mode `'rb'`. This function should be used when the intent is to treat the contents as executable code.
  """
  ...

def text_encoding(encoding: None, stacklevel: int=2, /) -> Literal['locale', 'utf-8']:
  """
  This is a helper function for callables that use `open` or
  """
  ...

def text_encoding(encoding: _S, stacklevel: int=2, /) -> _S:
  """
  This is a helper function for callables that use `open` or
  """
  ...
