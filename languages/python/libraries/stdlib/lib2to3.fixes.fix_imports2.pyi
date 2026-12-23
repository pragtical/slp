"""
Removed in Python 3.13. Fix incompatible imports and module references that must be fixed after fix_imports.
"""

MAPPING: dict[str, str]
"""
Reference `lib2to3.fixes.fix_imports2.MAPPING` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_imports2, 'MAPPING')` on other platforms.
"""

class FixImports2:
  """
  Fix incompatible imports and module references that must be fixed after fix_imports.
  """

  mapping: MAPPING
  """
  Declared as `mapping = MAPPING`.
  """
