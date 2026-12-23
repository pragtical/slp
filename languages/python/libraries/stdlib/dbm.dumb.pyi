"""
A dumb and slow but simple dbm clone.
"""

error: OSError
"""
Declared as `error = OSError`.
"""

def open(file: StrOrBytesPath, flag: str='c', mode: int=438) -> _Database:
  """
  Open the database file, filename, and return corresponding object.
  """
  ...

def open(file: str, flag: str='c', mode: int=438) -> _Database:
  """
  Open the database file, filename, and return corresponding object.
  """
  ...
