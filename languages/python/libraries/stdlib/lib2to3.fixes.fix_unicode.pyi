"""
Removed in Python 3.13. Fixer for unicode.
"""

class FixUnicode:
  """
  Fixer for unicode.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_unicode.FixUnicode.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_unicode.FixUnicode.PATTERN`.
  """

  unicode_literals: bool
  """
  Read `value.unicode_literals` on a `FixUnicode` instance. The annotated type is `bool`.
  """

  def start_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Fixer for unicode.
    """
    ...

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for unicode.
    """
    ...
