"""
Removed in Python 3.13. Fixer that changes xrange(...) into range(...).
"""

class FixXrange:
  """
  Fixer that changes xrange(...) into range(...).
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xrange.FixXrange.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xrange.FixXrange.PATTERN`.
  """

  transformed_xranges: set[Incomplete] | None
  """
  Read `value.transformed_xranges` on a `FixXrange` instance. Handle `None` before using the value.
  """

  def start_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Fixer that changes xrange(...) into range(...).
    """
    ...

  def finish_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Fixer that changes xrange(...) into range(...).
    """
    ...

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that changes xrange(...) into range(...).
    """
    ...

  def transform_xrange(self, node, results) -> None:
    """
    Fixer that changes xrange(...) into range(...).
    """
    ...

  def transform_range(self, node, results) -> Any:
    """
    Fixer that changes xrange(...) into range(...).
    """
    ...

  P1: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xrange.FixXrange.P1`.
  """

  p1: ClassVar[Incomplete]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xrange.FixXrange.p1`.
  """

  P2: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xrange.FixXrange.P2`.
  """

  p2: ClassVar[Incomplete]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_xrange.FixXrange.p2`.
  """

  def in_special_context(self, node) -> Any:
    """
    Fixer that changes xrange(...) into range(...).
    """
    ...
