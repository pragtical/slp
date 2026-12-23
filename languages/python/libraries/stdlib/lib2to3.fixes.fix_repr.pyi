"""
Removed in Python 3.13. Fixer that transforms `xyzzy` into repr(xyzzy).
"""

class FixRepr:
  """
  Fixer that transforms `xyzzy` into repr(xyzzy).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_repr.FixRepr.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_repr.FixRepr.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that transforms `xyzzy` into repr(xyzzy).
    """
    ...
