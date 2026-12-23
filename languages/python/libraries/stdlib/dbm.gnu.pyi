"""
Import `dbm.gnu` to access `open_flags`, `error`, `open`, `open`.
"""

open_flags: str
"""
A string of characters the *flag* parameter of `dbm.gnu.open` supports.
"""

class error(OSError):
  """
  Raised on `!dbm.gnu`-specific errors, such as I/O errors. `KeyError` is raised for general mapping errors like specifying an incorrect key.
  """

def open(filename: StrOrBytesPath, flags: str='r', mode: int=438, /) -> _gdbm:
  """
  Open a GDBM database and return a `!gdbm` object.
  """
  ...

def open(filename: str, flags: str='r', mode: int=438, /) -> _gdbm:
  """
  Open a GDBM database and return a `!gdbm` object.
  """
  ...
