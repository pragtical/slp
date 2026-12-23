"""
Removed in Python 3.13. Fixer for print.
"""

parend_expr: Incomplete
"""
Access `lib2to3.fixes.fix_print.parend_expr` as a `Incomplete` value after importing `lib2to3.fixes.fix_print`.
"""

class FixPrint:
  """
  Rewrite Python 2 print statements as calls to `print()`, preserving redirection and trailing-comma behavior where possible.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_print.FixPrint.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_print.FixPrint.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for print.
    """
    ...

  def add_kwarg(self, l_nodes, s_kwd, n_expr) -> None:
    """
    Fixer for print.
    """
    ...
