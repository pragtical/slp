"""
Conversion between binary data and ASCII
"""

def a2b_uu(data: _AsciiBuffer, /) -> bytes:
  """
  Decode a line of uuencoded data.
  """
  ...

def b2a_uu(data: ReadableBuffer, /, *, backtick: bool=False) -> bytes:
  """
  Uuencode line of data.
  """
  ...

ASCII85_ALPHABET: bytes
"""
Reference `binascii.ASCII85_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'ASCII85_ALPHABET')` on other platforms.
"""

BINHEX_ALPHABET: bytes
"""
Reference `binascii.BINHEX_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'BINHEX_ALPHABET')` on other platforms.
"""

CRYPT_ALPHABET: bytes
"""
Reference `binascii.CRYPT_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'CRYPT_ALPHABET')` on other platforms.
"""

UU_ALPHABET: bytes
"""
Reference `binascii.UU_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'UU_ALPHABET')` on other platforms.
"""

BASE64_ALPHABET: bytes
"""
Reference `binascii.BASE64_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'BASE64_ALPHABET')` on other platforms.
"""

URLSAFE_BASE64_ALPHABET: bytes
"""
Reference `binascii.URLSAFE_BASE64_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'URLSAFE_BASE64_ALPHABET')` on other platforms.
"""

BASE32_ALPHABET: bytes
"""
Reference `binascii.BASE32_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'BASE32_ALPHABET')` on other platforms.
"""

BASE32HEX_ALPHABET: bytes
"""
Reference `binascii.BASE32HEX_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'BASE32HEX_ALPHABET')` on other platforms.
"""

BASE85_ALPHABET: bytes
"""
Reference `binascii.BASE85_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'BASE85_ALPHABET')` on other platforms.
"""

Z85_ALPHABET: bytes
"""
Reference `binascii.Z85_ALPHABET` by name instead of assuming a particular numeric value. Check availability with `hasattr(binascii, 'Z85_ALPHABET')` on other platforms.
"""

def a2b_base64(data: _AsciiBuffer, /, *, strict_mode: bool=False, alphabet: bytes=..., padded: bool=True, ignorechars: ReadableBuffer=..., canonical: bool=False) -> bytes:
  """
  Decode a line of base64 data.
  """
  ...

def b2a_base64(data: ReadableBuffer, /, *, newline: bool=True, alphabet: ReadableBuffer=..., padded: bool=True, wrapcol: int=0) -> bytes:
  """
  Base64-code line of data.
  """
  ...

def b2a_base32(data: ReadableBuffer, /, *, alphabet: ReadableBuffer=..., padded: bool=True, wrapcol: int=0) -> bytes:
  """
  B2a base32 using `binascii`. The result is returned as `bytes`.
  """
  ...

def a2b_base32(data: _AsciiBuffer, /, *, alphabet: bytes=..., padded: bool=True, ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  A2b base32 using `binascii`. The result is returned as `bytes`.
  """
  ...

def b2a_ascii85(data: ReadableBuffer, /, *, foldspaces: bool=False, wrapcol: int=0, pad: bool=False, adobe: bool=False) -> bytes:
  """
  B2a ascii85 using `binascii`. The result is returned as `bytes`.
  """
  ...

def a2b_ascii85(data: _AsciiBuffer, /, *, foldspaces: bool=False, adobe: bool=False, ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  A2b ascii85 using `binascii`. The result is returned as `bytes`.
  """
  ...

def b2a_base85(data: ReadableBuffer, /, *, alphabet: ReadableBuffer=..., pad: bool=False, wrapcol: int=0) -> bytes:
  """
  B2a base85 using `binascii`. The result is returned as `bytes`.
  """
  ...

def a2b_base85(data: _AsciiBuffer, /, *, alphabet: bytes=..., ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  A2b base85 using `binascii`. The result is returned as `bytes`.
  """
  ...

def a2b_base64(data: _AsciiBuffer, /, *, strict_mode: bool=False) -> bytes:
  """
  Decode a line of base64 data.
  """
  ...

def a2b_base64(data: _AsciiBuffer, /) -> bytes:
  """
  Decode a line of base64 data.
  """
  ...

def b2a_base64(data: ReadableBuffer, /, *, newline: bool=True) -> bytes:
  """
  Base64-code line of data.
  """
  ...

def a2b_qp(data: _AsciiBuffer, header: bool=False) -> bytes:
  """
  Decode a string of qp-encoded data.
  """
  ...

def b2a_qp(data: ReadableBuffer, quotetabs: bool=False, istext: bool=True, header: bool=False) -> bytes:
  """
  Encode a string using quoted-printable encoding.
  """
  ...

def a2b_hqx(data: _AsciiBuffer, /) -> bytes:
  """
  A2b hqx using `binascii`. The result is returned as `bytes`.
  """
  ...

def rledecode_hqx(data: ReadableBuffer, /) -> bytes:
  """
  Rledecode hqx using `binascii`. The result is returned as `bytes`.
  """
  ...

def rlecode_hqx(data: ReadableBuffer, /) -> bytes:
  """
  Rlecode hqx using `binascii`. The result is returned as `bytes`.
  """
  ...

def b2a_hqx(data: ReadableBuffer, /) -> bytes:
  """
  B2a hqx using `binascii`. The result is returned as `bytes`.
  """
  ...

def crc_hqx(data: ReadableBuffer, crc: int, /) -> int:
  """
  Compute CRC-CCITT incrementally.
  """
  ...

def crc32(data: ReadableBuffer, crc: int=0, /) -> int:
  """
  Compute CRC-32 incrementally.
  """
  ...

def b2a_hex(data: ReadableBuffer, sep: str | bytes=..., bytes_per_sep: int=1) -> bytes:
  """
  Hexadecimal representation of binary data.
  """
  ...

def hexlify(data: ReadableBuffer, sep: str | bytes=..., bytes_per_sep: int=1) -> bytes:
  """
  Hexadecimal representation of binary data.
  """
  ...

def a2b_hex(hexstr: _AsciiBuffer, /, *, ignorechars: ReadableBuffer=b'') -> bytes:
  """
  Binary data of hexadecimal representation.
  """
  ...

def unhexlify(hexstr: _AsciiBuffer, /, *, ignorechars: ReadableBuffer=b'') -> bytes:
  """
  Binary data of hexadecimal representation.
  """
  ...

def a2b_hex(hexstr: _AsciiBuffer, /) -> bytes:
  """
  Binary data of hexadecimal representation.
  """
  ...

def unhexlify(hexstr: _AsciiBuffer, /) -> bytes:
  """
  Binary data of hexadecimal representation.
  """
  ...

class Error(ValueError):
  """
  Inappropriate argument value (of correct type).
  """

class Incomplete(Exception):
  """
  Common base class for all non-exit exceptions.
  """
