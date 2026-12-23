"""
Removed in Python 3.13. Fixer that changes buffer(...) into memoryview(...).
"""

class FixBuffer:
  """
  Fixer that changes buffer(...) into memoryview(...).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_buffer.FixBuffer.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_buffer.FixBuffer.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that changes buffer(...) into memoryview(...).
    """
    ...
