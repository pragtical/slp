"""
Read TOML with `load` from a binary file or `loads` from text. Invalid input raises `TOMLDecodeError`.
"""

class TOMLDecodeError(ValueError):
  """
  Subclass of `ValueError`.
  """

  msg: str
  """
  The unformatted error message.
  """

  doc: str
  """
  The TOML document being parsed.
  """

  pos: int
  """
  The index of *doc* where parsing failed.
  """

  lineno: int
  """
  The line corresponding to *pos*.
  """

  colno: int
  """
  The column corresponding to *pos*.
  """

class TOMLDecodeError(ValueError):
  """
  Subclass of `ValueError`.
  """

def load(fp: SupportsRead[bytes], /, *, parse_float: Callable[[str], Any]=...) -> dict[str, Any]:
  """
  Read a TOML file. The first argument should be a readable and binary file object. Return a `dict`. Convert TOML types to Python using this
  """
  ...

def loads(s: str, /, *, parse_float: Callable[[str], Any]=...) -> dict[str, Any]:
  """
  Load TOML from a str` object. Return a `dict`. Convert TOML types to Python using this `conversion table. The *parse_float* argument has the same meaning as in :func:`load`.
  """
  ...
