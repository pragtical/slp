"""
Import `compression.bz2` to access `compress`, `decompress`, `open`, `open`.
"""

def compress(data: ReadableBuffer, compresslevel: int=9) -> bytes:
  """
  Call `compression.bz2.compress(data, compresslevel)`. The annotated result is `bytes`.
  """
  ...

def decompress(data: ReadableBuffer) -> bytes:
  """
  Call `compression.bz2.decompress(data)`. The annotated result is `bytes`.
  """
  ...

def open(filename: _ReadableFileobj, mode: _ReadBinaryMode='rb', compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> BZ2File:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `BZ2File`.
  """
  ...

def open(filename: _ReadableFileobj, mode: _ReadTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `TextIOWrapper`.
  """
  ...

def open(filename: _WritableFileobj, mode: _WriteBinaryMode, compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> BZ2File:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `BZ2File`.
  """
  ...

def open(filename: _WritableFileobj, mode: _WriteTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `TextIOWrapper`.
  """
  ...

def open(filename: StrOrBytesPath, mode: _ReadBinaryMode | _WriteBinaryMode='rb', compresslevel: int=9, encoding: None=None, errors: None=None, newline: None=None) -> BZ2File:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `BZ2File`.
  """
  ...

def open(filename: StrOrBytesPath, mode: _ReadTextMode | _WriteTextMode, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `TextIOWrapper`.
  """
  ...

def open(filename: StrOrBytesPath | _ReadableFileobj | _WritableFileobj, mode: str, compresslevel: int=9, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> BZ2File | TextIOWrapper:
  """
  Call `compression.bz2.open(filename, mode, compresslevel, encoding, errors, newline)`. The annotated result is `BZ2File | TextIOWrapper`.
  """
  ...

class BZ2File(BaseStream):
  """
  Use `compression.bz2.BZ2File` in annotations or in `isinstance(value, compression.bz2.BZ2File)` for runtime classes. Base types: `BaseStream`.
  """

  def read(self, size: int | None=-1) -> bytes:
    """
    Call `obj.read(size)` on a `BZ2File` instance. The annotated result is `bytes`.
    """
    ...

  def read1(self, size: int=-1) -> bytes:
    """
    Call `obj.read1(size)` on a `BZ2File` instance. The annotated result is `bytes`.
    """
    ...

  def readline(self, size: SupportsIndex=-1) -> bytes:
    """
    Call `obj.readline(size)` on a `BZ2File` instance. The annotated result is `bytes`.
    """
    ...

  def readinto(self, b: WriteableBuffer) -> int:
    """
    Call `obj.readinto(b)` on a `BZ2File` instance. The annotated result is `int`.
    """
    ...

  def readlines(self, size: SupportsIndex=-1) -> list[bytes]:
    """
    Call `obj.readlines(size)` on a `BZ2File` instance. The annotated result is `list[bytes]`.
    """
    ...

  def peek(self, n: int=0) -> bytes:
    """
    Call `obj.peek(n)` on a `BZ2File` instance. The annotated result is `bytes`.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Call `obj.seek(offset, whence)` on a `BZ2File` instance. The annotated result is `int`.
    """
    ...

  def write(self, data: ReadableBuffer) -> int:
    """
    Call `obj.write(data)` on a `BZ2File` instance. The annotated result is `int`.
    """
    ...

  def writelines(self, seq: Iterable[ReadableBuffer]) -> None:
    """
    Call `obj.writelines(seq)` on a `BZ2File` instance. The operation returns no value.
    """
    ...

class BZ2Compressor:
  """
  Use `compression.bz2.BZ2Compressor` in annotations or in `isinstance(value, compression.bz2.BZ2Compressor)` for runtime classes.
  """

  def compress(self, data: ReadableBuffer, /) -> bytes:
    """
    Call `obj.compress(data)` on a `BZ2Compressor` instance. The annotated result is `bytes`.
    """
    ...

  def flush(self) -> bytes:
    """
    Call `obj.flush()` on a `BZ2Compressor` instance. The annotated result is `bytes`.
    """
    ...

class BZ2Decompressor:
  """
  Use `compression.bz2.BZ2Decompressor` in annotations or in `isinstance(value, compression.bz2.BZ2Decompressor)` for runtime classes.
  """

  def decompress(self, data: ReadableBuffer, max_length: int=-1) -> bytes:
    """
    Call `obj.decompress(data, max_length)` on a `BZ2Decompressor` instance. The annotated result is `bytes`.
    """
    ...

  eof: bool
  """
  Read `value.eof` on a `BZ2Decompressor` instance. The annotated type is `bool`.
  """

  needs_input: bool
  """
  Read `value.needs_input` on a `BZ2Decompressor` instance. The annotated type is `bool`.
  """

  unused_data: bytes
  """
  Read `value.unused_data` on a `BZ2Decompressor` instance. The annotated type is `bytes`.
  """
