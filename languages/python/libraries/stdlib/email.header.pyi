"""
Header encoding and decoding functionality.
"""

class Header:
  """
  Create a MIME-compliant header that can contain strings in different character sets.
  """

  def append(self, s: bytes | bytearray | str, charset: Charset | str | None=None, errors: str='strict') -> None:
    """
    Append a string to the MIME header.
    """
    ...

  def encode(self, splitchars: str=';, \t', maxlinelen: int | None=None, linesep: str='\n') -> str:
    """
    Encode a message header into an RFC-compliant format.
    """
    ...

def decode_header(header: Header | str) -> list[tuple[Any, Any | None]]:
  """
  Decode a message header value without converting charset.
  """
  ...

def make_header(decoded_seq: Iterable[tuple[bytes | bytearray | str, str | None]], maxlinelen: int | None=None, header_name: str | None=None, continuation_ws: str=' ') -> Header:
  """
  Create a Header from a sequence of pairs as returned by decode_header()
  """
  ...
