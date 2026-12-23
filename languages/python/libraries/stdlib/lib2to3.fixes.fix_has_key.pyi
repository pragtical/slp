"""
Removed in Python 3.13. Fixer for has_key().
"""

class FixHasKey:
  """
  Fixer for has_key().
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_has_key.FixHasKey.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_has_key.FixHasKey.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for has_key().
    """
    ...
