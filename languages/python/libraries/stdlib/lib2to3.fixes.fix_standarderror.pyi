"""
Removed in Python 3.13. Fixer for StandardError -> Exception.
"""

class FixStandarderror:
  """
  Fixer for StandardError -> Exception.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_standarderror.FixStandarderror.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_standarderror.FixStandarderror.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for StandardError -> Exception.
    """
    ...
