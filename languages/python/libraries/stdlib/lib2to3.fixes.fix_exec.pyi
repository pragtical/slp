"""
Removed in Python 3.13. Fixer for exec.
"""

class FixExec:
  """
  Rewrite a Python 2 exec statement as a call to `exec()` with the corresponding globals and locals.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_exec.FixExec.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_exec.FixExec.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for exec.
    """
    ...
