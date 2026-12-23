"""
Removed in Python 3.13. Fixer for reduce().
"""

class FixReduce:
  """
  Fixer for reduce().
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_reduce.FixReduce.BM_compatible`.
  """

  order: ClassVar[Literal['pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_reduce.FixReduce.order`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_reduce.FixReduce.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer for reduce().
    """
    ...
