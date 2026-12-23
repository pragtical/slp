"""
Removed in Python 3.13. Fixer that changes zip(seq0, seq1, ...) into list(zip(seq0, seq1, ...) unless there exists a 'from future_builtins import zip' statement in the top-level namespace.
"""

class FixZip:
  """
  Fixer that changes zip(seq0, seq1, ...) into list(zip(seq0, seq1, ...) unless there exists a 'from future_builtins import zip' statement in the top-level namespace.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_zip.FixZip.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_zip.FixZip.PATTERN`.
  """

  skip_on: ClassVar[Literal['future_builtins.zip']]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_zip.FixZip.skip_on`.
  """

  def transform(self, node, results) -> Any:
    """
    Rewrite matching Python 2 syntax. Fixer that changes zip(seq0, seq1, ...) into list(zip(seq0, seq1, ...) unless there exists a 'from future_builtins import zip' statement in the top-level namespace.
    """
    ...
