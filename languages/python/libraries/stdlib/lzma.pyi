"""
Interface to the liblzma compression library.
"""

class LZMAFile(BaseStream):
  """
  A file object providing transparent LZMA (de)compression.
  """

  def peek(self, size: int=-1) -> bytes:
    """
    Return buffered data without advancing the file position.
    """
    ...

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

  def readline(self, size: int | None=-1) -> bytes:
    """
    Read a line of uncompressed bytes from the file.
    """
    ...

  def write(self, data: ReadableBuffer) -> int:
    """
    Write a bytes object to the file.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> int:
    """
    Change the file position.
    """
    ...

def open(filename: _PathOrFile, mode: Literal['r', 'rb']='rb', *, format: int | None=None, check: Literal[-1]=-1, preset: None=None, filters: _FilterChain | None=None, encoding: None=None, errors: None=None, newline: None=None) -> LZMAFile:
  """
  Open an LZMA-compressed file in binary or text mode.
  """
  ...

def open(filename: _PathOrFile, mode: _OpenBinaryWritingMode, *, format: int | None=None, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None, encoding: None=None, errors: None=None, newline: None=None) -> LZMAFile:
  """
  Open an LZMA-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath, mode: Literal['rt'], *, format: int | None=None, check: Literal[-1]=-1, preset: None=None, filters: _FilterChain | None=None, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Open an LZMA-compressed file in binary or text mode.
  """
  ...

def open(filename: StrOrBytesPath, mode: _OpenTextWritingMode, *, format: int | None=None, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
  """
  Open an LZMA-compressed file in binary or text mode.
  """
  ...

def open(filename: _PathOrFile, mode: str, *, format: int | None=None, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> LZMAFile | TextIOWrapper:
  """
  Open an LZMA-compressed file in binary or text mode.
  """
  ...

def compress(data: ReadableBuffer, format: int=1, check: int=-1, preset: int | None=None, filters: _FilterChain | None=None) -> bytes:
  """
  Compress a block of data.
  """
  ...

def decompress(data: ReadableBuffer, format: int=0, memlimit: int | None=None, filters: _FilterChain | None=None) -> bytes:
  """
  Decompress a block of data.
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
The LZMA1 and LZMA2 compression filters.  `FILTER_LZMA1` is for use with `FORMAT_ALONE`, while `FILTER_LZMA2` is for use with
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
A flag that may be bitwise OR-ed with a preset level (`0` to `9`) to select a slower but more thorough variant of that preset.
"""

class LZMACompressor:
  """
  Create a compressor object, which can be used to compress data incrementally.
  """

  def compress(self, data: ReadableBuffer, /) -> bytes:
    """
    Compress *data* (a `bytes` object), returning a `bytes` object containing compressed data for at least part of the input. Some of *data* may be buffered internally, for use in later calls to
    """
    ...

  def flush(self) -> bytes:
    """
    Finish the compression process, returning a `bytes` object containing any data stored in the compressor's internal buffers.
    """
    ...

class LZMADecompressor:
  """
  Create a decompressor object, which can be used to decompress data incrementally.
  """

  def decompress(self, data: ReadableBuffer, max_length: int=-1) -> bytes:
    """
    Decompress *data* (a `bytes-like object`), returning uncompressed data as bytes. Some of *data* may be buffered internally, for use in later calls to `decompress`. The returned data should be concatenated with the output of any previous calls to `decompress`.
    """
    ...

  check: int
  """
  The ID of the integrity check used by the input stream. This may be
  """

  eof: bool
  """
  `True` if the end-of-stream marker has been reached.
  """

  unused_data: bytes
  """
  Data found after the end of the compressed stream.
  """

  needs_input: bool
  """
  `False` if the `.decompress` method can provide more decompressed data before requiring new uncompressed input.
  """

class LZMAError(Exception):
  """
  This exception is raised when an error occurs during compression or decompression, or while initializing the compressor/decompressor state.
  """

def is_check_supported(check_id: int, /) -> bool:
  """
  Return `True` if the given integrity check is supported on this system.
  """
  ...
