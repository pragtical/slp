"""
Common operations on Posix pathnames.
"""

supports_unicode_filenames: bool
"""
Access `posixpath.supports_unicode_filenames` as a `bool` value after importing `posixpath`.
"""

curdir: LiteralString
"""
Access `posixpath.curdir` as a `LiteralString` value after importing `posixpath`.
"""

pardir: LiteralString
"""
Access `posixpath.pardir` as a `LiteralString` value after importing `posixpath`.
"""

sep: LiteralString
"""
Access `posixpath.sep` as a `LiteralString` value after importing `posixpath`.
"""

altsep: LiteralString | None
"""
Access `posixpath.altsep` as a `LiteralString | None` value after importing `posixpath`.
"""

extsep: LiteralString
"""
Access `posixpath.extsep` as a `LiteralString` value after importing `posixpath`.
"""

pathsep: LiteralString
"""
Access `posixpath.pathsep` as a `LiteralString` value after importing `posixpath`.
"""

defpath: LiteralString
"""
Access `posixpath.defpath` as a `LiteralString` value after importing `posixpath`.
"""

devnull: LiteralString
"""
Access `posixpath.devnull` as a `LiteralString` value after importing `posixpath`.
"""

def abspath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Return an absolute path.
  """
  ...

def abspath(path: AnyStr) -> AnyStr:
  """
  Return an absolute path.
  """
  ...

def basename(p: PathLike[AnyStr], /) -> AnyStr:
  """
  Returns the final component of a pathname
  """
  ...

def basename(p: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Returns the final component of a pathname
  """
  ...

def dirname(p: PathLike[AnyStr], /) -> AnyStr:
  """
  Returns the directory component of a pathname
  """
  ...

def dirname(p: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Returns the directory component of a pathname
  """
  ...

def basename(p: PathLike[AnyStr]) -> AnyStr:
  """
  Returns the final component of a pathname
  """
  ...

def basename(p: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Returns the final component of a pathname
  """
  ...

def dirname(p: PathLike[AnyStr]) -> AnyStr:
  """
  Returns the directory component of a pathname
  """
  ...

def dirname(p: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Returns the directory component of a pathname
  """
  ...

def expanduser(path: PathLike[AnyStr]) -> AnyStr:
  """
  Expand ~ and ~user constructions. If user or $HOME is unknown, do nothing.
  """
  ...

def expanduser(path: AnyStr) -> AnyStr:
  """
  Expand ~ and ~user constructions. If user or $HOME is unknown, do nothing.
  """
  ...

def expandvars(path: PathLike[AnyStr]) -> AnyStr:
  """
  Expand shell variables of form $var and ${var}. Unknown variables are left unchanged.
  """
  ...

def expandvars(path: AnyStr) -> AnyStr:
  """
  Expand shell variables of form $var and ${var}. Unknown variables are left unchanged.
  """
  ...

def normcase(s: PathLike[AnyStr], /) -> AnyStr:
  """
  Normalize case of pathname. Has no effect under Posix
  """
  ...

def normcase(s: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Normalize case of pathname. Has no effect under Posix
  """
  ...

def normcase(s: PathLike[AnyStr]) -> AnyStr:
  """
  Normalize case of pathname. Has no effect under Posix
  """
  ...

def normcase(s: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Normalize case of pathname. Has no effect under Posix
  """
  ...

def normpath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Normalize a pathname by collapsing redundant separators and up-level references so that `A//B`, `A/B/`, `A/./B` and `A/foo/../B` all become `A/B`. This string manipulation may change the meaning of a path that contains symbolic links. On Windows, it converts forward slashes to backward slashes. To normalize case, use `normcase`.
  """
  ...

def normpath(path: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Normalize a pathname by collapsing redundant separators and up-level references so that `A//B`, `A/B/`, `A/./B` and `A/foo/../B` all become `A/B`. This string manipulation may change the meaning of a path that contains symbolic links. On Windows, it converts forward slashes to backward slashes. To normalize case, use `normcase`.
  """
  ...

def commonpath(paths: Iterable[LiteralString]) -> LiteralString:
  """
  Given a sequence of path names, returns the longest common sub-path.
  """
  ...

def commonpath(paths: Iterable[StrPath]) -> str:
  """
  Given a sequence of path names, returns the longest common sub-path.
  """
  ...

def commonpath(paths: Iterable[BytesPath]) -> bytes:
  """
  Given a sequence of path names, returns the longest common sub-path.
  """
  ...

def join(a: LiteralString, /, *paths: LiteralString) -> LiteralString:
  """
  Join two or more pathname components, inserting '/' as needed. If any component is an absolute path, all previous path components will be discarded. An empty last part will result in a path that ends with a separator.
  """
  ...

def join(a: StrPath, /, *paths: StrPath) -> str:
  """
  Join two or more pathname components, inserting '/' as needed. If any component is an absolute path, all previous path components will be discarded. An empty last part will result in a path that ends with a separator.
  """
  ...

def join(a: BytesPath, /, *paths: BytesPath) -> bytes:
  """
  Join two or more pathname components, inserting '/' as needed. If any component is an absolute path, all previous path components will be discarded. An empty last part will result in a path that ends with a separator.
  """
  ...

def realpath(filename: PathLike[AnyStr], /, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path.
  """
  ...

def realpath(filename: AnyStr, /, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path.
  """
  ...

def realpath(filename: PathLike[AnyStr], *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path.
  """
  ...

def realpath(filename: AnyStr, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path.
  """
  ...

def relpath(path: LiteralString, start: LiteralString | None=None) -> LiteralString:
  """
  Return a relative version of a path
  """
  ...

def relpath(path: BytesPath, start: BytesPath | None=None) -> bytes:
  """
  Return a relative version of a path
  """
  ...

def relpath(path: StrPath, start: StrPath | None=None) -> str:
  """
  Return a relative version of a path
  """
  ...

def split(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname. Returns tuple "(head, tail)" where "tail" is everything after the final slash. Either part may be empty.
  """
  ...

def split(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname. Returns tuple "(head, tail)" where "tail" is everything after the final slash. Either part may be empty.
  """
  ...

def splitdrive(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname into drive and path. On Posix, drive is always empty.
  """
  ...

def splitdrive(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname into drive and path. On Posix, drive is always empty.
  """
  ...

def split(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname. Returns tuple "(head, tail)" where "tail" is everything after the final slash. Either part may be empty.
  """
  ...

def split(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname. Returns tuple "(head, tail)" where "tail" is everything after the final slash. Either part may be empty.
  """
  ...

def splitdrive(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname into drive and path. On Posix, drive is always empty.
  """
  ...

def splitdrive(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname into drive and path. On Posix, drive is always empty.
  """
  ...

def splitext(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair `(root, ext)` such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def splitext(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair `(root, ext)` such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def splitext(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair `(root, ext)` such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def splitext(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair `(root, ext)` such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def isabs(s: StrOrBytesPath, /) -> bool:
  """
  Test whether a path is absolute
  """
  ...

def isabs(s: StrOrBytesPath) -> bool:
  """
  Test whether a path is absolute
  """
  ...

def islink(path: FileDescriptorOrPath) -> bool:
  """
  Test whether a path is a symbolic link
  """
  ...

def ismount(path: FileDescriptorOrPath) -> bool:
  """
  Test whether a path is a mount point
  """
  ...

def lexists(path: FileDescriptorOrPath) -> bool:
  """
  Test whether a path exists. Returns True for broken symbolic links
  """
  ...

def isjunction(path: StrOrBytesPath) -> bool:
  """
  Return `True` if *path* refers to an `existing` directory entry that is a junction. Always return `False` if junctions are not supported on the current platform.
  """
  ...

def splitroot(path: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a 3-item tuple `(drive, root, tail)` where *drive* is a device name or mount point, *root* is a string of separators after the drive, and *tail* is everything after the root. Any of these items may be the empty string. In all cases, `drive + root + tail` will be the same as *path*.
  """
  ...

def splitroot(path: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr, AnyStr]:
  """
  Split the pathname *path* into a 3-item tuple `(drive, root, tail)` where *drive* is a device name or mount point, *root* is a string of separators after the drive, and *tail* is everything after the root. Any of these items may be the empty string. In all cases, `drive + root + tail` will be the same as *path*.
  """
  ...

def splitroot(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a 3-item tuple `(drive, root, tail)` where *drive* is a device name or mount point, *root* is a string of separators after the drive, and *tail* is everything after the root. Any of these items may be the empty string. In all cases, `drive + root + tail` will be the same as *path*.
  """
  ...

def splitroot(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr, AnyStr]:
  """
  Split the pathname *path* into a 3-item tuple `(drive, root, tail)` where *drive* is a device name or mount point, *root* is a string of separators after the drive, and *tail* is everything after the root. Any of these items may be the empty string. In all cases, `drive + root + tail` will be the same as *path*.
  """
  ...

ALLOW_MISSING: _AllowMissingType
"""
Reference `posixpath.ALLOW_MISSING` by name instead of assuming a particular numeric value. Check availability with `hasattr(posixpath, 'ALLOW_MISSING')` on other platforms.
"""

def commonprefix(m: Sequence[LiteralString], /) -> LiteralString:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `LiteralString`.
  """
  ...

def commonprefix(m: Sequence[StrPath], /) -> str:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `str`.
  """
  ...

def commonprefix(m: Sequence[BytesPath], /) -> bytes | Literal['']:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `bytes | Literal['']`.
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def commonprefix(m: Sequence[LiteralString]) -> LiteralString:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `LiteralString`.
  """
  ...

def commonprefix(m: Sequence[StrPath]) -> str:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `str`.
  """
  ...

def commonprefix(m: Sequence[BytesPath]) -> bytes | Literal['']:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `bytes | Literal['']`.
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]]) -> Sequence[SupportsRichComparisonT]:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]]) -> Sequence[SupportsRichComparisonT]:
  """
  Call `posixpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def exists(path: FileDescriptorOrPath) -> bool:
  """
  Call `posixpath.exists(path)`. The annotated result is `bool`.
  """
  ...

def getatime(filename: FileDescriptorOrPath, /) -> float:
  """
  Call `posixpath.getatime(filename)`. The annotated result is `float`.
  """
  ...

def getatime(filename: FileDescriptorOrPath) -> float:
  """
  Call `posixpath.getatime(filename)`. The annotated result is `float`.
  """
  ...

def getctime(filename: FileDescriptorOrPath, /) -> float:
  """
  Call `posixpath.getctime(filename)`. The annotated result is `float`.
  """
  ...

def getctime(filename: FileDescriptorOrPath) -> float:
  """
  Call `posixpath.getctime(filename)`. The annotated result is `float`.
  """
  ...

def getmtime(filename: FileDescriptorOrPath, /) -> float:
  """
  Call `posixpath.getmtime(filename)`. The annotated result is `float`.
  """
  ...

def getmtime(filename: FileDescriptorOrPath) -> float:
  """
  Call `posixpath.getmtime(filename)`. The annotated result is `float`.
  """
  ...

def getsize(filename: FileDescriptorOrPath, /) -> int:
  """
  Call `posixpath.getsize(filename)`. The annotated result is `int`.
  """
  ...

def getsize(filename: FileDescriptorOrPath) -> int:
  """
  Call `posixpath.getsize(filename)`. The annotated result is `int`.
  """
  ...

def isdir(s: FileDescriptorOrPath) -> bool:
  """
  Call `posixpath.isdir(s)`. The annotated result is `bool`.
  """
  ...

def isfile(path: FileDescriptorOrPath) -> bool:
  """
  Call `posixpath.isfile(path)`. The annotated result is `bool`.
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath, /) -> bool:
  """
  Call `posixpath.samefile(f1, f2)`. The annotated result is `bool`.
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath) -> bool:
  """
  Call `posixpath.samefile(f1, f2)`. The annotated result is `bool`.
  """
  ...

def sameopenfile(fp1: int, fp2: int) -> bool:
  """
  Call `posixpath.sameopenfile(fp1, fp2)`. The annotated result is `bool`.
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result, /) -> bool:
  """
  Call `posixpath.samestat(s1, s2)`. The annotated result is `bool`.
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result) -> bool:
  """
  Call `posixpath.samestat(s1, s2)`. The annotated result is `bool`.
  """
  ...

ALL_BUT_LAST: _AllButLastType
"""
Reference `posixpath.ALL_BUT_LAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(posixpath, 'ALL_BUT_LAST')` on other platforms.
"""

def isdevdrive(path: StrOrBytesPath) -> bool:
  """
  Call `posixpath.isdevdrive(path)`. The annotated result is `bool`.
  """
  ...
