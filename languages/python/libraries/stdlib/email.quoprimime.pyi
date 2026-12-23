"""
Quoted-printable content transfer encoding per RFCs 2045-2047.
"""

def header_check(octet: int) -> bool:
  """
  Return True if the octet should be escaped with header quopri.
  """
  ...

def body_check(octet: int) -> bool:
  """
  Return True if the octet should be escaped with body quopri.
  """
  ...

def header_length(bytearray: Iterable[int]) -> int:
  """
  Return a header quoted-printable encoding length.
  """
  ...

def body_length(bytearray: Iterable[int]) -> int:
  """
  Return a body quoted-printable encoding length.
  """
  ...

def unquote(s: str | bytes | bytearray) -> str:
  """
  Turn a string in the form =AB to the ASCII character with value 0xab
  """
  ...

def quote(c: str | bytes | bytearray) -> str:
  """
  Returns `_QUOPRI_MAP[ord(c)]`.
  """
  ...

def header_encode(header_bytes: bytes | bytearray, charset: str='iso-8859-1') -> str:
  """
  Encode a single header line with quoted-printable (like) encoding.
  """
  ...

def body_encode(body: str, maxlinelen: int=76, eol: str='\n') -> str:
  """
  Encode with quoted-printable, wrapping at maxlinelen characters.
  """
  ...

def decode(encoded: str, eol: str='\n') -> str:
  """
  Decode a quoted-printable string.
  """
  ...

def header_decode(s: str) -> str:
  """
  Decode a string encoded with RFC 2045 MIME header 'Q' encoding.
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
