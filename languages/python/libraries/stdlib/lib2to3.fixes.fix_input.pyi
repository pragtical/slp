"""
Removed in Python 3.13. Fixer that changes input(...) into eval(input(...)).
"""

context: Incomplete
"""
Access `lib2to3.fixes.fix_input.context` as a `Incomplete` value after importing `lib2to3.fixes.fix_input`.
"""

class FixInput:
  """
  Fixer that changes input(...) into eval(input(...)).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_input.FixInput.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_input.FixInput.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that changes input(...) into eval(input(...)).
    """
    ...
