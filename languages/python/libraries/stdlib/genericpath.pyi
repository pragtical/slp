"""
Path operations common to more than one OS Do not use directly. The OS specific modules import the appropriate functions from this module themselves.
"""

def commonprefix(m: Sequence[LiteralString], /) -> LiteralString:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[StrPath], /) -> str:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[BytesPath], /) -> bytes | Literal['']:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[LiteralString]) -> LiteralString:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[StrPath]) -> str:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[BytesPath]) -> bytes | Literal['']:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]]) -> Sequence[SupportsRichComparisonT]:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]]) -> Sequence[SupportsRichComparisonT]:
  """
  Given a list of pathnames, returns the longest common leading component
  """
  ...

def exists(path: FileDescriptorOrPath) -> bool:
  """
  Test whether a path exists. Returns False for broken symbolic links
  """
  ...

def isfile(path: FileDescriptorOrPath) -> bool:
  """
  Test whether a path is a regular file
  """
  ...

def isdir(s: FileDescriptorOrPath) -> bool:
  """
  Return true if the pathname refers to an existing directory.
  """
  ...

def islink(path: StrOrBytesPath) -> bool:
  """
  Test whether a path is a symbolic link
  """
  ...

def sameopenfile(fp1: int, fp2: int) -> bool:
  """
  Test whether two open file objects reference the same file
  """
  ...

def getsize(filename: FileDescriptorOrPath, /) -> int:
  """
  Return the size of a file, reported by os.stat().
  """
  ...

def getatime(filename: FileDescriptorOrPath, /) -> float:
  """
  Return the last access time of a file, reported by os.stat().
  """
  ...

def getmtime(filename: FileDescriptorOrPath, /) -> float:
  """
  Return the last modification time of a file, reported by os.stat().
  """
  ...

def getctime(filename: FileDescriptorOrPath, /) -> float:
  """
  Return the metadata change time of a file, reported by os.stat().
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath, /) -> bool:
  """
  Test whether two pathnames reference the same actual file or directory
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result, /) -> bool:
  """
  Test whether two stat buffers reference the same file
  """
  ...

def getsize(filename: FileDescriptorOrPath) -> int:
  """
  Return the size of a file, reported by os.stat().
  """
  ...

def getatime(filename: FileDescriptorOrPath) -> float:
  """
  Return the last access time of a file, reported by os.stat().
  """
  ...

def getmtime(filename: FileDescriptorOrPath) -> float:
  """
  Return the last modification time of a file, reported by os.stat().
  """
  ...

def getctime(filename: FileDescriptorOrPath) -> float:
  """
  Return the metadata change time of a file, reported by os.stat().
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath) -> bool:
  """
  Test whether two pathnames reference the same actual file or directory
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result) -> bool:
  """
  Test whether two stat buffers reference the same file
  """
  ...

def isjunction(path: StrOrBytesPath) -> bool:
  """
  Test whether a path is a junction Junctions are not supported on the current platform
  """
  ...

def isdevdrive(path: StrOrBytesPath) -> bool:
  """
  Determines whether the specified path is on a Windows Dev Drive. Dev Drives are not supported on the current platform
  """
  ...

def lexists(path: StrOrBytesPath) -> bool:
  """
  Test whether a path exists. Returns True for broken symbolic links
  """
  ...

ALLOW_MISSING: _AllowMissingType
"""
Special value for use in realpath().
"""

ALL_BUT_LAST: _AllButLastType
"""
Reference `genericpath.ALL_BUT_LAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(genericpath, 'ALL_BUT_LAST')` on other platforms.
"""
