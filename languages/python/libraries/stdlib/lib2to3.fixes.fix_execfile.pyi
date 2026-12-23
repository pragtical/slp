"""
Removed in Python 3.13. Fixer for execfile.
"""

class FixExecfile:
  """
  Fixer for execfile.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_execfile.FixExecfile.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_execfile.FixExecfile.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for execfile.
    """
    ...
