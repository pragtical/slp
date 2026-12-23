"""
Generic interface to all dbm clones.
"""

error: tuple[type[_error], type[OSError]]
"""
A tuple containing the exceptions that can be raised by each of the supported modules, with a unique exception also named `dbm.error` as the first item --- the latter is used when `dbm.error` is raised.
"""

def whichdb(filename: StrOrBytesPath) -> str | None:
  """
  Guess which db package to use to open a db file.
  """
  ...

def open(file: StrOrBytesPath, flag: _TFlags='r', mode: int=438) -> _Database:
  """
  Open or create database at path given by *file*.
  """
  ...

def whichdb(filename: str) -> str | None:
  """
  Guess which db package to use to open a db file.
  """
  ...

def open(file: str, flag: _TFlags='r', mode: int=438) -> _Database:
  """
  Open or create database at path given by *file*.
  """
  ...
