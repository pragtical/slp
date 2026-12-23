"""
Utility functions for copying and archiving files and directory trees.
"""

class Error(OSError):
  """
  Base class for I/O related errors.
  """

class SameFileError(Error):
  """
  Raised when source and destination are the same file.
  """

class SpecialFileError(OSError):
  """
  Raised when trying to do a kind of operation (e.g. copying) which is not supported on a special file (e.g. a named pipe)
  """

ExecError: RuntimeError
"""
Declared as `ExecError = RuntimeError`.
"""

class ExecError(OSError):
  """
  Unspecified run-time error.
  """

class ReadError(OSError):
  """
  Raised when an archive cannot be read
  """

class RegistryError(Exception):
  """
  Raised when a registry operation with the archiving and unpacking registries fails
  """

def copyfileobj(fsrc: SupportsRead[AnyStr], fdst: SupportsWrite[AnyStr], length: int=0) -> None:
  """
  copy data from file-like object fsrc to file-like object fdst
  """
  ...

def copyfile(src: StrOrBytesPath, dst: _StrOrBytesPathT, *, follow_symlinks: bool=True) -> _StrOrBytesPathT:
  """
  Copy data from src to dst in the most efficient way possible.
  """
  ...

def copymode(src: StrOrBytesPath, dst: StrOrBytesPath, *, follow_symlinks: bool=True) -> None:
  """
  Copy mode bits from src to dst.
  """
  ...

def copystat(src: StrOrBytesPath, dst: StrOrBytesPath, *, follow_symlinks: bool=True) -> None:
  """
  Copy file metadata
  """
  ...

def copy(src: StrPath, dst: _StrPathT, *, follow_symlinks: bool=True) -> _StrPathT | str:
  """
  Copy data and mode bits ("cp src dst"). Return the file's destination.
  """
  ...

def copy(src: BytesPath, dst: _BytesPathT, *, follow_symlinks: bool=True) -> _BytesPathT | bytes:
  """
  Copy data and mode bits ("cp src dst"). Return the file's destination.
  """
  ...

def copy2(src: StrPath, dst: _StrPathT, *, follow_symlinks: bool=True) -> _StrPathT | str:
  """
  Copy data and metadata. Return the file's destination.
  """
  ...

def copy2(src: BytesPath, dst: _BytesPathT, *, follow_symlinks: bool=True) -> _BytesPathT | bytes:
  """
  Copy data and metadata. Return the file's destination.
  """
  ...

def ignore_patterns(*patterns: StrPath) -> Callable[[Any, list[str]], set[str]]:
  """
  Function that can be used as copytree() ignore parameter.
  """
  ...

def copytree(src: StrPath, dst: _StrPathT, symlinks: bool=False, ignore: None | Callable[[str, list[str]], Iterable[str]] | Callable[[StrPath, list[str]], Iterable[str]]=None, copy_function: Callable[[str, str], object]=..., ignore_dangling_symlinks: bool=False, dirs_exist_ok: bool=False) -> _StrPathT:
  """
  Recursively copy a directory tree and return the destination directory.
  """
  ...

rmtree: _RmtreeType
"""
Recursively delete a directory tree.
"""

def move(src: StrPath, dst: _StrPathT, copy_function: _CopyFn=...) -> _StrPathT | str | MaybeNone:
  """
  Recursively move a file or directory to another location. This is similar to the Unix "mv" command. Return the file or directory's destination.
  """
  ...

def disk_usage(path: FileDescriptorOrPath) -> _ntuple_diskusage:
  """
  Return disk usage statistics about the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: str | int, group: None=None, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: None=None, *, group: str | int, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: None, group: str | int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: str | int, group: str | int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: str | int, group: None=None) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: None=None, *, group: str | int) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: None, group: str | int) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def chown(path: FileDescriptorOrPath, user: str | int, group: str | int) -> None:
  """
  Change owner user and group of the given path.
  """
  ...

def which(cmd: os.PathLike[str], mode: int=1, path: StrPath | None=None) -> NoReturn:
  """
  Given a command, mode, and a PATH string, return the path which conforms to the given mode on the PATH, or None if there is no such file.
  """
  ...

def which(cmd: StrPath, mode: int=1, path: StrPath | None=None) -> str | None:
  """
  Given a command, mode, and a PATH string, return the path which conforms to the given mode on the PATH, or None if there is no such file.
  """
  ...

def which(cmd: bytes, mode: int=1, path: StrPath | None=None) -> bytes | None:
  """
  Given a command, mode, and a PATH string, return the path which conforms to the given mode on the PATH, or None if there is no such file.
  """
  ...

def make_archive(base_name: str, format: str, root_dir: StrPath | None=None, base_dir: StrPath | None=None, verbose: bool=..., dry_run: bool=..., owner: str | None=None, group: str | None=None, logger: Any | None=None) -> str:
  """
  Create an archive file (eg. zip or tar).
  """
  ...

def get_archive_formats() -> list[tuple[str, str]]:
  """
  Returns a list of supported formats for archiving and unarchiving.
  """
  ...

def register_archive_format(name: str, function: Callable[..., object], extra_args: Sequence[tuple[str, Any] | list[Any]], description: str='') -> None:
  """
  Registers an archive format.
  """
  ...

def register_archive_format(name: str, function: Callable[[str, str], object], extra_args: None=None, description: str='') -> None:
  """
  Registers an archive format.
  """
  ...

def unregister_archive_format(name: str) -> None:
  """
  Remove the archive format *name* from the list of supported formats.
  """
  ...

def unpack_archive(filename: StrPath, extract_dir: StrPath | None=None, format: str | None=None, *, filter: _TarfileFilter | None=None) -> None:
  """
  Unpack an archive.
  """
  ...

def register_unpack_format(name: str, extensions: list[str], function: Callable[..., object], extra_args: Sequence[tuple[str, Any]], description: str='') -> None:
  """
  Registers an unpack format.
  """
  ...

def register_unpack_format(name: str, extensions: list[str], function: Callable[[str, str], object], extra_args: None=None, description: str='') -> None:
  """
  Registers an unpack format.
  """
  ...

def unregister_unpack_format(name: str) -> None:
  """
  Removes the pack format from the registry.
  """
  ...

def get_unpack_formats() -> list[tuple[str, list[str], str]]:
  """
  Returns a list of supported formats for unpacking.
  """
  ...

def get_terminal_size(fallback: tuple[int, int]=(80, 24)) -> os.terminal_size:
  """
  Get the size of the terminal window.
  """
  ...
