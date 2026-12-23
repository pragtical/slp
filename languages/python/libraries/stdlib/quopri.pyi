"""
Conversions to/from quoted-printable transport encoding as per RFC 1521.
"""

def encode(input: _Input, output: SupportsWrite[bytes], quotetabs: int, header: bool=False) -> None:
  """
  Read 'input', apply quoted-printable encoding, and write to 'output'.
  """
  ...

def encodestring(s: ReadableBuffer, quotetabs: bool=False, header: bool=False) -> bytes:
  """
  Like `encode`, except that it accepts a source `bytes` and returns the corresponding encoded `bytes`. By default, it sends a `False` value to *quotetabs* parameter of the `encode` function.
  """
  ...

def decode(input: _Input, output: SupportsWrite[bytes], header: bool=False) -> None:
  """
  Read 'input', apply quoted-printable decoding, and write to 'output'. 'input' and 'output' are binary file objects. If 'header' is true, decode underscore as space (per RFC 1522).
  """
  ...

def decodestring(s: str | ReadableBuffer, header: bool=False) -> bytes:
  """
  Like `decode`, except that it accepts a source `bytes` and returns the corresponding decoded `bytes`.
  """
  ...
