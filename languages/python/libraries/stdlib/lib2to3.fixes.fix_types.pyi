"""
Removed in Python 3.13. Fixer for removing uses of the types module.
"""

class FixTypes:
  """
  Fixer for removing uses of the types module.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_types.FixTypes.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_types.FixTypes.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for removing uses of the types module.
    """
    ...
