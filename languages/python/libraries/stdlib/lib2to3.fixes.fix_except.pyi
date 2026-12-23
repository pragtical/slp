"""
Removed in Python 3.13. Fixer for except statements with named exceptions.
"""

def find_excepts(nodes: Iterable[_N]) -> Generator[tuple[_N, _N]]:
  """
  Fixer for except statements with named exceptions.
  """
  ...

class FixExcept:
  """
  Fixer for except statements with named exceptions.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_except.FixExcept.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_except.FixExcept.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for except statements with named exceptions.
    """
    ...
