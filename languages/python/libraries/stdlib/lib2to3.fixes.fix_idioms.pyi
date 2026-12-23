"""
Removed in Python 3.13. Adjust some old Python 2 idioms to their modern counterparts.
"""

CMP: str
"""
Reference `lib2to3.fixes.fix_idioms.CMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_idioms, 'CMP')` on other platforms.
"""

TYPE: str
"""
Reference `lib2to3.fixes.fix_idioms.TYPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_idioms, 'TYPE')` on other platforms.
"""

class FixIdioms:
  """
  Adjust some old Python 2 idioms to their modern counterparts.
  """

  BM_compatible: ClassVar[Literal[False]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_idioms.FixIdioms.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_idioms.FixIdioms.PATTERN`.
  """

  def match(self, node) -> Any:
    """
    Adjust some old Python 2 idioms to their modern counterparts.
    """
    ...

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Adjust some old Python 2 idioms to their modern counterparts.
    """
    ...

  def transform_isinstance(self, node, results) -> Any:
    """
    Adjust some old Python 2 idioms to their modern counterparts.
    """
    ...

  def transform_while(self, node, results) -> None:
    """
    Adjust some old Python 2 idioms to their modern counterparts.
    """
    ...

  def transform_sort(self, node, results) -> None:
    """
    Adjust some old Python 2 idioms to their modern counterparts.
    """
    ...
