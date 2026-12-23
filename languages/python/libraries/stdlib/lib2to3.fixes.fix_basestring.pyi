"""
Removed in Python 3.13. Fixer for basestring -> str.
"""

class FixBasestring:
  """
  Fixer for basestring -> str.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_basestring.FixBasestring.BM_compatible`.
  """

  PATTERN: ClassVar[Literal["'basestring'"]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_basestring.FixBasestring.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for basestring -> str.
    """
    ...
