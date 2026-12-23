"""
Removed in Python 3.13. Import `lib2to3.fixes.fix_future` for fix future support. Its public interface includes `FixFuture`.
"""

class FixFuture:
  """
  Represents fix future in `lib2to3.fixes.fix_future`. Use `transform` to work with an instance.
  """

  BM_compatible: ClassVar[Literal[True]]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_future.FixFuture.BM_compatible`.
  """

  PATTERN: ClassVar[str]
  """
  Class attribute. Access it on the class with `lib2to3.fixes.fix_future.FixFuture.PATTERN`.
  """

  def transform(self, node, results) -> Any:
    """
    Transform using `FixFuture`. Use `fix_future.FixFuture.transform` from `lib2to3.fixes.fix_future`.
    """
    ...
