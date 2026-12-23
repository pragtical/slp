"""
Implementation of JSONDecoder
"""

class JSONDecodeError(ValueError):
  """
  msg: The unformatted error message doc: The JSON document being parsed pos: The start index of doc where parsing failed lineno: The line corresponding to pos colno: The column corresponding to pos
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
  Simple JSON <https://json.org> decoder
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
    Return the Python representation of ``s`` (a ``str`` instance containing a JSON document).
    """
    ...

  def raw_decode(self, s: str, idx: int=0) -> tuple[Any, int]:
    """
    Decode a JSON document from ``s`` (a ``str`` beginning with a JSON document) and return a 2-tuple of the Python representation and the index in ``s`` where the document ended.
    """
    ...
