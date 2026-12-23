"""
The functions in this module allow compression and decompression using the zlib library, which is based on GNU zip.
"""

DEFLATED: int
"""
Declared as `DEFLATED = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

DEF_MEM_LEVEL: int
"""
The default memory level for compression objects.
"""

DEF_BUF_SIZE: int
"""
Declared as `DEF_BUF_SIZE = 16384`. Use the symbolic name because values can differ between platforms or releases.
"""

MAX_WBITS: int
"""
The maximum window size, expressed as a power of 2. For example, if `!MAX_WBITS` is `15` it results in a window size of `32 KiB`.
"""

ZLIB_VERSION: str
"""
The version string of the zlib library that was used for building the module. This may be different from the zlib library actually used at runtime, which is available as `ZLIB_RUNTIME_VERSION`.
"""

ZLIB_RUNTIME_VERSION: str
"""
The version string of the zlib library actually loaded by the interpreter.
"""

Z_NO_COMPRESSION: int
"""
Declared as `Z_NO_COMPRESSION = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_PARTIAL_FLUSH: int
"""
Declared as `Z_PARTIAL_FLUSH = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_BEST_COMPRESSION: int
"""
Declared as `Z_BEST_COMPRESSION = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_BEST_SPEED: int
"""
Declared as `Z_BEST_SPEED = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_BLOCK: int
"""
Declared as `Z_BLOCK = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_DEFAULT_COMPRESSION: int
"""
Declared as `Z_DEFAULT_COMPRESSION = -1`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_DEFAULT_STRATEGY: int
"""
Declared as `Z_DEFAULT_STRATEGY = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_FILTERED: int
"""
Declared as `Z_FILTERED = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_FINISH: int
"""
Declared as `Z_FINISH = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_FIXED: int
"""
Declared as `Z_FIXED = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_FULL_FLUSH: int
"""
Declared as `Z_FULL_FLUSH = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_HUFFMAN_ONLY: int
"""
Declared as `Z_HUFFMAN_ONLY = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_NO_FLUSH: int
"""
Declared as `Z_NO_FLUSH = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_RLE: int
"""
Declared as `Z_RLE = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_SYNC_FLUSH: int
"""
Declared as `Z_SYNC_FLUSH = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

Z_TREES: int
"""
Declared as `Z_TREES = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

ZLIBNG_VERSION: str
"""
The version string of the zlib-ng library that was used for building the module if zlib-ng was used. When present, the `ZLIB_VERSION` and
"""

class error(Exception):
  """
  Common base class for all non-exit exceptions.
  """

def adler32(data: ReadableBuffer, value: int=1, /) -> int:
  """
  Compute an Adler-32 checksum of data.
  """
  ...

def adler32_combine(adler1: int, adler2: int, len2: int, /) -> int:
  """
  Combine checksums of two consecutive data blocks using the second block’s byte length. The result describes the concatenated data.
  """
  ...

def compress(data: ReadableBuffer, /, level: int=-1, wbits: int=15) -> bytes:
  """
  Returns a bytes object containing compressed data.
  """
  ...

def compress(data: ReadableBuffer, /, level: int=-1) -> bytes:
  """
  Returns a bytes object containing compressed data.
  """
  ...

def compressobj(level: int=-1, method: int=8, wbits: int=15, memLevel: int=8, strategy: int=0, zdict: ReadableBuffer | None=None) -> _Compress:
  """
  Return a compressor object.
  """
  ...

def crc32(data: ReadableBuffer, value: int=0, /) -> int:
  """
  Compute a CRC-32 checksum of data.
  """
  ...

def crc32_combine(crc1: int, crc2: int, len2: int, /) -> int:
  """
  Combine checksums of two consecutive data blocks using the second block’s byte length. The result describes the concatenated data.
  """
  ...

def decompress(data: ReadableBuffer, /, wbits: int=15, bufsize: int=16384) -> bytes:
  """
  Returns a bytes object containing the uncompressed data.
  """
  ...

def decompressobj(wbits: int=15, zdict: ReadableBuffer=b'') -> _Decompress:
  """
  Return a decompressor object.
  """
  ...
