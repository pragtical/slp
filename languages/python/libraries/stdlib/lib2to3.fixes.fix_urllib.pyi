"""
Removed in Python 3.13. Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
"""

MAPPING: dict[str, list[tuple[Literal['urllib.request', 'urllib.parse', 'urllib.error'], list[str]]]]
"""
Reference `lib2to3.fixes.fix_urllib.MAPPING` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_urllib, 'MAPPING')` on other platforms.
"""

def build_pattern() -> Generator[str]:
  """
  Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
  """
  ...

class FixUrllib(FixImports):
  """
  Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
  """

  def build_pattern(self) -> Any:
    """
    Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
    """
    ...

  def transform_import(self, node, results) -> None:
    """
    Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
    """
    ...

  def transform_member(self, node, results) -> Any:
    """
    Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
    """
    ...

  def transform_dot(self, node, results) -> None:
    """
    Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
    """
    ...

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fix changes imports of urllib which are now incompatible. This is rather similar to fix_imports, but because of the more complex nature of the fixing for urllib, it has its own fixer.
    """
    ...
