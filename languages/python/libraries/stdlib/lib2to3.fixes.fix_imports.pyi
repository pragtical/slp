"""
Removed in Python 3.13. Fix incompatible imports and module references.
"""

MAPPING: dict[str, str]
"""
Reference `lib2to3.fixes.fix_imports.MAPPING` by name instead of assuming a particular numeric value. Check availability with `hasattr(lib2to3.fixes.fix_imports, 'MAPPING')` on other platforms.
"""

def alternates(members) -> Any:
  """
  Fix incompatible imports and module references.
  """
  ...

def build_pattern(mapping=...) -> Generator[str]:
  """
  Fix incompatible imports and module references.
  """
  ...

class FixImports:
  """
  Fix incompatible imports and module references.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_imports.FixImports.BM_compatible`.
  """

  mapping: MAPPING
  """
  Declared as `mapping = MAPPING`.
  """

  def build_pattern(self) -> Any:
    """
    Fix incompatible imports and module references.
    """
    ...

  def compile_pattern(self) -> None:
    """
    Fix incompatible imports and module references.
    """
    ...

  def match(self, node) -> Any:
    """
    Fix incompatible imports and module references.
    """
    ...

  replace: dict[str, str]
  """
  Read `value.replace` on a `FixImports` instance. The annotated type is `dict[str, str]`.
  """

  def start_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Fix incompatible imports and module references.
    """
    ...

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fix incompatible imports and module references.
    """
    ...
