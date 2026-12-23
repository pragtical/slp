"""
Removed in Python 3.13. Fixer for operator functions.
"""

def invocation(s) -> Any:
  """
  Fixer for operator functions.
  """
  ...

class FixOperator:
  """
  Fixer for operator functions.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_operator.FixOperator.BM_compatible`.
  """

  order: ClassVar[Literal['pre']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_operator.FixOperator.order`.
  """

  methods: str
  """
  Read `value.methods` on a `FixOperator` instance. The annotated type is `str`.
  """

  obj: str
  """
  Read `value.obj` on a `FixOperator` instance. The annotated type is `str`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_operator.FixOperator.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for operator functions.
    """
    ...
