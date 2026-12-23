"""
-----------------------------------------------.
"""

QP: int
"""
Declared as `QP = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

BASE64: int
"""
Declared as `BASE64 = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SHORTEST: int
"""
Declared as `SHORTEST = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

RFC2047_CHROME_LEN: int
"""
Declared as `RFC2047_CHROME_LEN = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_CHARSET: str
"""
Declared as `DEFAULT_CHARSET = 'us-ascii'`. Use the symbolic name because values can differ between platforms or releases.
"""

UNKNOWN8BIT: str
"""
Declared as `UNKNOWN8BIT = 'unknown-8bit'`. Use the symbolic name because values can differ between platforms or releases.
"""

EMPTYSTRING: str
"""
Declared as `EMPTYSTRING = ''`. Use the symbolic name because values can differ between platforms or releases.
"""

CHARSETS: dict[str, tuple[int | None, int | None, str | None]]
"""
Reference `email.charset.CHARSETS` by name instead of assuming a particular numeric value. Check availability with `hasattr(email.charset, 'CHARSETS')` on other platforms.
"""

ALIASES: dict[str, str]
"""
Reference `email.charset.ALIASES` by name instead of assuming a particular numeric value. Check availability with `hasattr(email.charset, 'ALIASES')` on other platforms.
"""

CODEC_MAP: dict[str, str | None]
"""
Reference `email.charset.CODEC_MAP` by name instead of assuming a particular numeric value. Check availability with `hasattr(email.charset, 'CODEC_MAP')` on other platforms.
"""

class Charset:
  """
  Map character sets to their email properties.
  """

  input_charset: str
  """
  The initial character set specified.  Common aliases are converted to their *official* email names (e.g. `latin_1` is converted to `iso-8859-1`).  Defaults to 7-bit `us-ascii`.
  """

  header_encoding: int
  """
  If the character set must be encoded before it can be used in an email header, this attribute will be set to `charset.QP` (for quoted-printable), `charset.BASE64` (for base64 encoding), or `charset.SHORTEST` for the shortest of QP or BASE64 encoding. Otherwise, it will be `None`.
  """

  body_encoding: int
  """
  Same as *header_encoding*, but describes the encoding for the mail message's body, which indeed may be different than the header encoding. `charset.SHORTEST` is not allowed for *body_encoding*.
  """

  output_charset: str | None
  """
  Some character sets must be converted before they can be used in email headers or bodies.  If the *input_charset* is one of them, this attribute will contain the name of the character set output will be converted to. Otherwise, it will be `None`.
  """

  input_codec: str | None
  """
  The name of the Python codec used to convert the *input_charset* to Unicode.  If no conversion codec is necessary, this attribute will be `None`.
  """

  output_codec: str | None
  """
  The name of the Python codec used to convert Unicode to the *output_charset*.  If no conversion codec is necessary, this attribute will have the same value as the *input_codec*.
  """

  def get_body_encoding(self) -> str | Callable[[Message], None]:
    """
    Return the content-transfer-encoding used for body encoding.
    """
    ...

  def get_output_charset(self) -> str | None:
    """
    Return the output character set.
    """
    ...

  def header_encode(self, string: str) -> str:
    """
    Header-encode a string by converting it first to bytes.
    """
    ...

  def header_encode_lines(self, string: str, maxlengths: Iterator[int]) -> list[str | None]:
    """
    Header-encode a string by converting it first to bytes.
    """
    ...

  def body_encode(self, string: None) -> None:
    """
    Body-encode a string by converting it first to bytes.
    """
    ...

  def body_encode(self, string: str | bytes) -> str:
    """
    Body-encode a string by converting it first to bytes.
    """
    ...

def add_charset(charset: str, header_enc: int | None=None, body_enc: int | None=None, output_charset: str | None=None) -> None:
  """
  Add character set properties to the global registry.
  """
  ...

def add_alias(alias: str, canonical: str) -> None:
  """
  Add a character set alias.
  """
  ...

def add_codec(charset: str, codecname: str) -> None:
  """
  Add a codec that map characters in the given charset to/from Unicode.
  """
  ...
