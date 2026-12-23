"""
Import `ctypes.util` for util support. Its public interface includes `find_library`, `find_msvcrt`, `dllist` and `test`.
"""

def find_library(name: str) -> str | None:
  """
  Locate library for `util`.
  """
  ...

def find_msvcrt() -> str | None:
  """
  Locate msvcrt for `util`.
  """
  ...

def dllist() -> list[str]:
  """
  dllist() return a list of loaded shared libraries
  """
  ...

def test() -> None:
  """
  Test using `util`. Use `util.test` from `ctypes.util`.
  """
  ...
