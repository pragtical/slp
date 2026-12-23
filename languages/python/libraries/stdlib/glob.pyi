"""
Filename globbing utility.
"""

def glob0(dirname: AnyStr, pattern: AnyStr) -> list[AnyStr]:
  """
  Glob0 for `glob`. Call `glob.glob0(dirname, pattern)`.
  """
  ...

def glob1(dirname: AnyStr, pattern: AnyStr) -> list[AnyStr]:
  """
  Glob1 for `glob`. Call `glob.glob1(dirname, pattern)`.
  """
  ...

def glob(pathname: AnyStr, *, root_dir: StrOrBytesPath | None=None, dir_fd: int | None=None, recursive: bool=False, include_hidden: bool=False) -> list[AnyStr]:
  """
  Return a list of paths matching a `pathname` pattern.
  """
  ...

def iglob(pathname: AnyStr, *, root_dir: StrOrBytesPath | None=None, dir_fd: int | None=None, recursive: bool=False, include_hidden: bool=False) -> Iterator[AnyStr]:
  """
  Return an iterator which yields the paths matching a `pathname` pattern.
  """
  ...

def glob(pathname: AnyStr, *, root_dir: StrOrBytesPath | None=None, dir_fd: int | None=None, recursive: bool=False) -> list[AnyStr]:
  """
  Return a list of paths matching a `pathname` pattern.
  """
  ...

def iglob(pathname: AnyStr, *, root_dir: StrOrBytesPath | None=None, dir_fd: int | None=None, recursive: bool=False) -> Iterator[AnyStr]:
  """
  Return an iterator which yields the paths matching a `pathname` pattern.
  """
  ...

def escape(pathname: AnyStr) -> AnyStr:
  """
  Escape all special characters.
  """
  ...

def has_magic(s: str | bytes) -> bool:
  """
  Return whether `glob` has magic.
  """
  ...

def translate(pat: str, *, recursive: bool=False, include_hidden: bool=False, seps: Sequence[str] | None=None) -> str:
  """
  Translate a pathname with shell wildcards to a regular expression.
  """
  ...
