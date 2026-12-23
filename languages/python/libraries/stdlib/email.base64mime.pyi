"""
Base64 content transfer encoding per RFCs 2045-2047.
"""

def header_length(bytearray: str | bytes | bytearray) -> int:
  """
  Return the length of s when it is encoded with base64.
  """
  ...

def header_encode(header_bytes: str | ReadableBuffer, charset: str='iso-8859-1') -> str:
  """
  Encode a single header line with Base64 encoding in a given charset.
  """
  ...

def body_encode(s: bytes | bytearray, maxlinelen: int=76, eol: str='\n') -> str:
  """
  Encode a string with base64.
  """
  ...

def decode(string: str | ReadableBuffer) -> bytes:
  """
  Decode a raw base64 string, returning a bytes object.
  """
  ...

body_decode: decode
"""
Declared as `body_decode = decode`.
"""

decodestring: decode
"""
Declared as `decodestring = decode`.
"""
