"""
Import `compression.lzma` to access `LZMAFile`, `open`, `open`, `open`.
"""

class LZMAFile(BaseStream):
  """
  Use `compression.lzma.LZMAFile` in annotations or in `isinstance(value, compression.lzma.LZMAFile)` for runtime classes. Base types: `BaseStream`.
  """

  def peek(self, size: int=-1) -> bytes:
    """
    Call `obj.peek(size)` on a `LZMAFile` instance. The annotated result is `bytes`.
    """
    ...

  def read(self, size: int | None=-1) -> bytes:
    """
    Call `obj.read(size)` on a `LZMAFile` instance. The annotated result is `bytes`.
    """
    ...

  def read1(self, size: int=-1) -> bytes:
    """
    Call `obj.read1(size)` on a `LZMAFile` instance. The annotated result is `bytes`.
    """
    ...

  def readline(self, size: int | None=-1) -> bytes:
    """
    Call `obj.readline(size)` on a `LZMAFile` instance. The annotated result is `bytes`.
    """
    ...

  def write(self, data: ReadableBuffer) -> int:
    """
    Call `obj.write(data)` on a `LZMAFile` instance. The annotated result is `int`.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Call `obj.seek(offset, whence)` on a `LZMAFile` instance. The annotated result is `int`.
    """
    ...

def open(filename: _PathOrFile, mode: Literal['r', 'rb']='rb', *, format: int | None=None, check: Literal[-1]=-1, preset: None=None, filters: _FilterChain | None=None, encoding: None=None, errors: None=None, newline: None=None) -> LZMAFile:
  """
  Call `compression.lzma.open(filename, mode, format, check, preset, filters, encoding, errors, newline)`. The annotated result is `LZMAFile`.
  """
  ...

def open(filename: _PathOrFile, mode: _OpenBinaryWritingMode, *, format: int | None=None, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None, encoding: None=None, errors: None=None, newline: None=None) -> LZMAFile:
  """
  Call `compression.lzma.open(filename, mode, format, check, preset, filters, encoding, errors, newline)`. The annotated result is `LZMAFile`.
  """
  ...

def open(filename: StrOrBytesPath, mode: Literal['rt'], *, format: int | None=None, check: Literal[-1]=-1, preset: None=None, filters: _FilterChain | None=None, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Call `compression.lzma.open(filename, mode, format, check, preset, filters, encoding, errors, newline)`. The annotated result is `TextIOWrapper`.
  """
  ...

def open(filename: StrOrBytesPath, mode: _OpenTextWritingMode, *, format: int | None=None, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Call `compression.lzma.open(filename, mode, format, check, preset, filters, encoding, errors, newline)`. The annotated result is `TextIOWrapper`.
  """
  ...

def open(filename: _PathOrFile, mode: str, *, format: int | None=None, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> LZMAFile | TextIOWrapper:
  """
  Call `compression.lzma.open(filename, mode, format, check, preset, filters, encoding, errors, newline)`. The annotated result is `LZMAFile | TextIOWrapper`.
  """
  ...

def compress(data: ReadableBuffer, format: int=1, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None) -> bytes:
  """
  Call `compression.lzma.compress(data, format, check, preset, filters)`. The annotated result is `bytes`.
  """
  ...

def decompress(data: ReadableBuffer, format: int=0, memlimit: int | None=None, filters: _FilterChain | None=None) -> bytes:
  """
  Call `compression.lzma.decompress(data, format, memlimit, filters)`. The annotated result is `bytes`.
  """
  ...

CHECK_CRC32: int
"""
Declared as `CHECK_CRC32 = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

CHECK_CRC64: int
"""
Declared as `CHECK_CRC64 = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

CHECK_ID_MAX: int
"""
Declared as `CHECK_ID_MAX = 15`. Use the symbolic name because values can differ between platforms or releases.
"""

CHECK_NONE: int
"""
Declared as `CHECK_NONE = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

CHECK_SHA256: int
"""
Declared as `CHECK_SHA256 = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

CHECK_UNKNOWN: int
"""
Declared as `CHECK_UNKNOWN = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_ARM: int
"""
Declared as `FILTER_ARM = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_ARMTHUMB: int
"""
Declared as `FILTER_ARMTHUMB = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_DELTA: int
"""
Declared as `FILTER_DELTA = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_IA64: int
"""
Declared as `FILTER_IA64 = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_LZMA1: int
"""
Reference `compression.lzma.FILTER_LZMA1` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.lzma, 'FILTER_LZMA1')` on other platforms.
"""

FILTER_LZMA2: int
"""
Declared as `FILTER_LZMA2 = 33`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_POWERPC: int
"""
Declared as `FILTER_POWERPC = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_SPARC: int
"""
Declared as `FILTER_SPARC = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_X86: int
"""
Declared as `FILTER_X86 = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

FORMAT_ALONE: int
"""
Declared as `FORMAT_ALONE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

FORMAT_AUTO: int
"""
Declared as `FORMAT_AUTO = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

FORMAT_RAW: int
"""
Declared as `FORMAT_RAW = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

FORMAT_XZ: int
"""
Declared as `FORMAT_XZ = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

MF_BT2: int
"""
Declared as `MF_BT2 = 18`. Use the symbolic name because values can differ between platforms or releases.
"""

MF_BT3: int
"""
Declared as `MF_BT3 = 19`. Use the symbolic name because values can differ between platforms or releases.
"""

MF_BT4: int
"""
Declared as `MF_BT4 = 20`. Use the symbolic name because values can differ between platforms or releases.
"""

MF_HC3: int
"""
Declared as `MF_HC3 = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

MF_HC4: int
"""
Declared as `MF_HC4 = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

MODE_FAST: int
"""
Declared as `MODE_FAST = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

MODE_NORMAL: int
"""
Declared as `MODE_NORMAL = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

PRESET_DEFAULT: int
"""
Declared as `PRESET_DEFAULT = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

PRESET_EXTREME: int
"""
Reference `compression.lzma.PRESET_EXTREME` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.lzma, 'PRESET_EXTREME')` on other platforms.
"""

class LZMACompressor:
  """
  Use `compression.lzma.LZMACompressor` in annotations or in `isinstance(value, compression.lzma.LZMACompressor)` for runtime classes.
  """

  def compress(self, data: ReadableBuffer, /) -> bytes:
    """
    Call `obj.compress(data)` on a `LZMACompressor` instance. The annotated result is `bytes`.
    """
    ...

  def flush(self) -> bytes:
    """
    Call `obj.flush()` on a `LZMACompressor` instance. The annotated result is `bytes`.
    """
    ...

class LZMADecompressor:
  """
  Use `compression.lzma.LZMADecompressor` in annotations or in `isinstance(value, compression.lzma.LZMADecompressor)` for runtime classes.
  """

  def decompress(self, data: ReadableBuffer, max_length: int=-1) -> bytes:
    """
    Call `obj.decompress(data, max_length)` on a `LZMADecompressor` instance. The annotated result is `bytes`.
    """
    ...

  check: int
  """
  Read `value.check` on a `LZMADecompressor` instance. The annotated type is `int`.
  """

  eof: bool
  """
  Read `value.eof` on a `LZMADecompressor` instance. The annotated type is `bool`.
  """

  unused_data: bytes
  """
  Read `value.unused_data` on a `LZMADecompressor` instance. The annotated type is `bytes`.
  """

  needs_input: bool
  """
  Read `value.needs_input` on a `LZMADecompressor` instance. The annotated type is `bool`.
  """

class LZMAError(Exception):
  """
  Use `compression.lzma.LZMAError` in annotations or in `isinstance(value, compression.lzma.LZMAError)` for runtime classes. Base types: `Exception`.
  """

def is_check_supported(check_id: int, /) -> bool:
  """
  Call `compression.lzma.is_check_supported(check_id)`. The annotated result is `bool`.
  """
  ...
