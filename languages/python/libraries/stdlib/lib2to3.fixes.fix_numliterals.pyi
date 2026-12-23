"""
Removed in Python 3.13. Fixer that turns 1L into 1, 0755 into 0o755.
"""

class FixNumliterals:
  """
  Fixer that turns 1L into 1, 0755 into 0o755.
  """

  BM_compatible: ClassVar[Literal[False]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_numliterals.FixNumliterals.BM_compatible`.
  """

  def match(self, node) -> Any:
    """
    Fixer that turns 1L into 1, 0755 into 0o755.
    """
    ...

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that turns 1L into 1, 0755 into 0o755.
    """
    ...
