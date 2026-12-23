"""
Removed in Python 3.13. Implementation of the UUencode and UUdecode functions.
"""

class Error(Exception):
  """
  Subclass of `Exception`, this can be raised by `uu.decode` under various situations, such as described above, but also including a badly formatted header, or truncated input file.
  """

def encode(in_file: _File, out_file: _File, name: str | None=None, mode: int | None=None, *, backtick: bool=False) -> None:
  """
  Uuencode file
  """
  ...

def decode(in_file: _File, out_file: _File | None=None, mode: int | None=None, quiet: bool=False) -> None:
  """
  Decode uuencoded file
  """
  ...
