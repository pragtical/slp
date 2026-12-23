"""
Manage executable Python zip archives.
"""

class ZipAppError(ValueError):
  """
  Reports zip app error conditions in `zipapp`. Catch it as `ValueError` to handle related failures together.
  """

def create_archive(source: _Path, target: _Path | None=None, interpreter: str | None=None, main: str | None=None, filter: Callable[[Path], bool] | None=None, compressed: bool=False) -> None:
  """
  Create an application archive from SOURCE.
  """
  ...

def get_interpreter(archive: _Path) -> str:
  """
  Return the interpreter specified in the `#!` line at the start of the archive.  If there is no `#!` line, return `None`. The *archive* argument can be a filename or a file-like object open for reading in bytes mode.  It is assumed to be at the start of the archive.
  """
  ...
