"""
Operations on pathnames.
"""

altsep: LiteralString
"""
An alternative character used by the operating system to separate pathname components, or `None` if only one separator character exists.  This is set to `'/'` on Windows systems where `sep` is a backslash. Also available via
"""

def join(path: LiteralString, /, *paths: LiteralString) -> LiteralString:
  """
  Call `os.path.join(path)`. The annotated result is `LiteralString`.
  """
  ...

def join(path: StrPath, /, *paths: StrPath) -> str:
  """
  Call `os.path.join(path)`. The annotated result is `str`.
  """
  ...

def join(path: BytesPath, /, *paths: BytesPath) -> bytes:
  """
  Call `os.path.join(path)`. The annotated result is `bytes`.
  """
  ...

def realpath(path: PathLike[AnyStr], /, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Call `os.path.realpath(path, strict)`. The annotated result is `AnyStr`.
  """
  ...

def realpath(path: AnyStr, /, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Call `os.path.realpath(path, strict)`. The annotated result is `AnyStr`.
  """
  ...

def realpath(path: PathLike[AnyStr], *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Call `os.path.realpath(path, strict)`. The annotated result is `AnyStr`.
  """
  ...

def realpath(path: AnyStr, *, strict: bool | _AllowMissingType=False) -> AnyStr:
  """
  Call `os.path.realpath(path, strict)`. The annotated result is `AnyStr`.
  """
  ...

realpath: abspath
"""
Declared as `realpath = abspath`.
"""

def isreserved(path: StrOrBytesPath) -> bool:
  """
  Return `True` if *path* is a reserved pathname on the current system.
  """
  ...

ALLOW_MISSING: _AllowMissingType
"""
Special value used for the *strict* argument in `realpath`.
"""

def commonprefix(m: Sequence[LiteralString], /) -> LiteralString:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[StrPath], /) -> str:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[BytesPath], /) -> bytes | Literal['']:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]], /) -> Sequence[SupportsRichComparisonT]:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[LiteralString]) -> LiteralString:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[StrPath]) -> str:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[BytesPath]) -> bytes | Literal['']:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[list[SupportsRichComparisonT]]) -> Sequence[SupportsRichComparisonT]:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def commonprefix(m: Sequence[tuple[SupportsRichComparisonT, ...]]) -> Sequence[SupportsRichComparisonT]:
  """
  Return the longest string prefix (taken character-by-character) that is a prefix of all strings in *list*.  If *list* is empty, return the empty string (`''`).
  """
  ...

def exists(path: FileDescriptorOrPath) -> bool:
  """
  Return `True` if *path* refers to an existing path or an open file descriptor.  Returns `False` for broken symbolic links.  On some platforms, this function may return `False` if permission is not granted to execute `os.stat` on the requested file, even if the *path* physically exists.
  """
  ...

def getatime(filename: FileDescriptorOrPath, /) -> float:
  """
  Return the time of last access of *path*.  The return value is a floating-point number giving the number of seconds since the epoch (see the  `time` module).  Raise
  """
  ...

def getatime(filename: FileDescriptorOrPath) -> float:
  """
  Return the time of last access of *path*.  The return value is a floating-point number giving the number of seconds since the epoch (see the  `time` module).  Raise
  """
  ...

def getctime(filename: FileDescriptorOrPath, /) -> float:
  """
  Return the system's ctime which, on some systems (like Unix) is the time of the last metadata change, and, on others (like Windows), is the creation time for *path*. The return value is a number giving the number of seconds since the epoch (see the  `time` module).  Raise `OSError` if the file does not exist or is inaccessible.
  """
  ...

def getctime(filename: FileDescriptorOrPath) -> float:
  """
  Return the system's ctime which, on some systems (like Unix) is the time of the last metadata change, and, on others (like Windows), is the creation time for *path*. The return value is a number giving the number of seconds since the epoch (see the  `time` module).  Raise `OSError` if the file does not exist or is inaccessible.
  """
  ...

def getmtime(filename: FileDescriptorOrPath, /) -> float:
  """
  Return the time of last modification of *path*.  The return value is a floating-point number giving the number of seconds since the epoch (see the  `time` module). Raise `OSError` if the file does not exist or is inaccessible.
  """
  ...

def getmtime(filename: FileDescriptorOrPath) -> float:
  """
  Return the time of last modification of *path*.  The return value is a floating-point number giving the number of seconds since the epoch (see the  `time` module). Raise `OSError` if the file does not exist or is inaccessible.
  """
  ...

def getsize(filename: FileDescriptorOrPath, /) -> int:
  """
  Return the size, in bytes, of *path*.  Raise `OSError` if the file does not exist or is inaccessible.
  """
  ...

def getsize(filename: FileDescriptorOrPath) -> int:
  """
  Return the size, in bytes, of *path*.  Raise `OSError` if the file does not exist or is inaccessible.
  """
  ...

def isdir(s: FileDescriptorOrPath) -> bool:
  """
  Return `True` if *path* is an existing directory.  This follows symbolic links, so both `islink` and `isdir` can be true for the same path.
  """
  ...

def isfile(path: FileDescriptorOrPath) -> bool:
  """
  Return `True` if *path* is an existing regular file. This follows symbolic links, so both `islink` and `isfile` can be true for the same path.
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath, /) -> bool:
  """
  Return `True` if both pathname arguments refer to the same file or directory. This is determined by the device number and i-node number and raises an exception if an `os.stat` call on either pathname fails.
  """
  ...

def samefile(f1: FileDescriptorOrPath, f2: FileDescriptorOrPath) -> bool:
  """
  Return `True` if both pathname arguments refer to the same file or directory. This is determined by the device number and i-node number and raises an exception if an `os.stat` call on either pathname fails.
  """
  ...

def sameopenfile(fp1: int, fp2: int) -> bool:
  """
  Return `True` if the file descriptors *fp1* and *fp2* refer to the same file.
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result, /) -> bool:
  """
  Return `True` if the stat tuples *stat1* and *stat2* refer to the same file. These structures may have been returned by `os.fstat`,
  """
  ...

def samestat(s1: os.stat_result, s2: os.stat_result) -> bool:
  """
  Return `True` if the stat tuples *stat1* and *stat2* refer to the same file. These structures may have been returned by `os.fstat`,
  """
  ...

def abspath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Return a normalized absolutized version of the pathname *path*. On most platforms, this is equivalent to calling `normpath(join(os.getcwd(), path))`.
  """
  ...

def abspath(path: AnyStr) -> AnyStr:
  """
  Return a normalized absolutized version of the pathname *path*. On most platforms, this is equivalent to calling `normpath(join(os.getcwd(), path))`.
  """
  ...

def basename(p: PathLike[AnyStr], /) -> AnyStr:
  """
  Return the base name of pathname *path*.  This is the second element of the pair returned by passing *path* to the function `split`.  Note that the result of this function is different from the Unix `basename` program; where `basename` for `'/foo/bar/'` returns `'bar'`, the `basename` function returns an empty string (`''`).
  """
  ...

def basename(p: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Return the base name of pathname *path*.  This is the second element of the pair returned by passing *path* to the function `split`.  Note that the result of this function is different from the Unix `basename` program; where `basename` for `'/foo/bar/'` returns `'bar'`, the `basename` function returns an empty string (`''`).
  """
  ...

def basename(p: PathLike[AnyStr]) -> AnyStr:
  """
  Return the base name of pathname *path*.  This is the second element of the pair returned by passing *path* to the function `split`.  Note that the result of this function is different from the Unix `basename` program; where `basename` for `'/foo/bar/'` returns `'bar'`, the `basename` function returns an empty string (`''`).
  """
  ...

def basename(p: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Return the base name of pathname *path*.  This is the second element of the pair returned by passing *path* to the function `split`.  Note that the result of this function is different from the Unix `basename` program; where `basename` for `'/foo/bar/'` returns `'bar'`, the `basename` function returns an empty string (`''`).
  """
  ...

def commonpath(paths: Iterable[LiteralString]) -> LiteralString:
  """
  Return the longest common sub-path of each pathname in the iterable *paths*.  Raise `ValueError` if *paths* contain both absolute and relative pathnames, if *paths* are on different drives, or if *paths* is empty.  Unlike `commonprefix`, this returns a valid path.
  """
  ...

def commonpath(paths: Iterable[StrPath]) -> str:
  """
  Return the longest common sub-path of each pathname in the iterable *paths*.  Raise `ValueError` if *paths* contain both absolute and relative pathnames, if *paths* are on different drives, or if *paths* is empty.  Unlike `commonprefix`, this returns a valid path.
  """
  ...

def commonpath(paths: Iterable[BytesPath]) -> bytes:
  """
  Return the longest common sub-path of each pathname in the iterable *paths*.  Raise `ValueError` if *paths* contain both absolute and relative pathnames, if *paths* are on different drives, or if *paths* is empty.  Unlike `commonprefix`, this returns a valid path.
  """
  ...

curdir: LiteralString
"""
The constant string used by the operating system to refer to the current directory. This is `'.'` for Windows and POSIX. Also available via
"""

defpath: LiteralString
"""
Access `os.path.defpath` as a `LiteralString` value after importing `os.path`.
"""

devnull: LiteralString
"""
The file path of the null device. For example: `'/dev/null'` for POSIX, `'nul'` for Windows.  Also available via `os.path`.
"""

def dirname(p: PathLike[AnyStr], /) -> AnyStr:
  """
  Return the directory name of pathname *path*.  This is the first element of the pair returned by passing *path* to the function `split`.
  """
  ...

def dirname(p: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Return the directory name of pathname *path*.  This is the first element of the pair returned by passing *path* to the function `split`.
  """
  ...

def dirname(p: PathLike[AnyStr]) -> AnyStr:
  """
  Return the directory name of pathname *path*.  This is the first element of the pair returned by passing *path* to the function `split`.
  """
  ...

def dirname(p: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Return the directory name of pathname *path*.  This is the first element of the pair returned by passing *path* to the function `split`.
  """
  ...

def expanduser(path: PathLike[AnyStr]) -> AnyStr:
  """
  On Unix and Windows, return the argument with an initial component of `~` or `~user` replaced by that *user*'s home directory.
  """
  ...

def expanduser(path: AnyStr) -> AnyStr:
  """
  On Unix and Windows, return the argument with an initial component of `~` or `~user` replaced by that *user*'s home directory.
  """
  ...

def expandvars(path: PathLike[AnyStr]) -> AnyStr:
  """
  Return the argument with environment variables expanded.  Substrings of the form `$name` or `${name}` are replaced by the value of environment variable *name*.  Malformed variable names and references to non-existing variables are left unchanged.
  """
  ...

def expandvars(path: AnyStr) -> AnyStr:
  """
  Return the argument with environment variables expanded.  Substrings of the form `$name` or `${name}` are replaced by the value of environment variable *name*.  Malformed variable names and references to non-existing variables are left unchanged.
  """
  ...

extsep: LiteralString
"""
The character which separates the base filename from the extension; for example, the `'.'` in `os.py`. Also available via `os.path`.
"""

def isabs(s: StrOrBytesPath, /) -> bool:
  """
  Return `True` if *path* is an absolute pathname.  On Unix, that means it begins with a slash, on Windows that it begins with two (back)slashes, or a drive letter, colon, and (back)slash together.
  """
  ...

def isabs(s: StrOrBytesPath) -> bool:
  """
  Return `True` if *path* is an absolute pathname.  On Unix, that means it begins with a slash, on Windows that it begins with two (back)slashes, or a drive letter, colon, and (back)slash together.
  """
  ...

def islink(path: FileDescriptorOrPath) -> bool:
  """
  Return `True` if *path* refers to an existing directory entry that is a symbolic link.  Always `False` if symbolic links are not supported by the Python runtime.
  """
  ...

def ismount(path: FileDescriptorOrPath) -> bool:
  """
  Return `True` if pathname *path* is a `mount point`: a point in a file system where a different file system has been mounted.  On POSIX, the function checks whether *path*'s parent, `{path}/..`, is on a different device than *path*, or whether `{path}/..` and *path* point to the same i-node on the same device --- this should detect mount points for all Unix and POSIX variants.  It is not able to reliably detect bind mounts on the same filesystem.
  """
  ...

def lexists(path: FileDescriptorOrPath) -> bool:
  """
  Return `True` if *path* refers to an existing path, including broken symbolic links.   Equivalent to `exists` on platforms lacking
  """
  ...

def normcase(s: PathLike[AnyStr], /) -> AnyStr:
  """
  Normalize the case of a pathname.  On Windows, convert all characters in the pathname to lowercase, and also convert forward slashes to backward slashes. On other operating systems, return the path unchanged.
  """
  ...

def normcase(s: AnyOrLiteralStr, /) -> AnyOrLiteralStr:
  """
  Normalize the case of a pathname.  On Windows, convert all characters in the pathname to lowercase, and also convert forward slashes to backward slashes. On other operating systems, return the path unchanged.
  """
  ...

def normcase(s: PathLike[AnyStr]) -> AnyStr:
  """
  Normalize the case of a pathname.  On Windows, convert all characters in the pathname to lowercase, and also convert forward slashes to backward slashes. On other operating systems, return the path unchanged.
  """
  ...

def normcase(s: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Normalize the case of a pathname.  On Windows, convert all characters in the pathname to lowercase, and also convert forward slashes to backward slashes. On other operating systems, return the path unchanged.
  """
  ...

def normpath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Normalize a pathname by collapsing redundant separators and up-level references so that `A//B`, `A/B/`, `A/./B` and `A/foo/../B` all become `A/B`.  This string manipulation may change the meaning of a path that contains symbolic links.  On Windows, it converts forward slashes to backward slashes. To normalize case, use `normcase`.
  """
  ...

def normpath(path: AnyOrLiteralStr) -> AnyOrLiteralStr:
  """
  Normalize a pathname by collapsing redundant separators and up-level references so that `A//B`, `A/B/`, `A/./B` and `A/foo/../B` all become `A/B`.  This string manipulation may change the meaning of a path that contains symbolic links.  On Windows, it converts forward slashes to backward slashes. To normalize case, use `normcase`.
  """
  ...

pardir: LiteralString
"""
The constant string used by the operating system to refer to the parent directory. This is `'..'` for Windows and POSIX. Also available via
"""

pathsep: LiteralString
"""
The character conventionally used by the operating system to separate search path components (as in `PATH`), such as `':'` for POSIX or `';'` for Windows. Also available via `os.path`.
"""

def relpath(path: LiteralString, start: LiteralString | None=None) -> LiteralString:
  """
  Return a relative filepath to *path* either from the current directory or from an optional *start* directory.  This is a path computation:  the filesystem is not accessed to confirm the existence or nature of *path* or *start*.  On Windows, `ValueError` is raised when *path* and *start* are on different drives.
  """
  ...

def relpath(path: BytesPath, start: BytesPath | None=None) -> bytes:
  """
  Return a relative filepath to *path* either from the current directory or from an optional *start* directory.  This is a path computation:  the filesystem is not accessed to confirm the existence or nature of *path* or *start*.  On Windows, `ValueError` is raised when *path* and *start* are on different drives.
  """
  ...

def relpath(path: StrPath, start: StrPath | None=None) -> str:
  """
  Return a relative filepath to *path* either from the current directory or from an optional *start* directory.  This is a path computation:  the filesystem is not accessed to confirm the existence or nature of *path* or *start*.  On Windows, `ValueError` is raised when *path* and *start* are on different drives.
  """
  ...

sep: LiteralString
"""
Access `os.path.sep` as a `LiteralString` value after importing `os.path`.
"""

def split(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair, `(head, tail)` where *tail* is the last pathname component and *head* is everything leading up to that.  The *tail* part will never contain a slash; if *path* ends in a slash, *tail* will be empty.  If there is no slash in *path*, *head* will be empty.  If *path* is empty, both *head* and *tail* are empty.  Trailing slashes are stripped from *head* unless it is the root (one or more slashes only).
  """
  ...

def split(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair, `(head, tail)` where *tail* is the last pathname component and *head* is everything leading up to that.  The *tail* part will never contain a slash; if *path* ends in a slash, *tail* will be empty.  If there is no slash in *path*, *head* will be empty.  If *path* is empty, both *head* and *tail* are empty.  Trailing slashes are stripped from *head* unless it is the root (one or more slashes only).
  """
  ...

def split(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair, `(head, tail)` where *tail* is the last pathname component and *head* is everything leading up to that.  The *tail* part will never contain a slash; if *path* ends in a slash, *tail* will be empty.  If there is no slash in *path*, *head* will be empty.  If *path* is empty, both *head* and *tail* are empty.  Trailing slashes are stripped from *head* unless it is the root (one or more slashes only).
  """
  ...

def split(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair, `(head, tail)` where *tail* is the last pathname component and *head* is everything leading up to that.  The *tail* part will never contain a slash; if *path* ends in a slash, *tail* will be empty.  If there is no slash in *path*, *head* will be empty.  If *path* is empty, both *head* and *tail* are empty.  Trailing slashes are stripped from *head* unless it is the root (one or more slashes only).
  """
  ...

def splitdrive(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair `(drive, tail)` where *drive* is either a mount point or the empty string.  On systems which do not use drive specifications, *drive* will always be the empty string.  In all cases, `drive + tail` will be the same as *path*.
  """
  ...

def splitdrive(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair `(drive, tail)` where *drive* is either a mount point or the empty string.  On systems which do not use drive specifications, *drive* will always be the empty string.  In all cases, `drive + tail` will be the same as *path*.
  """
  ...

def splitdrive(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair `(drive, tail)` where *drive* is either a mount point or the empty string.  On systems which do not use drive specifications, *drive* will always be the empty string.  In all cases, `drive + tail` will be the same as *path*.
  """
  ...

def splitdrive(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair `(drive, tail)` where *drive* is either a mount point or the empty string.  On systems which do not use drive specifications, *drive* will always be the empty string.  In all cases, `drive + tail` will be the same as *path*.
  """
  ...

def splitext(p: PathLike[AnyStr], /) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair `(root, ext)`  such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def splitext(p: AnyOrLiteralStr, /) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair `(root, ext)`  such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def splitext(p: PathLike[AnyStr]) -> tuple[AnyStr, AnyStr]:
  """
  Split the pathname *path* into a pair `(root, ext)`  such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

def splitext(p: AnyOrLiteralStr) -> tuple[AnyOrLiteralStr, AnyOrLiteralStr]:
  """
  Split the pathname *path* into a pair `(root, ext)`  such that `root + ext == path`, and the extension, *ext*, is empty or begins with a period and contains at most one period.
  """
  ...

supports_unicode_filenames: bool
"""
`True` if arbitrary Unicode strings can be used as file names (within limitations imposed by the file system).
"""

def isjunction(path: StrOrBytesPath) -> bool:
  """
  Return `True` if *path* refers to an existing directory entry that is a junction.  Always return `False` if junctions are not supported on the current platform.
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

def isdevdrive(path: StrOrBytesPath) -> bool:
  """
  Return `True` if pathname *path* is located on a Windows Dev Drive. A Dev Drive is optimized for developer scenarios, and offers faster performance for reading and writing files. It is recommended for use for source code, temporary build directories, package caches, and other IO-intensive operations.
  """
  ...

ALL_BUT_LAST: _AllButLastType
"""
Reference `os.path.ALL_BUT_LAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(os.path, 'ALL_BUT_LAST')` on other platforms.
"""
