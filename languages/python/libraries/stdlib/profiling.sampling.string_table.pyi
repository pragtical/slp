"""
Import `profiling.sampling.string_table` for string table support. Its public interface includes `StringTable`.
"""

class StringTable:
  """
  Represents string table in `profiling.sampling.string_table`. Use `intern`, `get_string` and `get_strings` to work with an instance.
  """

  def intern(self, string: object) -> int:
    """
    Intern for `StringTable`. For a `StringTable` instance, call `obj.intern(string)`.
    """
    ...

  def get_string(self, index: int) -> str:
    """
    Read string from `StringTable`.
    """
    ...

  def get_strings(self) -> list[str]:
    """
    Read strings from `StringTable`.
    """
    ...
