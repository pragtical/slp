"""
Removed in Python 3.13. Fixer for import statements. If spam is being imported from the local directory, this import: from spam import eggs Becomes: from .spam import eggs
"""

def traverse_imports(names) -> Generator[str]:
  """
  Fixer for import statements. If spam is being imported from the local directory, this import: from spam import eggs Becomes: from .spam import eggs
  """
  ...

class FixImport:
  """
  Fixer for import statements. If spam is being imported from the local directory, this import: from spam import eggs Becomes: from .spam import eggs
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_import.FixImport.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_import.FixImport.PATTERN`.
  """

  skip: bool
  """
  Read `value.skip` on a `FixImport` instance. The annotated type is `bool`.
  """

  def start_tree(self, tree: Node, name: StrPath) -> None:
    """
    Fixer for import statements. If spam is being imported from the local directory, this import: from spam import eggs Becomes: from .spam import eggs
    """
    ...

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for import statements. If spam is being imported from the local directory, this import: from spam import eggs Becomes: from .spam import eggs
    """
    ...

  def probably_a_local_import(self, imp_name) -> Any:
    """
    Fixer for import statements. If spam is being imported from the local directory, this import: from spam import eggs Becomes: from .spam import eggs
    """
    ...
