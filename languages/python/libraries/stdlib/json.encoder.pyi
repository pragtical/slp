"""
Implementation of JSONEncoder
"""

ESCAPE: Pattern[str]
"""
Reference `json.encoder.ESCAPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(json.encoder, 'ESCAPE')` on other platforms.
"""

ESCAPE_ASCII: Pattern[str]
"""
Reference `json.encoder.ESCAPE_ASCII` by name instead of assuming a particular numeric value. Check availability with `hasattr(json.encoder, 'ESCAPE_ASCII')` on other platforms.
"""

HAS_UTF8: Pattern[bytes]
"""
Reference `json.encoder.HAS_UTF8` by name instead of assuming a particular numeric value. Check availability with `hasattr(json.encoder, 'HAS_UTF8')` on other platforms.
"""

ESCAPE_DCT: dict[str, str]
"""
Reference `json.encoder.ESCAPE_DCT` by name instead of assuming a particular numeric value. Check availability with `hasattr(json.encoder, 'ESCAPE_DCT')` on other platforms.
"""

INFINITY: float
"""
Reference `json.encoder.INFINITY` by name instead of assuming a particular numeric value. Check availability with `hasattr(json.encoder, 'INFINITY')` on other platforms.
"""

def py_encode_basestring(s: str) -> str:
  """
  Return a JSON representation of a Python string
  """
  ...

def py_encode_basestring_ascii(s: str) -> str:
  """
  Return an ASCII-only JSON representation of a Python string
  """
  ...

def encode_basestring(s: str, /) -> str:
  """
  Encode basestring using `encoder`. The result is returned as `str`.
  """
  ...

def encode_basestring_ascii(s: str, /) -> str:
  """
  Encode basestring ASCII using `encoder`. The result is returned as `str`.
  """
  ...

class JSONEncoder:
  """
  Extensible JSON <https://json.org> encoder for Python data structures.
  """

  item_separator: str
  """
  Read `value.item_separator` on a `JSONEncoder` instance. The annotated type is `str`.
  """

  key_separator: str
  """
  Read `value.key_separator` on a `JSONEncoder` instance. The annotated type is `str`.
  """

  skipkeys: bool
  """
  Read `value.skipkeys` on a `JSONEncoder` instance. The annotated type is `bool`.
  """

  ensure_ascii: bool
  """
  Read `value.ensure_ascii` on a `JSONEncoder` instance. The annotated type is `bool`.
  """

  check_circular: bool
  """
  Read `value.check_circular` on a `JSONEncoder` instance. The annotated type is `bool`.
  """

  allow_nan: bool
  """
  Read `value.allow_nan` on a `JSONEncoder` instance. The annotated type is `bool`.
  """

  sort_keys: bool
  """
  Read `value.sort_keys` on a `JSONEncoder` instance. The annotated type is `bool`.
  """

  indent: int | str
  """
  Read `value.indent` on a `JSONEncoder` instance. The annotated type is `int | str`.
  """

  def default(self, o: Any) -> Any:
    """
    Implement this method in a subclass such that it returns a serializable object for ``o``, or calls the base implementation (to raise a ``TypeError``).
    """
    ...

  def encode(self, o: Any) -> str:
    """
    Return a JSON string representation of a Python data structure.
    """
    ...

  def iterencode(self, o: Any, _one_shot: bool=False) -> Iterator[str]:
    """
    Encode the given object and yield each string representation as available.
    """
    ...
