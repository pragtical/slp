"""
Removed in Python 3.13. Fixer that changes filter(F, X) into list(filter(F, X)).
"""

class FixFilter:
  """
  Fixer that changes filter(F, X) into list(filter(F, X)).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_filter.FixFilter.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_filter.FixFilter.PATTERN`.
  """

  skip_on: ClassVar[Literal['future_builtins.filter']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_filter.FixFilter.skip_on`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that changes filter(F, X) into list(filter(F, X)).
    """
    ...
