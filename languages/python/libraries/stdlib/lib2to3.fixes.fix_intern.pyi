"""
Removed in Python 3.13. Fixer for intern().
"""

class FixIntern:
  """
  Fixer for intern().
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_intern.FixIntern.BM_compatible`.
  """

  order: ClassVar[Literal['pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_intern.FixIntern.order`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_intern.FixIntern.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for intern().
    """
    ...
