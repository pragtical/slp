"""
Support for template string literals (t-strings).
"""

class Template:
  """
  The `!Template` class describes the contents of a template string. It is immutable, meaning that attributes of a template cannot be reassigned.
  """

  strings: tuple[str, ...]
  """
  A `tuple` of the static strings in the template.
  """

  interpolations: tuple[Interpolation[Any], ...]
  """
  A `tuple` of the interpolations in the template.
  """

  values: tuple[Any, ...]
  """
  A tuple of all interpolated values in the template.
  """

class Interpolation:
  """
  The `!Interpolation` type represents an expression inside a template string. It is immutable, meaning that attributes of an interpolation cannot be reassigned.
  """

  value: _T
  """
  The evaluated value of the interpolation.
  """

  expression: str
  """
  For interpolations created by t-string literals, `!expression` is the expression text found inside the curly brackets (`{` & `}`), including any whitespace, excluding the curly brackets themselves, and ending before the first `!`, `:`, or `=` if any is present. For manually created interpolations, `!expression` is the arbitrary string provided when constructing the interpolation instance.
  """

  conversion: Literal['a', 'r', 's'] | None
  """
  The conversion to apply to the value, or `None`.
  """

  format_spec: str
  """
  The format specification to apply to the value.
  """

def convert(obj: _T, /, conversion: None) -> _T:
  """
  Convert *obj* using formatted string literal semantics.
  """
  ...

def convert(obj: object, /, conversion: Literal['r', 's', 'a']) -> str:
  """
  Convert *obj* using formatted string literal semantics.
  """
  ...
