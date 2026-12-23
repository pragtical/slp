"""
Removed in Python 3.13. Fixer for sys.exc_{type, value, traceback}
"""

class FixSysExc:
  """
  Fixer for sys.exc_{type, value, traceback}
  """

  exc_info: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_sys_exc.FixSysExc.exc_info`.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_sys_exc.FixSysExc.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_sys_exc.FixSysExc.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer for sys.exc_{type, value, traceback}
    """
    ...
