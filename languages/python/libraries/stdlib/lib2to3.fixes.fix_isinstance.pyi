"""
Removed in Python 3.13. Fixer that cleans up a tuple argument to isinstance after the tokens in it were fixed. This is mainly used to remove double occurrences of tokens as a leftover of the long -> int / unicode -> str conversion.
"""

class FixIsinstance:
  """
  Fixer that cleans up a tuple argument to isinstance after the tokens in it were fixed. This is mainly used to remove double occurrences of tokens as a leftover of the long -> int / unicode -> str conversion.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_isinstance.FixIsinstance.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_isinstance.FixIsinstance.PATTERN`.
  """

  def transform(self, node, results) -> None:
    """
    Rewrite matching Python 2 syntax. Fixer that cleans up a tuple argument to isinstance after the tokens in it were fixed. This is mainly used to remove double occurrences of tokens as a leftover of the long -> int / unicode -> str conversion.
    """
    ...
