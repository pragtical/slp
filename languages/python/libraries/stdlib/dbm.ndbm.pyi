"""
Import `dbm.ndbm` to access `error`, `library`, `open`, `open`.
"""

class error(OSError):
  """
  Raised on `!dbm.ndbm`-specific errors, such as I/O errors. `KeyError` is raised for general mapping errors like specifying an incorrect key.
  """

library: str
"""
Name of the NDBM implementation library used.
"""

def open(filename: StrOrBytesPath, flags: str='r', mode: int=438, /) -> _dbm:
  """
  Open an NDBM database and return an `!ndbm` object.
  """
  ...

def open(filename: str, flags: str='r', mode: int=438, /) -> _dbm:
  """
  Open an NDBM database and return an `!ndbm` object.
  """
  ...
