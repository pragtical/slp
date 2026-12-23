"""
Interface to the libbzip2 compression library.
"""

def compress(data: ReadableBuffer, compresslevel: int=9) -> bytes:
  """
  Compress a block of data.
  """
  ...

def decompress(data: ReadableBuffer) -> bytes:
  """
  Decompress a block of data.
  """
  ...

def open(filename: _ReadableFileobj, mode: _ReadBinaryMode='rb', compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> BZ2File:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

def open(filename: _ReadableFileobj, mode: _ReadTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

def open(filename: _WritableFileobj, mode: _WriteBinaryMode, compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> BZ2File:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

def open(filename: _WritableFileobj, mode: _WriteTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath, mode: _ReadBinaryMode | _WriteBinaryMode='rb', compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> BZ2File:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath, mode: _ReadTextMode | _WriteTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath | _ReadableFileobj | _WritableFileobj, mode: str, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> BZ2File | TextIOWrapper:
  """
  Open a bzip2-compressed file in binary or text mode.
  """
  ...

class BZ2File(BaseStream):
  """
  A file object providing transparent bzip2 (de)compression.
  """

  def read(self, size: int | None=-1) -> bytes:
    """
    Read up to size uncompressed bytes from the file.
    """
    ...

  def read1(self, size: int=-1) -> bytes:
    """
    Read up to size uncompressed bytes, while trying to avoid making multiple reads from the underlying stream. Reads up to a buffer's worth of data if size is negative.
    """
    ...

  def readline(self, size: SupportsIndex=-1) -> bytes:
    """
    Read a line of uncompressed bytes from the file.
    """
    ...

  def readinto(self, b: WriteableBuffer) -> int:
    """
    Read bytes into b.
    """
    ...

  def readlines(self, size: SupportsIndex=-1) -> list[bytes]:
    """
    Read a list of lines of uncompressed bytes from the file.
    """
    ...

  def peek(self, n: int=0) -> bytes:
    """
    Return buffered data without advancing the file position.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Change the file position.
    """
    ...

  def write(self, data: ReadableBuffer) -> int:
    """
    Write a byte string to the file.
    """
    ...

  def writelines(self, seq: Iterable[ReadableBuffer]) -> None:
    """
    Write a sequence of byte strings to the file.
    """
    ...

class BZ2Compressor:
  """
  Create a new compressor object. This object may be used to compress data incrementally. For one-shot compression, use the `compress` function instead.
  """

  def compress(self, data: ReadableBuffer, /) -> bytes:
    """
    Provide data to the compressor object. Returns a chunk of compressed data if possible, or an empty byte string otherwise.
    """
    ...

  def flush(self) -> bytes:
    """
    Finish the compression process. Returns the compressed data left in internal buffers.
    """
    ...

class BZ2Decompressor:
  """
  Create a new decompressor object. This object may be used to decompress data incrementally. For one-shot compression, use the `decompress` function instead.
  """

  def decompress(self, data: ReadableBuffer, max_length: int=-1) -> bytes:
    """
    Decompress *data* (a `bytes-like object`), returning uncompressed data as bytes. Some of *data* may be buffered internally, for use in later calls to `decompress`. The returned data should be concatenated with the output of any previous calls to `decompress`.
    """
    ...

  eof: bool
  """
  `True` if the end-of-stream marker has been reached.
  """

  needs_input: bool
  """
  `False` if the `.decompress` method can provide more decompressed data before requiring new uncompressed input.
  """

  unused_data: bytes
  """
  Data found after the end of the compressed stream.
  """
