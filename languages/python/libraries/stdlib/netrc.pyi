"""
An object-oriented interface to .netrc files.
"""

class NetrcParseError(Exception):
  """
  Exception raised on syntax errors in the .netrc file.
  """

  filename: str | None
  """
  The name of the source file.
  """

  lineno: int | None
  """
  The line number on which the error was found.
  """

  msg: str
  """
  Textual explanation of the error.
  """

class netrc:
  """
  A `netrc.netrc` instance or subclass instance encapsulates data from  a netrc file.  The initialization argument, if present, specifies the file to parse.  If no argument is given, the file `.netrc` in the user's home directory -- as determined by `os.path.expanduser` -- will be read.  Otherwise, a `FileNotFoundError` exception will be raised. Parse errors will raise `NetrcParseError` with diagnostic information including the file name, line number, and terminating token.
  """

  hosts: dict[str, _NetrcTuple]
  """
  Read `value.hosts` on a `netrc` instance. The annotated type is `dict[str, _NetrcTuple]`.
  """

  macros: dict[str, list[str]]
  """
  Read `value.macros` on a `netrc` instance. The annotated type is `dict[str, list[str]]`.
  """

  def authenticators(self, host: str) -> _NetrcTuple | None:
    """
    Return a (user, account, password) tuple for given host.
    """
    ...
