"""
Removed in Python 3.13. Fixer for generator.throw(E, V, T).
"""

class FixThrow:
  """
  Fixer for generator.throw(E, V, T).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_throw.FixThrow.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_throw.FixThrow.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer for generator.throw(E, V, T).
    """
    ...
