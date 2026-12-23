"""
Removed in Python 3.13. Fixer that changes os.getcwdu() to os.getcwd().
"""

class FixGetcwdu:
  """
  Fixer that changes os.getcwdu() to os.getcwd().
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_getcwdu.FixGetcwdu.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_getcwdu.FixGetcwdu.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that changes os.getcwdu() to os.getcwd().
    """
    ...
