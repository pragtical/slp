"""
Removed in Python 3.13. Fixer for reload().
"""

class FixReload:
  """
  Fixer for reload().
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_reload.FixReload.BM_compatible`.
  """

  order: ClassVar[Literal['pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_reload.FixReload.order`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_reload.FixReload.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for reload().
    """
    ...
