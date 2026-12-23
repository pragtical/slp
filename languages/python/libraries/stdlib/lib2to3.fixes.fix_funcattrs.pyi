"""
Removed in Python 3.13. Fix function attribute names (f.func_x -> f.__x__).
"""

class FixFuncattrs:
  """
  Fix function attribute names (f.func_x -> f.__x__).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_funcattrs.FixFuncattrs.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_funcattrs.FixFuncattrs.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fix function attribute names (f.func_x -> f.__x__).
    """
    ...
