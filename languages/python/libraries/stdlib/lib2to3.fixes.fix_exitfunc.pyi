"""
Removed in Python 3.13. Convert use of sys.exitfunc to use the atexit module.
"""

class FixExitfunc:
  """
  Convert use of sys.exitfunc to use the atexit module.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_exitfunc.FixExitfunc.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_exitfunc.FixExitfunc.PATTERN`.
  """

  sys_import: Incomplete | None
  """
  Read `value.sys_import` on a `FixExitfunc` instance. Handle `None` before using the value.
  """

  def start_tree(self, tree: Node, filename: StrPath) -> None:
    """
    Convert use of sys.exitfunc to use the atexit module.
    """
    ...

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Convert use of sys.exitfunc to use the atexit module.
    """
    ...
