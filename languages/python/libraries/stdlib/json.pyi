"""
JSON (JavaScript Object Notation) <https://json.org> is a subset of JavaScript syntax (ECMA-262 3rd edition) used as a lightweight data interchange format.
"""

def dumps(obj: Any, *, skipkeys: bool=False, ensure_ascii: bool=True, check_circular: bool=True, allow_nan: bool=True, cls: type[JSONEncoder] | None=None, indent: None | int | str=None, separators: tuple[str, str] | None=None, default: Callable[[Any], Any] | None=None, sort_keys: bool=False, **kwds: Any) -> str:
  """
  Serialize ``obj`` to a JSON formatted ``str``.
  """
  ...

def dump(obj: Any, fp: SupportsWrite[str], *, skipkeys: bool=False, ensure_ascii: bool=True, check_circular: bool=True, allow_nan: bool=True, cls: type[JSONEncoder] | None=None, indent: None | int | str=None, separators: tuple[str, str] | None=None, default: Callable[[Any], Any] | None=None, sort_keys: bool=False, **kwds: Any) -> None:
  """
  Serialize ``obj`` as a JSON formatted stream to ``fp`` (a ``.write()``-supporting file-like object).
  """
  ...

def loads(s: str | bytes | bytearray, *, cls: type[JSONDecoder] | None=None, object_hook: Callable[[dict[Any, Any]], Any] | None=None, parse_float: Callable[[str], Any] | None=None, parse_int: Callable[[str], Any] | None=None, parse_constant: Callable[[str], Any] | None=None, object_pairs_hook: Callable[[list[tuple[Any, Any]]], Any] | None=None, array_hook: Callable[[list[Any]], Any] | None=None, **kwds: Any) -> Any:
  """
  Deserialize ``s`` (a ``str``, ``bytes`` or ``bytearray`` instance containing a JSON document) to a Python object.
  """
  ...

def load(fp: SupportsRead[str | bytes], *, cls: type[JSONDecoder] | None=None, object_hook: Callable[[dict[Any, Any]], Any] | None=None, parse_float: Callable[[str], Any] | None=None, parse_int: Callable[[str], Any] | None=None, parse_constant: Callable[[str], Any] | None=None, object_pairs_hook: Callable[[list[tuple[Any, Any]]], Any] | None=None, array_hook: Callable[[list[Any]], Any] | None=None, **kwds: Any) -> Any:
  """
  Deserialize ``fp`` (a ``.read()``-supporting file-like object containing a JSON document) to a Python object.
  """
  ...

def loads(s: str | bytes | bytearray, *, cls: type[JSONDecoder] | None=None, object_hook: Callable[[dict[Any, Any]], Any] | None=None, parse_float: Callable[[str], Any] | None=None, parse_int: Callable[[str], Any] | None=None, parse_constant: Callable[[str], Any] | None=None, object_pairs_hook: Callable[[list[tuple[Any, Any]]], Any] | None=None, **kwds: Any) -> Any:
  """
  Deserialize ``s`` (a ``str``, ``bytes`` or ``bytearray`` instance containing a JSON document) to a Python object.
  """
  ...

def load(fp: SupportsRead[str | bytes], *, cls: type[JSONDecoder] | None=None, object_hook: Callable[[dict[Any, Any]], Any] | None=None, parse_float: Callable[[str], Any] | None=None, parse_int: Callable[[str], Any] | None=None, parse_constant: Callable[[str], Any] | None=None, object_pairs_hook: Callable[[list[tuple[Any, Any]]], Any] | None=None, **kwds: Any) -> Any:
  """
  Deserialize ``fp`` (a ``.read()``-supporting file-like object containing a JSON document) to a Python object.
  """
  ...

def detect_encoding(b: bytes | bytearray) -> Literal['utf-8', 'utf-8-sig', 'utf-16', 'utf-16-be', 'utf-16-le', 'utf-32', 'utf-32-be', 'utf-32-le']:
  """
  Detect encoding for `json`. Call `json.detect_encoding(b)`.
  """
  ...

class JSONDecodeError(ValueError):
  """
  Use `json.JSONDecodeError` in annotations or in `isinstance(value, json.JSONDecodeError)` for runtime classes. Base types: `ValueError`.
  """

  msg: str
  """
  The unformatted error message.
  """

  doc: str
  """
  The JSON document being parsed.
  """

  pos: int
  """
  The start index of *doc* where parsing failed.
  """

  lineno: int
  """
  The line corresponding to *pos*.
  """

  colno: int
  """
  The column corresponding to *pos*.
  """

class JSONDecoder:
  """
  Simple JSON decoder.
  """

  array_hook: Callable[[list[Any]], Any] | None
  """
  Read `value.array_hook` on a `JSONDecoder` instance. Handle `None` before using the value.
  """

  object_hook: Callable[[dict[str, Any]], Any]
  """
  Read `value.object_hook` on a `JSONDecoder` instance. The annotated type is `Callable[[dict[str, Any]], Any]`.
  """

  parse_float: Callable[[str], Any]
  """
  Read `value.parse_float` on a `JSONDecoder` instance. The annotated type is `Callable[[str], Any]`.
  """

  parse_int: Callable[[str], Any]
  """
  Read `value.parse_int` on a `JSONDecoder` instance. The annotated type is `Callable[[str], Any]`.
  """

  parse_constant: Callable[[str], Any]
  """
  Read `value.parse_constant` on a `JSONDecoder` instance. The annotated type is `Callable[[str], Any]`.
  """

  strict: bool
  """
  Read `value.strict` on a `JSONDecoder` instance. The annotated type is `bool`.
  """

  object_pairs_hook: Callable[[list[tuple[str, Any]]], Any]
  """
  Read `value.object_pairs_hook` on a `JSONDecoder` instance. The annotated type is `Callable[[list[tuple[str, Any]]], Any]`.
  """

  def decode(self, s: str, _w: Callable[..., Any]=...) -> Any:
    """
    Return the Python representation of *s* (a `str` instance containing a JSON document).
    """
    ...

  def raw_decode(self, s: str, idx: int=0) -> tuple[Any, int]:
    """
    Decode a JSON document from *s* (a `str` beginning with a JSON document) and return a 2-tuple of the Python representation and the index in *s* where the document ended.
    """
    ...

class JSONEncoder:
  """
  Extensible JSON encoder for Python data structures.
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
    Implement this method in a subclass such that it returns a serializable object for *o*, or calls the base implementation (to raise a
    """
    ...

  def encode(self, o: Any) -> str:
    """
    Call `obj.encode(o)` on a `JSONEncoder` instance. The annotated result is `str`.
    """
    ...

  def iterencode(self, o: Any, _one_shot: bool=False) -> Iterator[str]:
    """
    Call `obj.iterencode(o, _one_shot)` on a `JSONEncoder` instance. The annotated result is `Iterator[str]`.
    """
    ...
