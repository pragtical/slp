"""
Removed in Python 3.13. Fix "for x in f.xreadlines()" -> "for x in f".
"""

class FixXreadlines:
  """
  Fix "for x in f.xreadlines()" -> "for x in f".
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xreadlines.FixXreadlines.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xreadlines.FixXreadlines.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fix "for x in f.xreadlines()" -> "for x in f".
    """
    ...
