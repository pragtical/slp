"""
Base16, Base32, Base64 (RFC 4648), Base85 and Ascii85 data encodings
"""

def b64encode(s: ReadableBuffer, altchars: ReadableBuffer | None=None, *, padded: bool=True, wrapcol: int=0) -> bytes:
  """
  Encode the bytes-like object s using Base64 and return a bytes object.
  """
  ...

def b64decode(s: str | ReadableBuffer, altchars: str | ReadableBuffer | None=None, validate: bool=..., *, padded: bool=True, ignorechars: ReadableBuffer=..., canonical: bool=False) -> bytes:
  """
  Decode the Base64 encoded bytes-like object or ASCII string s.
  """
  ...

def b64encode(s: ReadableBuffer, altchars: ReadableBuffer | None=None) -> bytes:
  """
  Encode the bytes-like object s using Base64 and return a bytes object.
  """
  ...

def b64decode(s: str | ReadableBuffer, altchars: str | ReadableBuffer | None=None, validate: bool=False) -> bytes:
  """
  Decode the Base64 encoded bytes-like object or ASCII string s.
  """
  ...

def standard_b64encode(s: ReadableBuffer) -> bytes:
  """
  Encode bytes-like object s using the standard Base64 alphabet.
  """
  ...

def standard_b64decode(s: str | ReadableBuffer) -> bytes:
  """
  Decode bytes encoded with the standard Base64 alphabet.
  """
  ...

def urlsafe_b64encode(s: ReadableBuffer, *, padded: bool=True) -> bytes:
  """
  Encode bytes using the URL- and filesystem-safe Base64 alphabet.
  """
  ...

def urlsafe_b64decode(s: str | ReadableBuffer, *, padded: bool=False) -> bytes:
  """
  Decode bytes using the URL- and filesystem-safe Base64 alphabet.
  """
  ...

def b32encode(s: ReadableBuffer, *, padded: bool=True, wrapcol: int=0) -> bytes:
  """
  Encode the bytes-like objects using base32 and return a bytes object.
  """
  ...

def b32decode(s: str | ReadableBuffer, casefold: bool=False, map01: str | ReadableBuffer | None=None, *, padded: bool=True, ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  Decode the base32 encoded bytes-like object or ASCII string s.
  """
  ...

def b16encode(s: ReadableBuffer, *, wrapcol: int=0) -> bytes:
  """
  Encode the bytes-like object s using Base16 and return a bytes object.
  """
  ...

def b16decode(s: str | ReadableBuffer, casefold: bool=False, *, ignorechars: ReadableBuffer=b'') -> bytes:
  """
  Decode the Base16 encoded bytes-like object or ASCII string s.
  """
  ...

def urlsafe_b64encode(s: ReadableBuffer) -> bytes:
  """
  Encode bytes using the URL- and filesystem-safe Base64 alphabet.
  """
  ...

def urlsafe_b64decode(s: str | ReadableBuffer) -> bytes:
  """
  Decode bytes using the URL- and filesystem-safe Base64 alphabet.
  """
  ...

def b32encode(s: ReadableBuffer) -> bytes:
  """
  Encode the bytes-like objects using base32 and return a bytes object.
  """
  ...

def b32decode(s: str | ReadableBuffer, casefold: bool=False, map01: str | ReadableBuffer | None=None) -> bytes:
  """
  Decode the base32 encoded bytes-like object or ASCII string s.
  """
  ...

def b16encode(s: ReadableBuffer) -> bytes:
  """
  Encode the bytes-like object s using Base16 and return a bytes object.
  """
  ...

def b16decode(s: str | ReadableBuffer, casefold: bool=False) -> bytes:
  """
  Decode the Base16 encoded bytes-like object or ASCII string s.
  """
  ...

def b32hexencode(s: ReadableBuffer, *, padded: bool=True, wrapcol: int=0) -> bytes:
  """
  Encode the bytes-like objects using base32hex and return a bytes object.
  """
  ...

def b32hexdecode(s: str | ReadableBuffer, casefold: bool=False, *, padded: bool=True, ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  Decode the base32hex encoded bytes-like object or ASCII string s.
  """
  ...

def b32hexencode(s: ReadableBuffer) -> bytes:
  """
  Encode the bytes-like objects using base32hex and return a bytes object.
  """
  ...

def b32hexdecode(s: str | ReadableBuffer, casefold: bool=False) -> bytes:
  """
  Decode the base32hex encoded bytes-like object or ASCII string s.
  """
  ...

def a85encode(b: ReadableBuffer, *, foldspaces: bool=False, wrapcol: int=0, pad: bool=False, adobe: bool=False) -> bytes:
  """
  Encode bytes-like object b using Ascii85 and return a bytes object.
  """
  ...

def a85decode(b: str | ReadableBuffer, *, foldspaces: bool=False, adobe: bool=False, ignorechars: bytearray | bytes=b' \t\n\r\x0b', canonical: bool=False) -> bytes:
  """
  Decode the Ascii85 encoded bytes-like object or ASCII string b.
  """
  ...

def b85encode(b: ReadableBuffer, pad: bool=False, *, wrapcol: int=0) -> bytes:
  """
  Encode bytes-like object b in base85 format and return a bytes object.
  """
  ...

def b85decode(b: str | ReadableBuffer, *, ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  Decode the base85-encoded bytes-like object or ASCII string b
  """
  ...

def a85decode(b: str | ReadableBuffer, *, foldspaces: bool=False, adobe: bool=False, ignorechars: bytearray | bytes=b' \t\n\r\x0b') -> bytes:
  """
  Decode the Ascii85 encoded bytes-like object or ASCII string b.
  """
  ...

def b85encode(b: ReadableBuffer, pad: bool=False) -> bytes:
  """
  Encode bytes-like object b in base85 format and return a bytes object.
  """
  ...

def b85decode(b: str | ReadableBuffer) -> bytes:
  """
  Decode the base85-encoded bytes-like object or ASCII string b
  """
  ...

def decode(input: SupportsNoArgReadline[bytes], output: SupportsWrite[bytes]) -> None:
  """
  Decode a file; input and output are binary files.
  """
  ...

def encode(input: SupportsRead[bytes], output: SupportsWrite[bytes]) -> None:
  """
  Encode a file; input and output are binary files.
  """
  ...

def encodebytes(s: ReadableBuffer) -> bytes:
  """
  Encode a bytestring into a bytes object containing multiple lines of base-64 data.
  """
  ...

def decodebytes(s: ReadableBuffer) -> bytes:
  """
  Decode a bytestring of base-64 data into a bytes object.
  """
  ...

def z85encode(s: ReadableBuffer, pad: bool=False, *, wrapcol: int=0) -> bytes:
  """
  Encode bytes-like object b in z85 format and return a bytes object.
  """
  ...

def z85decode(s: str | ReadableBuffer, *, ignorechars: ReadableBuffer=b'', canonical: bool=False) -> bytes:
  """
  Decode the z85-encoded bytes-like object or ASCII string b
  """
  ...

def z85encode(s: ReadableBuffer) -> bytes:
  """
  Encode bytes-like object b in z85 format and return a bytes object.
  """
  ...

def z85decode(s: str | ReadableBuffer) -> bytes:
  """
  Decode the z85-encoded bytes-like object or ASCII string b
  """
  ...
