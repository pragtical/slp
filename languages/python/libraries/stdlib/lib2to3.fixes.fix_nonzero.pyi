"""
Removed in Python 3.13. Fixer for __nonzero__ -> __bool__ methods.
"""

class FixNonzero:
  """
  Fixer for __nonzero__ -> __bool__ methods.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_nonzero.FixNonzero.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_nonzero.FixNonzero.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer for __nonzero__ -> __bool__ methods.
    """
    ...
