"""
Common pathname manipulations, WindowsNT/95 version.
"""

altsep: LiteralString
"""
Access `ntpath.altsep` as a `LiteralString` value after importing `ntpath`.
"""

def join(path: LiteralString, /, *paths: LiteralString) -> LiteralString:
  """
  Join one or more path segments intelligently. The return value is the concatenation of *path* and all members of *\\*paths*, with exactly one directory separator following each non-empty part, except the last. That is, the result will only end in a separator if the last part is either empty or ends in a separator.
  """
  ...

def join(path: StrPath, /, *paths: StrPath) -> str:
  """
  Join one or more path segments intelligently. The return value is the concatenation of *path* and all members of *\\*paths*, with exactly one directory separator following each non-empty part, except the last. That is, the result will only end in a separator if the last part is either empty or ends in a separator.
  """
  ...

def join(path: BytesPath, /, *paths: BytesPath) -> bytes:
  """
  Join one or more path segments intelligently. The return value is the concatenation of *path* and all members of *\\*paths*, with exactly one directory separator following each non-empty part, except the last. That is, the result will only end in a separator if the last part is either empty or ends in a separator.
  """
  ...

def realpath(path: PathLike[AnyStr], /, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path (if they are supported by the operating system). On Windows, this function will also resolve MS-DOS (also called 8.3) style names such as `C:\\\\PROGRA~1` to `C:\\\\Program Files`.
  """
  ...

def realpath(path: AnyStr, /, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path (if they are supported by the operating system). On Windows, this function will also resolve MS-DOS (also called 8.3) style names such as `C:\\\\PROGRA~1` to `C:\\\\Program Files`.
  """
  ...

def realpath(path: PathLike[AnyStr], *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path (if they are supported by the operating system). On Windows, this function will also resolve MS-DOS (also called 8.3) style names such as `C:\\\\PROGRA~1` to `C:\\\\Program Files`.
  """
  ...

def realpath(path: AnyStr, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Return the canonical path of the specified filename, eliminating any symbolic links encountered in the path (if they are supported by the operating system). On Windows, this function will also resolve MS-DOS (also called 8.3) style names such as `C:\\\\PROGRA~1` to `C:\\\\Program Files`.
  """
  ...

realpath: abspath
"""
Declared as `realpath = abspath`.
"""

def isreserved(path: StrOrBytesPath) -> bool:
  """
  Return true if the pathname is reserved by the system.
  """
  ...

ALLOW_MISSING: _AllowMissingType
"""
Reference `ntpath.ALLOW_MISSING` by name instead of assuming a particular numeric value. Check availability with `hasattr(ntpath, 'ALLOW_MISSING')` on other platforms.
"""

def commonprefix(m: Sequence[LiteralString], /) -> LiteralString:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `LiteralString`.
  """
  ...

def commonprefix(m: Sequence[StrPath], /) -> str:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `str`.
  """
  ...

def commonprefix(m: Sequence[BytesPath], /) -> bytes | Literal['']:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `bytes | Literal['']`.
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def commonprefix(m: Sequence[LiteralString]) -> LiteralString:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `LiteralString`.
  """
  ...

def commonprefix(m: Sequence[StrPath]) -> str:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `str`.
  """
  ...

def commonprefix(m: Sequence[BytesPath]) -> bytes | Literal['']:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `bytes | Literal['']`.
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]]) -> Sequence[SupportsRichComparisonT]:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]]) -> Sequence[SupportsRichComparisonT]:
  """
  Call `ntpath.commonprefix(m)`. The annotated result is `Sequence[SupportsRichComparisonT]`.
  """
  ...

def exists(path: FileDescriptorOrPath) -> bool:
  """
  Call `ntpath.exists(path)`. The annotated result is `bool`.
  """
  ...

def getatime(filename: FileDescriptorOrPath, /) -> float:
  """
  Call `ntpath.getatime(filename)`. The annotated result is `float`.
  """
  ...

def getatime(filename: FileDescriptorOrPath) -> float:
  """
  Call `ntpath.getatime(filename)`. The annotated result is `float`.
  """
  ...

def getctime(filename: FileDescriptorOrPath, /) -> float:
  """
  Call `ntpath.getctime(filename)`. The annotated result is `float`.
  """
  ...

def getctime(filename: FileDescriptorOrPath) -> float:
  """
  Call `ntpath.getctime(filename)`. The annotated result is `float`.
  """
  ...

def getmtime(filename: FileDescriptorOrPath, /) -> float:
  """
  Call `ntpath.getmtime(filename)`. The annotated result is `float`.
  """
  ...

def getmtime(filename: FileDescriptorOrPath) -> float:
  """
  Call `ntpath.getmtime(filename)`. The annotated result is `float`.
  """
  ...

def getsize(filename: FileDescriptorOrPath, /) -> int:
  """
  Call `ntpath.getsize(filename)`. The annotated result is `int`.
  """
  ...

def getsize(filename: FileDescriptorOrPath) -> int:
  """
  Call `ntpath.getsize(filename)`. The annotated result is `int`.
  """
  ...

def isdir(s: FileDescriptorOrPath) -> bool:
  """
  Call `ntpath.isdir(s)`. The annotated result is `bool`.
  """
  ...

def isfile(path: FileDescriptorOrPath) -> bool:
  """
  Call `ntpath.isfile(path)`. The annotated result is `bool`.
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath, /) -> bool:
  """
  Call `ntpath.samefile(f1, f2)`. The annotated result is `bool`.
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath) -> bool:
  """
  Call `ntpath.samefile(f1, f2)`. The annotated result is `bool`.
  """
  ...

def sameopenfile(fp1: int, fp2: int) -> bool:
  """
  Call `ntpath.sameopenfile(fp1, fp2)`. The annotated result is `bool`.
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result, /) -> bool:
  """
  Call `ntpath.samestat(s1, s2)`. The annotated result is `bool`.
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result) -> bool:
  """
  Call `ntpath.samestat(s1, s2)`. The annotated result is `bool`.
  """
  ...

def abspath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Call `ntpath.abspath(path)`. The annotated result is `AnyStr`.
  """
  ...

def abspath(path: AnyStr) -> AnyStr:
  """
  Call `ntpath.abspath(path)`. The annotated result is `AnyStr`.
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

def commonpath(paths: Iterable[LiteralString]) -> LiteralString:
  """
  Given an iterable of path names, returns the longest common sub-path.
  """
  ...

def commonpath(paths: Iterable[StrPath]) -> str:
  """
  Given an iterable of path names, returns the longest common sub-path.
  """
  ...

def commonpath(paths: Iterable[BytesPath]) -> bytes:
  """
  Given an iterable of path names, returns the longest common sub-path.
  """
  ...

curdir: LiteralString
"""
Access `ntpath.curdir` as a `LiteralString` value after importing `ntpath`.
"""

defpath: LiteralString
"""
Access `ntpath.defpath` as a `LiteralString` value after importing `ntpath`.
"""

devnull: LiteralString
"""
Access `ntpath.devnull` as a `LiteralString` value after importing `ntpath`.
"""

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
  Expand ~ and ~user constructs.
  """
  ...

def expanduser(path: AnyStr) -> AnyStr:
  """
  Expand ~ and ~user constructs.
  """
  ...

def expandvars(path: PathLike[AnyStr]) -> AnyStr:
  """
  Expand shell variables of the forms $var, ${var} and %var%.
  """
  ...

def expandvars(path: AnyStr) -> AnyStr:
  """
  Expand shell variables of the forms $var, ${var} and %var%.
  """
  ...

extsep: LiteralString
"""
Access `ntpath.extsep` as a `LiteralString` value after importing `ntpath`.
"""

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
  Call `ntpath.islink(path)`. The annotated result is `bool`.
  """
  ...

def ismount(path: FileDescriptorOrPath) -> bool:
  """
  Test whether a path is a mount point (a drive root, the root of a share, or a mounted volume)
  """
  ...

def lexists(path: FileDescriptorOrPath) -> bool:
  """
  Call `ntpath.lexists(path)`. The annotated result is `bool`.
  """
  ...

def normcase(s: PathLike[AnyStr], /) -> AnyStr:
  """
  Call `ntpath.normcase(s)`. The annotated result is `AnyStr`.
  """
  ...

def normcase(s: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Call `ntpath.normcase(s)`. The annotated result is `AnyOrLiteralStr`.
  """
  ...

def normcase(s: PathLike[AnyStr]) -> AnyStr:
  """
  Call `ntpath.normcase(s)`. The annotated result is `AnyStr`.
  """
  ...

def normcase(s: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Call `ntpath.normcase(s)`. The annotated result is `AnyOrLiteralStr`.
  """
  ...

def normpath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Call `ntpath.normpath(path)`. The annotated result is `AnyStr`.
  """
  ...

def normpath(path: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Call `ntpath.normpath(path)`. The annotated result is `AnyOrLiteralStr`.
  """
  ...

pardir: LiteralString
"""
Access `ntpath.pardir` as a `LiteralString` value after importing `ntpath`.
"""

pathsep: LiteralString
"""
Access `ntpath.pathsep` as a `LiteralString` value after importing `ntpath`.
"""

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

sep: LiteralString
"""
Access `ntpath.sep` as a `LiteralString` value after importing `ntpath`.
"""

def split(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname.
  """
  ...

def split(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname.
  """
  ...

def split(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname.
  """
  ...

def split(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname.
  """
  ...

def splitdrive(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname into drive/UNC sharepoint and relative path specifiers. Returns a 2-tuple (drive_or_unc, path); either part may be empty.
  """
  ...

def splitdrive(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname into drive/UNC sharepoint and relative path specifiers. Returns a 2-tuple (drive_or_unc, path); either part may be empty.
  """
  ...

def splitdrive(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split a pathname into drive/UNC sharepoint and relative path specifiers. Returns a 2-tuple (drive_or_unc, path); either part may be empty.
  """
  ...

def splitdrive(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split a pathname into drive/UNC sharepoint and relative path specifiers. Returns a 2-tuple (drive_or_unc, path); either part may be empty.
  """
  ...

def splitext(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Call `ntpath.splitext(p)`. The annotated result is `tuple[AnyStr, AnyStr]`.
  """
  ...

def splitext(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Call `ntpath.splitext(p)`. The annotated result is `tuple[AnyOrLiteralStr, AnyOrLiteralStr]`.
  """
  ...

def splitext(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Call `ntpath.splitext(p)`. The annotated result is `tuple[AnyStr, AnyStr]`.
  """
  ...

def splitext(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Call `ntpath.splitext(p)`. The annotated result is `tuple[AnyOrLiteralStr, AnyOrLiteralStr]`.
  """
  ...

supports_unicode_filenames: bool
"""
Access `ntpath.supports_unicode_filenames` as a `bool` value after importing `ntpath`.
"""

def isjunction(path: StrOrBytesPath) -> bool:
  """
  Call `ntpath.isjunction(path)`. The annotated result is `bool`.
  """
  ...

def splitroot(path: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Call `ntpath.splitroot(path)`. The annotated result is `tuple[AnyOrLiteralStr, AnyOrLiteralStr, AnyOrLiteralStr]`.
  """
  ...

def splitroot(path: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr, AnyStr]:
  """
  Call `ntpath.splitroot(path)`. The annotated result is `tuple[AnyStr, AnyStr, AnyStr]`.
  """
  ...

def splitroot(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Call `ntpath.splitroot(p)`. The annotated result is `tuple[AnyOrLiteralStr, AnyOrLiteralStr, AnyOrLiteralStr]`.
  """
  ...

def splitroot(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr, AnyStr]:
  """
  Call `ntpath.splitroot(p)`. The annotated result is `tuple[AnyStr, AnyStr, AnyStr]`.
  """
  ...

def isdevdrive(path: StrOrBytesPath) -> bool:
  """
  Call `ntpath.isdevdrive(path)`. The annotated result is `bool`.
  """
  ...

ALL_BUT_LAST: _AllButLastType
"""
Reference `ntpath.ALL_BUT_LAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(ntpath, 'ALL_BUT_LAST')` on other platforms.
"""
