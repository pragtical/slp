"""
Object-oriented filesystem paths.
"""

class PurePath:
  """
  Base class for manipulating paths without I/O.
  """

  parser: ClassVar[types.ModuleType]
  """
  The implementation of the `os.path` module used for low-level path parsing and joining: either `!posixpath` or `!ntpath`.
  """

  def full_match(self, pattern: StrPath, *, case_sensitive: bool | None=None) -> bool:
    """
    Return True if this path matches the given glob-style pattern. The pattern is matched against the entire path.
    """
    ...

  parts: tuple[str, ...]
  """
  An object providing sequence-like access to the components in the filesystem path.
  """

  drive: str
  """
  The drive prefix (letter or UNC path), if any.
  """

  root: str
  """
  The root of the path, if any.
  """

  anchor: str
  """
  The concatenation of the drive and root, or ''.
  """

  name: str
  """
  The final path component, if any.
  """

  suffix: str
  """
  The final component's last suffix, if any.
  """

  suffixes: list[str]
  """
  A list of the final component's suffixes, if any.
  """

  stem: str
  """
  The final path component, minus its last suffix.
  """

  def as_posix(self) -> str:
    """
    Return the string representation of the path with forward (/) slashes.
    """
    ...

  def as_uri(self) -> str:
    """
    Return the path as a URI.
    """
    ...

  def is_absolute(self) -> bool:
    """
    True if the path is absolute (has both a root and, if applicable, a drive).
    """
    ...

  def is_reserved(self) -> bool:
    """
    Return True if the path contains one of the special names reserved by the system, if any.
    """
    ...

  def is_relative_to(self, other: StrPath) -> bool:
    """
    Return True if the path is relative to another path or False.
    """
    ...

  def is_relative_to(self, other: StrPath, /) -> bool:
    """
    Return True if the path is relative to another path or False.
    """
    ...

  def is_relative_to(self, other: StrPath, /, *_deprecated: StrPath) -> bool:
    """
    Return True if the path is relative to another path or False.
    """
    ...

  def match(self, path_pattern: str, *, case_sensitive: bool | None=None) -> bool:
    """
    Return True if this path matches the given pattern. If the pattern is relative, matching is done from the right; otherwise, the entire path is matched. The recursive wildcard '**' is *not* supported by this method.
    """
    ...

  def match(self, path_pattern: str) -> bool:
    """
    Return True if this path matches the given pattern. If the pattern is relative, matching is done from the right; otherwise, the entire path is matched. The recursive wildcard '**' is *not* supported by this method.
    """
    ...

  def relative_to(self, other: StrPath, *, walk_up: bool=False) -> PurePath:
    """
    Return the relative path to another path identified by the passed arguments. If the operation is not possible (because this is not related to the other path), raise ValueError.
    """
    ...

  def relative_to(self, other: StrPath, /, *, walk_up: bool=False) -> PurePath:
    """
    Return the relative path to another path identified by the passed arguments. If the operation is not possible (because this is not related to the other path), raise ValueError.
    """
    ...

  def relative_to(self, other: StrPath, /, *_deprecated: StrPath, walk_up: bool=False) -> PurePath:
    """
    Return the relative path to another path identified by the passed arguments. If the operation is not possible (because this is not related to the other path), raise ValueError.
    """
    ...

  def relative_to(self, *other: StrPath) -> PurePath:
    """
    Return the relative path to another path identified by the passed arguments. If the operation is not possible (because this is not related to the other path), raise ValueError.
    """
    ...

  def with_name(self, name: str) -> PurePath:
    """
    Return a new path with the file name changed.
    """
    ...

  def with_stem(self, stem: str) -> PurePath:
    """
    Return a new path with the stem changed.
    """
    ...

  def with_suffix(self, suffix: str) -> PurePath:
    """
    Return a new path with the file suffix changed. If the path has no suffix, add given suffix. If the given suffix is an empty string, remove the suffix from the path.
    """
    ...

  def joinpath(self, *other: StrPath) -> PurePath:
    """
    Combine this path with one or several arguments, and return a new path representing either a subpath (if all arguments are relative paths) or a totally different path (if one of the arguments is anchored).
    """
    ...

  parents: Sequence[Self]
  """
  A sequence of this path's logical parents.
  """

  parent: PurePath
  """
  The logical parent of the path.
  """

  def with_segments(self, *args: StrPath) -> PurePath:
    """
    Construct a new path object from any number of path-like objects. Subclasses may override this method to customize how new path objects are created from methods like `iterdir()`.
    """
    ...

class PurePosixPath(PurePath):
  """
  PurePath subclass for non-Windows systems.
  """

class PureWindowsPath(PurePath):
  """
  PurePath subclass for Windows systems.
  """

class Path(PurePath):
  """
  PurePath subclass that can make system calls.
  """

  def cwd(self) -> Path:
    """
    Return a new path pointing to the current working directory.
    """
    ...

  def stat(self, *, follow_symlinks: bool=True) -> stat_result:
    """
    Return the result of the stat() system call on this path, like os.stat() does.
    """
    ...

  def chmod(self, mode: int, *, follow_symlinks: bool=True) -> None:
    """
    Change the permissions of the path, like os.chmod().
    """
    ...

  def from_uri(self, uri: str) -> Path:
    """
    Return a new path from the given 'file' URI.
    """
    ...

  def is_dir(self, *, follow_symlinks: bool=True) -> bool:
    """
    Whether this path is a directory.
    """
    ...

  def is_file(self, *, follow_symlinks: bool=True) -> bool:
    """
    Whether this path is a regular file (also True for symlinks pointing to regular files).
    """
    ...

  def read_text(self, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> str:
    """
    Open the file in text mode, read it, and close the file.
    """
    ...

  def is_dir(self) -> bool:
    """
    Whether this path is a directory.
    """
    ...

  def is_file(self) -> bool:
    """
    Whether this path is a regular file (also True for symlinks pointing to regular files).
    """
    ...

  def read_text(self, encoding: str | None=None, errors: str | None=None) -> str:
    """
    Open the file in text mode, read it, and close the file.
    """
    ...

  def glob(self, pattern: str, *, case_sensitive: bool | None=None, recurse_symlinks: bool=False) -> Iterator[Self]:
    """
    Iterate over this subtree and yield all existing files (of any kind, including directories) matching the given relative pattern.
    """
    ...

  def rglob(self, pattern: str, *, case_sensitive: bool | None=None, recurse_symlinks: bool=False) -> Iterator[Self]:
    """
    Recursively yield all existing files (of any kind, including directories) matching the given relative pattern, anywhere in this subtree.
    """
    ...

  def glob(self, pattern: str, *, case_sensitive: bool | None=None) -> Generator[Self]:
    """
    Iterate over this subtree and yield all existing files (of any kind, including directories) matching the given relative pattern.
    """
    ...

  def rglob(self, pattern: str, *, case_sensitive: bool | None=None) -> Generator[Self]:
    """
    Recursively yield all existing files (of any kind, including directories) matching the given relative pattern, anywhere in this subtree.
    """
    ...

  def glob(self, pattern: str) -> Generator[Self]:
    """
    Iterate over this subtree and yield all existing files (of any kind, including directories) matching the given relative pattern.
    """
    ...

  def rglob(self, pattern: str) -> Generator[Self]:
    """
    Recursively yield all existing files (of any kind, including directories) matching the given relative pattern, anywhere in this subtree.
    """
    ...

  def exists(self, *, follow_symlinks: bool=True) -> bool:
    """
    Whether this path exists.
    """
    ...

  def exists(self) -> bool:
    """
    Whether this path exists.
    """
    ...

  def is_symlink(self) -> bool:
    """
    Whether this path is a symbolic link.
    """
    ...

  def is_socket(self) -> bool:
    """
    Whether this path is a socket.
    """
    ...

  def is_fifo(self) -> bool:
    """
    Whether this path is a FIFO.
    """
    ...

  def is_block_device(self) -> bool:
    """
    Whether this path is a block device.
    """
    ...

  def is_char_device(self) -> bool:
    """
    Whether this path is a character device.
    """
    ...

  def is_junction(self) -> bool:
    """
    Whether this path is a junction.
    """
    ...

  def iterdir(self) -> Generator[Self]:
    """
    Yield path objects of the directory contents.
    """
    ...

  def lchmod(self, mode: int) -> None:
    """
    Like chmod(), except if the path points to a symlink, the symlink's permissions are changed, rather than its target's.
    """
    ...

  def lstat(self) -> stat_result:
    """
    Like stat(), except if the path points to a symlink, the symlink's status information is returned, rather than its target's.
    """
    ...

  def mkdir(self, mode: int=511, parents: bool=False, exist_ok: bool=False, *, parent_mode: int | None=None) -> None:
    """
    Create a new directory at this given path.
    """
    ...

  def mkdir(self, mode: int=511, parents: bool=False, exist_ok: bool=False) -> None:
    """
    Create a new directory at this given path.
    """
    ...

  info: PathInfo
  """
  A PathInfo object that exposes the file type and other file attributes of this path.
  """

  def move_into(self, target_dir: _PathT) -> _PathT:
    """
    Move this file or directory tree into the given existing directory.
    """
    ...

  def move_into(self, target_dir: StrPath) -> Path:
    """
    Move this file or directory tree into the given existing directory.
    """
    ...

  def move(self, target: _PathT) -> _PathT:
    """
    Recursively move this file or directory tree to the given destination.
    """
    ...

  def move(self, target: StrPath) -> Path:
    """
    Recursively move this file or directory tree to the given destination.
    """
    ...

  def copy_into(self, target_dir: _PathT, *, follow_symlinks: bool=True, preserve_metadata: bool=False) -> _PathT:
    """
    Copy this file or directory tree into the given existing directory.
    """
    ...

  def copy_into(self, target_dir: StrPath, *, follow_symlinks: bool=True, preserve_metadata: bool=False) -> Path:
    """
    Copy this file or directory tree into the given existing directory.
    """
    ...

  def copy(self, target: _PathT, *, follow_symlinks: bool=True, preserve_metadata: bool=False) -> _PathT:
    """
    Recursively copy this file or directory tree to the given destination.
    """
    ...

  def copy(self, target: StrPath, *, follow_symlinks: bool=True, preserve_metadata: bool=False) -> Path:
    """
    Recursively copy this file or directory tree to the given destination.
    """
    ...

  def open(self, mode: OpenTextMode='r', buffering: int=-1, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def open(self, mode: OpenBinaryMode, buffering: Literal[0], encoding: None=None, errors: None=None, newline: None=None) -> FileIO:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def open(self, mode: OpenBinaryModeUpdating, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None) -> BufferedRandom:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def open(self, mode: OpenBinaryModeWriting, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None) -> BufferedWriter:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def open(self, mode: OpenBinaryModeReading, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None) -> BufferedReader:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def open(self, mode: OpenBinaryMode, buffering: int=-1, encoding: None=None, errors: None=None, newline: None=None) -> BinaryIO:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def open(self, mode: str, buffering: int=-1, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> IO[Any]:
    """
    Open the file pointed to by this path and return a file object, as the built-in open() function does.
    """
    ...

  def owner(self, *, follow_symlinks: bool=True) -> str:
    """
    Return the login name of the file owner.
    """
    ...

  def group(self, *, follow_symlinks: bool=True) -> str:
    """
    Return the group name of the file gid.
    """
    ...

  def owner(self) -> str:
    """
    Return the login name of the file owner.
    """
    ...

  def group(self) -> str:
    """
    Return the group name of the file gid.
    """
    ...

  def is_mount(self) -> bool:
    """
    Check if this path is a mount point
    """
    ...

  def readlink(self) -> Path:
    """
    Return the path to which the symbolic link points.
    """
    ...

  def rename(self, target: StrPath) -> Path:
    """
    Rename this path to the target path.
    """
    ...

  def replace(self, target: StrPath) -> Path:
    """
    Rename this path to the target path, overwriting if that path exists.
    """
    ...

  def resolve(self, strict: bool=False) -> Path:
    """
    Make the path absolute, resolving all symlinks on the way and also normalizing it.
    """
    ...

  def rmdir(self) -> None:
    """
    Remove this directory. The directory must be empty.
    """
    ...

  def symlink_to(self, target: StrOrBytesPath, target_is_directory: bool=False) -> None:
    """
    Make this path a symlink pointing to the target path. Note the order of arguments (link, target) is the reverse of os.symlink.
    """
    ...

  def hardlink_to(self, target: StrOrBytesPath) -> None:
    """
    Make this path a hard link pointing to the same file as *target*.
    """
    ...

  def touch(self, mode: int=438, exist_ok: bool=True) -> None:
    """
    Create this file with the given access mode, if it doesn't exist.
    """
    ...

  def unlink(self, missing_ok: bool=False) -> None:
    """
    Remove this file or link. If the path is a directory, use rmdir() instead.
    """
    ...

  def home(self) -> Path:
    """
    Return a new path pointing to expanduser('~').
    """
    ...

  def absolute(self) -> Path:
    """
    Return an absolute version of this path No normalization or symlink resolution is performed.
    """
    ...

  def expanduser(self) -> Path:
    """
    Return a new path with expanded ~ and ~user constructs (as returned by os.path.expanduser)
    """
    ...

  def read_bytes(self) -> bytes:
    """
    Open the file in bytes mode, read it, and close the file.
    """
    ...

  def samefile(self, other_path: StrPath) -> bool:
    """
    Return whether other_path is the same or not as this file (as returned by os.path.samefile()).
    """
    ...

  def write_bytes(self, data: ReadableBuffer) -> int:
    """
    Open the file in bytes mode, write to it, and close the file.
    """
    ...

  def write_text(self, data: str, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> int:
    """
    Open the file in text mode, write to it, and close the file.
    """
    ...

  def link_to(self, target: StrOrBytesPath) -> None:
    """
    Make the target path a hard link pointing to this path.
    """
    ...

  def walk(self, top_down: bool=True, on_error: Callable[[OSError], object] | None=None, follow_symlinks: bool=False) -> Iterator[tuple[Self, list[str], list[str]]]:
    """
    Walk the directory tree from this directory, similar to os.walk().
    """
    ...

  def as_uri(self) -> str:
    """
    Return the path as a URI.
    """
    ...

class PosixPath(Path, PurePosixPath):
  """
  Path subclass for non-Windows systems.
  """

class WindowsPath(Path, PureWindowsPath):
  """
  Path subclass for Windows systems.
  """

class UnsupportedOperation(NotImplementedError):
  """
  An exception that is raised when an unsupported operation is attempted.
  """
