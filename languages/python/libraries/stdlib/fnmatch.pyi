"""
Filename matching with shell patterns.
"""

def fnmatch(name: AnyStr, pat: AnyStr) -> bool:
  """
  Test whether FILENAME matches PATTERN.
  """
  ...

def fnmatchcase(name: AnyStr, pat: AnyStr) -> bool:
  """
  Test whether FILENAME matches PATTERN, including case.
  """
  ...

def filter(names: Iterable[AnyStr], pat: AnyStr) -> list[AnyStr]:
  """
  Construct a list from those elements of the iterable NAMES that match PAT.
  """
  ...

def translate(pat: str) -> str:
  """
  Translate a shell PATTERN to a regular expression.
  """
  ...

def filterfalse(names: Iterable[AnyStr], pat: AnyStr) -> list[AnyStr]:
  """
  Construct a list from those elements of the iterable NAMES that do not match PAT.
  """
  ...
