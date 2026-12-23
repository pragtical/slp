"""
Removed in Python 3.13. Fix bound method attributes (method.im_? -> method.__?__).
"""

MAP: dict[str, str]
"""
Reference `lib2to3.fixes.fix_methodattrs.MAP` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_methodattrs, 'MAP')` on other platforms.
"""

class FixMethodattrs:
  """
  Fix bound method attributes (method.im_? -> method.__?__).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_methodattrs.FixMethodattrs.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_methodattrs.FixMethodattrs.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fix bound method attributes (method.im_? -> method.__?__).
    """
    ...
