"""
Removed in Python 3.13. Fixer that adds parentheses where they are required
"""

class FixParen:
  """
  Fixer that adds parentheses where they are required
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_paren.FixParen.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_paren.FixParen.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that adds parentheses where they are required
    """
    ...
