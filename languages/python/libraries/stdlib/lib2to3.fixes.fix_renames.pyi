"""
Removed in Python 3.13. Fix incompatible renames
"""

MAPPING: dict[str, dict[str, str]]
"""
Reference `lib2to3.fixes.fix_renames.MAPPING` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_renames, 'MAPPING')` on other platforms.
"""

LOOKUP: dict[tuple[str, str], str]
"""
Reference `lib2to3.fixes.fix_renames.LOOKUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_renames, 'LOOKUP')` on other platforms.
"""

def alternates(members) -> Any:
  """
  Fix incompatible renames
  """
  ...

def build_pattern() -> Generator[str]:
  """
  Fix incompatible renames
  """
  ...

class FixRenames:
  """
  Fix incompatible renames
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_renames.FixRenames.BM_compatible`.
  """

  order: ClassVar[Literal['pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_renames.FixRenames.order`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_renames.FixRenames.PATTERN`.
  """

  def match(self, node) -> Any:
    """
    Fix incompatible renames
    """
    ...

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fix incompatible renames
    """
    ...
