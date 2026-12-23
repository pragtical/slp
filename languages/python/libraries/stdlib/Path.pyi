from pathlib import Path

class Path:
  """
  Represents path in `Path`. Use `read_text`, `write_text`, `exists` and `is_file` to work with an instance.
  """
  ...

  def read_text(self, encoding=None, errors=None) -> str:
    """
    Read text from `Path`.
    """
    ...

  def write_text(self, data, encoding=None, errors=None) -> int:
    """
    Write text for `Path`.
    """
    ...

  def exists(self) -> bool:
    """
    Exists using `Path`. The result is returned as `bool`.
    """
    ...

  def is_file(self) -> bool:
    """
    Return whether `Path` is file.
    """
    ...

  def resolve(self, strict=False) -> Path:
    """
    Resolve using `Path`. The result is returned as `Path`.
    """
    ...
