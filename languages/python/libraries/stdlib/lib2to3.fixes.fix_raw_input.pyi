"""
Removed in Python 3.13. Fixer that changes raw_input(...) into input(...).
"""

class FixRawInput:
  """
  Fixer that changes raw_input(...) into input(...).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_raw_input.FixRawInput.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_raw_input.FixRawInput.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that changes raw_input(...) into input(...).
    """
    ...
