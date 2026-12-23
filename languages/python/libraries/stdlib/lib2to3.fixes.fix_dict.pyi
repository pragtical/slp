"""
Removed in Python 3.13. Fixer for dict methods.
"""

iter_exempt: set[str]
"""
Access `lib2to3.fixes.fix_dict.iter_exempt` as a `set[str]` value after importing `lib2to3.fixes.fix_dict`.
"""

class FixDict:
  """
  Fixer for dict methods.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_dict.FixDict.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_dict.FixDict.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for dict methods.
    """
    ...

  P1: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_dict.FixDict.P1`.
  """

  p1: ClassVar[Incomplete]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_dict.FixDict.p1`.
  """

  P2: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_dict.FixDict.P2`.
  """

  p2: ClassVar[Incomplete]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_dict.FixDict.p2`.
  """

  def in_special_context(self, node, isiter) -> Any:
    """
    Fixer for dict methods.
    """
    ...
