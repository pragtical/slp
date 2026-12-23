"""
Removed in Python 3.13. Optional fixer to transform set() calls to set literals.
"""

class FixSetLiteral:
  """
  Optional fixer to transform set() calls to set literals.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_set_literal.FixSetLiteral.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_set_literal.FixSetLiteral.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Optional fixer to transform set() calls to set literals.
    """
    ...
