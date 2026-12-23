"""
Removed in Python 3.13. Fixer that changes 'a ,b' into 'a, b'.
"""

class FixWsComma:
  """
  Fixer that changes 'a ,b' into 'a, b'.
  """

  BM_compatible: ClassVar[Literal[False]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_ws_comma.FixWsComma.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_ws_comma.FixWsComma.PATTERN`.
  """

  COMMA: Leaf
  """
  Read `value.COMMA` on a `FixWsComma` instance. The annotated type is `Leaf`.
  """

  COLON: Leaf
  """
  Read `value.COLON` on a `FixWsComma` instance. The annotated type is `Leaf`.
  """

  SEPS: tuple[Leaf, Leaf]
  """
  Read `value.SEPS` on a `FixWsComma` instance. The annotated type is `tuple[Leaf, Leaf]`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that changes 'a ,b' into 'a, b'.
    """
    ...
