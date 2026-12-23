"""
Removed in Python 3.13. Fixer that replaces deprecated unittest method names.
"""

NAMES: dict[str, str]
"""
Reference `lib2to3.fixes.fix_asserts.NAMES` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_asserts, 'NAMES')` on other platforms.
"""

class FixAsserts(BaseFix):
  """
  Fixer that replaces deprecated unittest method names.
  """

  BM_compatible: ClassVar[Literal[False]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_asserts.FixAsserts.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_asserts.FixAsserts.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that replaces deprecated unittest method names.
    """
    ...
