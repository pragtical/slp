"""
Import `compression.zlib` to access `DEFLATED`, `DEF_MEM_LEVEL`, `DEF_BUF_SIZE`, `MAX_WBITS`.
"""

DEFLATED: int
"""
Declared as `DEFLATED = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

DEF_MEM_LEVEL: int
"""
Reference `compression.zlib.DEF_MEM_LEVEL` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.zlib, 'DEF_MEM_LEVEL')` on other platforms.
"""

DEF_BUF_SIZE: int
"""
Declared as `DEF_BUF_SIZE = 16384`. Use the symbolic name because values can differ between platforms or releases.
"""

MAX_WBITS: int
"""
Reference `compression.zlib.MAX_WBITS` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.zlib, 'MAX_WBITS')` on other platforms.
"""

ZLIB_VERSION: str
"""
Reference `compression.zlib.ZLIB_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.zlib, 'ZLIB_VERSION')` on other platforms.
"""

ZLIB_RUNTIME_VERSION: str
"""
Reference `compression.zlib.ZLIB_RUNTIME_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.zlib, 'ZLIB_RUNTIME_VERSION')` on other platforms.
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
Reference `compression.zlib.ZLIBNG_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(compression.zlib, 'ZLIBNG_VERSION')` on other platforms.
"""

class error(Exception):
  """
  Use `compression.zlib.error` in annotations or in `isinstance(value, compression.zlib.error)` for runtime classes. Base types: `Exception`.
  """

def adler32(data: ReadableBuffer, value: int=1, /) -> int:
  """
  Call `compression.zlib.adler32(data, value)`. The annotated result is `int`.
  """
  ...

def adler32_combine(adler1: int, adler2: int, len2: int, /) -> int:
  """
  Call `compression.zlib.adler32_combine(adler1, adler2, len2)`. The annotated result is `int`.
  """
  ...

def compress(data: ReadableBuffer, /, level: int=-1, wbits: int=15) -> bytes:
  """
  Call `compression.zlib.compress(data, level, wbits)`. The annotated result is `bytes`.
  """
  ...

def compress(data: ReadableBuffer, /, level: int=-1) -> bytes:
  """
  Call `compression.zlib.compress(data, level)`. The annotated result is `bytes`.
  """
  ...

def compressobj(level: int=-1, method: int=8, wbits: int=15, memLevel: int=8, strategy: int=0, zdict: ReadableBuffer | None=None) -> _Compress:
  """
  Call `compression.zlib.compressobj(level, method, wbits, memLevel, strategy, zdict)`. The annotated result is `_Compress`.
  """
  ...

def crc32(data: ReadableBuffer, value: int=0, /) -> int:
  """
  Call `compression.zlib.crc32(data, value)`. The annotated result is `int`.
  """
  ...

def crc32_combine(crc1: int, crc2: int, len2: int, /) -> int:
  """
  Call `compression.zlib.crc32_combine(crc1, crc2, len2)`. The annotated result is `int`.
  """
  ...

def decompress(data: ReadableBuffer, /, wbits: int=15, bufsize: int=16384) -> bytes:
  """
  Call `compression.zlib.decompress(data, wbits, bufsize)`. The annotated result is `bytes`.
  """
  ...

def decompressobj(wbits: int=15, zdict: ReadableBuffer=b'') -> _Decompress:
  """
  Call `compression.zlib.decompressobj(wbits, zdict)`. The annotated result is `_Decompress`.
  """
  ...
