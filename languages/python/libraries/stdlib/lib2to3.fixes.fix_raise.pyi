"""
Removed in Python 3.13. Fixer for 'raise E, V, T'
"""

class FixRaise:
  """
  Fixer for 'raise E, V, T'
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_raise.FixRaise.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_raise.FixRaise.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for 'raise E, V, T'
    """
    ...
