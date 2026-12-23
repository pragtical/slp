"""
Removed in Python 3.13. Fixer that turns 'long' into 'int' everywhere.
"""

class FixLong:
  """
  Fixer that turns 'long' into 'int' everywhere.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_long.FixLong.BM_compatible`.
  """

  PATTERN: ClassVar[Literal["'long'"]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_long.FixLong.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that turns 'long' into 'int' everywhere.
    """
    ...
