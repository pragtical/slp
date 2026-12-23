"""
Removed in Python 3.13. Fixer that turns <> into !=.
"""

class FixNe:
  """
  Fixer that turns <> into !=.
  """

  BM_compatible: ClassVar[Literal[False]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_ne.FixNe.BM_compatible`.
  """

  def match(self, node) -> Any:
    """
    Fixer that turns <> into !=.
    """
    ...

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that turns <> into !=.
    """
    ...
