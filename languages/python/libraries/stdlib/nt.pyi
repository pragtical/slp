"""
Import `nt` to access `environ`, `F_OK`, `O_APPEND`, `O_BINARY`.
"""

environ: dict[str, str]
"""
Access `nt.environ` as a `dict[str, str]` value after importing `nt`.
"""

F_OK: int
"""
Declared as `F_OK = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

O_APPEND: int
"""
Reference `nt.O_APPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_APPEND')` on other platforms.
"""

O_BINARY: int
"""
Reference `nt.O_BINARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_BINARY')` on other platforms.
"""

O_CREAT: int
"""
Reference `nt.O_CREAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_CREAT')` on other platforms.
"""

O_EXCL: int
"""
Reference `nt.O_EXCL` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_EXCL')` on other platforms.
"""

O_NOINHERIT: int
"""
Reference `nt.O_NOINHERIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_NOINHERIT')` on other platforms.
"""

O_RANDOM: int
"""
Reference `nt.O_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_RANDOM')` on other platforms.
"""

O_RDONLY: int
"""
Reference `nt.O_RDONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_RDONLY')` on other platforms.
"""

O_RDWR: int
"""
Reference `nt.O_RDWR` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_RDWR')` on other platforms.
"""

O_SEQUENTIAL: int
"""
Reference `nt.O_SEQUENTIAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_SEQUENTIAL')` on other platforms.
"""

O_SHORT_LIVED: int
"""
Reference `nt.O_SHORT_LIVED` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_SHORT_LIVED')` on other platforms.
"""

O_TEMPORARY: int
"""
Reference `nt.O_TEMPORARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_TEMPORARY')` on other platforms.
"""

O_TEXT: int
"""
Reference `nt.O_TEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_TEXT')` on other platforms.
"""

O_TRUNC: int
"""
Reference `nt.O_TRUNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_TRUNC')` on other platforms.
"""

O_WRONLY: int
"""
Reference `nt.O_WRONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'O_WRONLY')` on other platforms.
"""

P_DETACH: int
"""
Reference `nt.P_DETACH` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'P_DETACH')` on other platforms.
"""

P_NOWAIT: int
"""
Reference `nt.P_NOWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'P_NOWAIT')` on other platforms.
"""

P_NOWAITO: int
"""
Reference `nt.P_NOWAITO` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'P_NOWAITO')` on other platforms.
"""

P_OVERLAY: int
"""
Reference `nt.P_OVERLAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'P_OVERLAY')` on other platforms.
"""

P_WAIT: int
"""
Reference `nt.P_WAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'P_WAIT')` on other platforms.
"""

R_OK: int
"""
Declared as `R_OK = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

TMP_MAX: int
"""
Reference `nt.TMP_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'TMP_MAX')` on other platforms.
"""

W_OK: int
"""
Declared as `W_OK = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

X_OK: int
"""
Declared as `X_OK = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

class DirEntry:
  """
  Use `nt.DirEntry` in annotations or in `isinstance(value, nt.DirEntry)` for runtime classes.
  """

  name: AnyStr
  """
  Read `value.name` on a `DirEntry` instance. The annotated type is `AnyStr`.
  """

  path: AnyStr
  """
  Read `value.path` on a `DirEntry` instance. The annotated type is `AnyStr`.
  """

  def inode(self) -> int:
    """
    Call `obj.inode()` on a `DirEntry` instance. The annotated result is `int`.
    """
    ...

  def is_dir(self, *, follow_symlinks: bool=True) -> bool:
    """
    Call `obj.is_dir(follow_symlinks)` on a `DirEntry` instance. The annotated result is `bool`.
    """
    ...

  def is_file(self, *, follow_symlinks: bool=True) -> bool:
    """
    Call `obj.is_file(follow_symlinks)` on a `DirEntry` instance. The annotated result is `bool`.
    """
    ...

  def is_symlink(self) -> bool:
    """
    Call `obj.is_symlink()` on a `DirEntry` instance. The annotated result is `bool`.
    """
    ...

  def stat(self, *, follow_symlinks: bool=True) -> stat_result:
    """
    Call `obj.stat(follow_symlinks)` on a `DirEntry` instance. The annotated result is `stat_result`.
    """
    ...

  def is_junction(self) -> bool:
    """
    Call `obj.is_junction()` on a `DirEntry` instance. The annotated result is `bool`.
    """
    ...

def abort() -> NoReturn:
  """
  Call `nt.abort()`. The annotated result is `NoReturn`.
  """
  ...

def access(path: FileDescriptorOrPath, mode: int, *, dir_fd: int | None=None, effective_ids: bool=False, follow_symlinks: bool=True) -> bool:
  """
  Call `nt.access(path, mode, dir_fd, effective_ids, follow_symlinks)`. The annotated result is `bool`.
  """
  ...

def chdir(path: FileDescriptorOrPath) -> None:
  """
  Call `nt.chdir(path)`. The operation returns no value.
  """
  ...

def chmod(path: FileDescriptorOrPath, mode: int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `nt.chmod(path, mode, dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def close(fd: int) -> None:
  """
  Call `nt.close(fd)`. The operation returns no value.
  """
  ...

def closerange(fd_low: int, fd_high: int, /) -> None:
  """
  Call `nt.closerange(fd_low, fd_high)`. The operation returns no value.
  """
  ...

def cpu_count() -> int | None:
  """
  Call `nt.cpu_count()`. Check for `None` before using the result.
  """
  ...

def device_encoding(fd: int) -> str | None:
  """
  Call `nt.device_encoding(fd)`. Check for `None` before using the result.
  """
  ...

def dup(fd: int, /) -> int:
  """
  Call `nt.dup(fd)`. The annotated result is `int`.
  """
  ...

def dup2(fd: int, fd2: int, inheritable: bool=True) -> int:
  """
  Call `nt.dup2(fd, fd2, inheritable)`. The annotated result is `int`.
  """
  ...

error: OSError
"""
Declared as `error = OSError`.
"""

def execv(path: StrOrBytesPath, argv: _ExecVArgs, /) -> NoReturn:
  """
  Call `nt.execv(path, argv)`. The annotated result is `NoReturn`.
  """
  ...

def execve(path: FileDescriptorOrPath, argv: _ExecVArgs, env: _ExecEnv) -> NoReturn:
  """
  Call `nt.execve(path, argv, env)`. The annotated result is `NoReturn`.
  """
  ...

def fspath(path: str) -> str:
  """
  Call `nt.fspath(path)`. The annotated result is `str`.
  """
  ...

def fspath(path: bytes) -> bytes:
  """
  Call `nt.fspath(path)`. The annotated result is `bytes`.
  """
  ...

def fspath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Call `nt.fspath(path)`. The annotated result is `AnyStr`.
  """
  ...

def fstat(fd: int) -> stat_result:
  """
  Call `nt.fstat(fd)`. The annotated result is `stat_result`.
  """
  ...

def fsync(fd: FileDescriptorLike) -> None:
  """
  Call `nt.fsync(fd)`. The operation returns no value.
  """
  ...

def ftruncate(fd: int, length: int, /) -> None:
  """
  Call `nt.ftruncate(fd, length)`. The operation returns no value.
  """
  ...

def get_handle_inheritable(handle: int, /) -> bool:
  """
  Call `nt.get_handle_inheritable(handle)`. The annotated result is `bool`.
  """
  ...

def get_inheritable(fd: int, /) -> bool:
  """
  Call `nt.get_inheritable(fd)`. The annotated result is `bool`.
  """
  ...

def get_terminal_size(fd: int=..., /) -> terminal_size:
  """
  Call `nt.get_terminal_size(fd)`. The annotated result is `terminal_size`.
  """
  ...

def getcwd() -> str:
  """
  Call `nt.getcwd()`. The annotated result is `str`.
  """
  ...

def getcwdb() -> bytes:
  """
  Call `nt.getcwdb()`. The annotated result is `bytes`.
  """
  ...

def getlogin() -> str:
  """
  Call `nt.getlogin()`. The annotated result is `str`.
  """
  ...

def getpid() -> int:
  """
  Call `nt.getpid()`. The annotated result is `int`.
  """
  ...

def getppid() -> int:
  """
  Call `nt.getppid()`. The annotated result is `int`.
  """
  ...

def isatty(fd: int, /) -> bool:
  """
  Call `nt.isatty(fd)`. The annotated result is `bool`.
  """
  ...

def kill(pid: int, signal: int, /) -> None:
  """
  Call `nt.kill(pid, signal)`. The operation returns no value.
  """
  ...

def link(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `nt.link(src, dst, src_dir_fd, dst_dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def listdir(path: StrPath | None=None) -> list[str]:
  """
  Call `nt.listdir(path)`. The annotated result is `list[str]`.
  """
  ...

def listdir(path: BytesPath) -> list[bytes]:
  """
  Call `nt.listdir(path)`. The annotated result is `list[bytes]`.
  """
  ...

def listdir(path: int) -> list[str]:
  """
  Call `nt.listdir(path)`. The annotated result is `list[str]`.
  """
  ...

def lseek(fd: int, position: int, whence: int, /) -> int:
  """
  Call `nt.lseek(fd, position, whence)`. The annotated result is `int`.
  """
  ...

def lseek(fd: int, position: int, how: int, /) -> int:
  """
  Call `nt.lseek(fd, position, how)`. The annotated result is `int`.
  """
  ...

def lstat(path: StrOrBytesPath, *, dir_fd: int | None=None) -> stat_result:
  """
  Call `nt.lstat(path, dir_fd)`. The annotated result is `stat_result`.
  """
  ...

def mkdir(path: StrOrBytesPath, mode: int=511, *, dir_fd: int | None=None) -> None:
  """
  Call `nt.mkdir(path, mode, dir_fd)`. The operation returns no value.
  """
  ...

def open(path: StrOrBytesPath, flags: int, mode: int=511, *, dir_fd: int | None=None) -> int:
  """
  Call `nt.open(path, flags, mode, dir_fd)`. The annotated result is `int`.
  """
  ...

def pipe() -> tuple[int, int]:
  """
  Call `nt.pipe()`. The annotated result is `tuple[int, int]`.
  """
  ...

def putenv(name: StrOrBytesPath, value: StrOrBytesPath, /) -> None:
  """
  Call `nt.putenv(name, value)`. The operation returns no value.
  """
  ...

def putenv(name: str, value: str, /) -> None:
  """
  Call `nt.putenv(name, value)`. The operation returns no value.
  """
  ...

def read(fd: int, length: int, /) -> bytes:
  """
  Call `nt.read(fd, length)`. The annotated result is `bytes`.
  """
  ...

def readlink(path: GenericPath[AnyStr], *, dir_fd: int | None=None) -> AnyStr:
  """
  Call `nt.readlink(path, dir_fd)`. The annotated result is `AnyStr`.
  """
  ...

def remove(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Call `nt.remove(path, dir_fd)`. The operation returns no value.
  """
  ...

def rename(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None) -> None:
  """
  Call `nt.rename(src, dst, src_dir_fd, dst_dir_fd)`. The operation returns no value.
  """
  ...

def replace(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None) -> None:
  """
  Call `nt.replace(src, dst, src_dir_fd, dst_dir_fd)`. The operation returns no value.
  """
  ...

def rmdir(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Call `nt.rmdir(path, dir_fd)`. The operation returns no value.
  """
  ...

def scandir(path: None=None) -> _ScandirIterator[str]:
  """
  Call `nt.scandir(path)`. The annotated result is `_ScandirIterator[str]`.
  """
  ...

def scandir(path: int) -> _ScandirIterator[str]:
  """
  Call `nt.scandir(path)`. The annotated result is `_ScandirIterator[str]`.
  """
  ...

def scandir(path: GenericPath[AnyStr]) -> _ScandirIterator[AnyStr]:
  """
  Call `nt.scandir(path)`. The annotated result is `_ScandirIterator[AnyStr]`.
  """
  ...

def set_handle_inheritable(handle: int, inheritable: bool, /) -> None:
  """
  Call `nt.set_handle_inheritable(handle, inheritable)`. The operation returns no value.
  """
  ...

def set_inheritable(fd: int, inheritable: bool, /) -> None:
  """
  Call `nt.set_inheritable(fd, inheritable)`. The operation returns no value.
  """
  ...

def spawnv(mode: int, file: StrOrBytesPath, args: _ExecVArgs) -> int:
  """
  Call `nt.spawnv(mode, file, args)`. The annotated result is `int`.
  """
  ...

def spawnv(mode: int, path: StrOrBytesPath, argv: _ExecVArgs, /) -> int:
  """
  Call `nt.spawnv(mode, path, argv)`. The annotated result is `int`.
  """
  ...

def spawnve(mode: int, file: StrOrBytesPath, args: _ExecVArgs, env: _ExecEnv) -> int:
  """
  Call `nt.spawnve(mode, file, args, env)`. The annotated result is `int`.
  """
  ...

def spawnve(mode: int, path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv, /) -> int:
  """
  Call `nt.spawnve(mode, path, argv, env)`. The annotated result is `int`.
  """
  ...

def startfile(filepath: StrOrBytesPath, operation: str=..., arguments: str='', cwd: StrOrBytesPath | None=None, show_cmd: int=1) -> None:
  """
  Call `nt.startfile(filepath, operation, arguments, cwd, show_cmd)`. The operation returns no value.
  """
  ...

def stat(path: FileDescriptorOrPath, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> stat_result:
  """
  Call `nt.stat(path, dir_fd, follow_symlinks)`. The annotated result is `stat_result`.
  """
  ...

class stat_result:
  """
  Use `nt.stat_result` in annotations or in `isinstance(value, nt.stat_result)` for runtime classes.
  """

  st_mode: int
  """
  Read `value.st_mode` on a `stat_result` instance. The annotated type is `int`.
  """

  st_ino: int
  """
  Read `value.st_ino` on a `stat_result` instance. The annotated type is `int`.
  """

  st_dev: int
  """
  Read `value.st_dev` on a `stat_result` instance. The annotated type is `int`.
  """

  st_nlink: int
  """
  Read `value.st_nlink` on a `stat_result` instance. The annotated type is `int`.
  """

  st_uid: int
  """
  Read `value.st_uid` on a `stat_result` instance. The annotated type is `int`.
  """

  st_gid: int
  """
  Read `value.st_gid` on a `stat_result` instance. The annotated type is `int`.
  """

  st_size: int
  """
  Read `value.st_size` on a `stat_result` instance. The annotated type is `int`.
  """

  st_atime: float
  """
  Read `value.st_atime` on a `stat_result` instance. The annotated type is `float`.
  """

  st_mtime: float
  """
  Read `value.st_mtime` on a `stat_result` instance. The annotated type is `float`.
  """

  st_ctime: float
  """
  Read `value.st_ctime` on a `stat_result` instance. The annotated type is `float`.
  """

  st_atime_ns: int
  """
  Read `value.st_atime_ns` on a `stat_result` instance. The annotated type is `int`.
  """

  st_mtime_ns: int
  """
  Read `value.st_mtime_ns` on a `stat_result` instance. The annotated type is `int`.
  """

  st_ctime_ns: int
  """
  Read `value.st_ctime_ns` on a `stat_result` instance. The annotated type is `int`.
  """

  st_file_attributes: int
  """
  Read `value.st_file_attributes` on a `stat_result` instance. The annotated type is `int`.
  """

  st_reparse_tag: int
  """
  Read `value.st_reparse_tag` on a `stat_result` instance. The annotated type is `int`.
  """

  st_birthtime: float
  """
  Read `value.st_birthtime` on a `stat_result` instance. The annotated type is `float`.
  """

  st_birthtime_ns: int
  """
  Read `value.st_birthtime_ns` on a `stat_result` instance. The annotated type is `int`.
  """

  st_blocks: int
  """
  Read `value.st_blocks` on a `stat_result` instance. The annotated type is `int`.
  """

  st_blksize: int
  """
  Read `value.st_blksize` on a `stat_result` instance. The annotated type is `int`.
  """

  st_rdev: int
  """
  Read `value.st_rdev` on a `stat_result` instance. The annotated type is `int`.
  """

  st_gen: int
  """
  Read `value.st_gen` on a `stat_result` instance. The annotated type is `int`.
  """

  st_flags: int
  """
  Read `value.st_flags` on a `stat_result` instance. The annotated type is `int`.
  """

class statvfs_result:
  """
  Use `nt.statvfs_result` in annotations or in `isinstance(value, nt.statvfs_result)` for runtime classes.
  """

  f_bsize: int
  """
  Read `value.f_bsize` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_frsize: int
  """
  Read `value.f_frsize` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_blocks: int
  """
  Read `value.f_blocks` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_bfree: int
  """
  Read `value.f_bfree` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_bavail: int
  """
  Read `value.f_bavail` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_files: int
  """
  Read `value.f_files` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_ffree: int
  """
  Read `value.f_ffree` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_favail: int
  """
  Read `value.f_favail` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_flag: int
  """
  Read `value.f_flag` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_namemax: int
  """
  Read `value.f_namemax` on a `statvfs_result` instance. The annotated type is `int`.
  """

  f_fsid: int
  """
  Read `value.f_fsid` on a `statvfs_result` instance. The annotated type is `int`.
  """

def strerror(code: int, /) -> str:
  """
  Call `nt.strerror(code)`. The annotated result is `str`.
  """
  ...

def symlink(src: StrOrBytesPath, dst: StrOrBytesPath, target_is_directory: bool=False, *, dir_fd: int | None=None) -> None:
  """
  Call `nt.symlink(src, dst, target_is_directory, dir_fd)`. The operation returns no value.
  """
  ...

def system(command: StrOrBytesPath) -> int:
  """
  Call `nt.system(command)`. The annotated result is `int`.
  """
  ...

class terminal_size:
  """
  Use `nt.terminal_size` in annotations or in `isinstance(value, nt.terminal_size)` for runtime classes.
  """

  columns: int
  """
  Read `value.columns` on a `terminal_size` instance. The annotated type is `int`.
  """

  lines: int
  """
  Read `value.lines` on a `terminal_size` instance. The annotated type is `int`.
  """

def times() -> times_result:
  """
  Call `nt.times()`. The annotated result is `times_result`.
  """
  ...

class times_result:
  """
  Use `nt.times_result` in annotations or in `isinstance(value, nt.times_result)` for runtime classes.
  """

  user: float
  """
  Read `value.user` on a `times_result` instance. The annotated type is `float`.
  """

  system: float
  """
  Read `value.system` on a `times_result` instance. The annotated type is `float`.
  """

  children_user: float
  """
  Read `value.children_user` on a `times_result` instance. The annotated type is `float`.
  """

  children_system: float
  """
  Read `value.children_system` on a `times_result` instance. The annotated type is `float`.
  """

  elapsed: float
  """
  Read `value.elapsed` on a `times_result` instance. The annotated type is `float`.
  """

def truncate(path: FileDescriptorOrPath, length: int) -> None:
  """
  Call `nt.truncate(path, length)`. The operation returns no value.
  """
  ...

def umask(mask: int, /) -> int:
  """
  Call `nt.umask(mask)`. The annotated result is `int`.
  """
  ...

class uname_result:
  """
  Use `nt.uname_result` in annotations or in `isinstance(value, nt.uname_result)` for runtime classes.
  """

  sysname: str
  """
  Read `value.sysname` on a `uname_result` instance. The annotated type is `str`.
  """

  nodename: str
  """
  Read `value.nodename` on a `uname_result` instance. The annotated type is `str`.
  """

  release: str
  """
  Read `value.release` on a `uname_result` instance. The annotated type is `str`.
  """

  version: str
  """
  Read `value.version` on a `uname_result` instance. The annotated type is `str`.
  """

  machine: str
  """
  Read `value.machine` on a `uname_result` instance. The annotated type is `str`.
  """

def unlink(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Call `nt.unlink(path, dir_fd)`. The operation returns no value.
  """
  ...

def unsetenv(name: StrOrBytesPath, /) -> None:
  """
  Call `nt.unsetenv(name)`. The operation returns no value.
  """
  ...

def unsetenv(name: str, /) -> None:
  """
  Call `nt.unsetenv(name)`. The operation returns no value.
  """
  ...

def urandom(size: int, /) -> bytes:
  """
  Call `nt.urandom(size)`. The annotated result is `bytes`.
  """
  ...

def utime(path: FileDescriptorOrPath, times: tuple[int, int] | tuple[float, float] | None=None, *, ns: tuple[int, int]=..., dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `nt.utime(path, times, ns, dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def waitpid(pid: int, options: int, /) -> tuple[int, int]:
  """
  Call `nt.waitpid(pid, options)`. The annotated result is `tuple[int, int]`.
  """
  ...

def waitstatus_to_exitcode(status: int) -> int:
  """
  Call `nt.waitstatus_to_exitcode(status)`. The annotated result is `int`.
  """
  ...

def write(fd: int, data: ReadableBuffer, /) -> int:
  """
  Call `nt.write(fd, data)`. The annotated result is `int`.
  """
  ...

EX_OK: int
"""
Reference `nt.EX_OK` by name instead of assuming a particular numeric value. Check availability with `hasattr(nt, 'EX_OK')` on other platforms.
"""

def get_blocking(fd: int, /) -> bool:
  """
  Call `nt.get_blocking(fd)`. The annotated result is `bool`.
  """
  ...

def listdrives() -> list[str]:
  """
  Call `nt.listdrives()`. The annotated result is `list[str]`.
  """
  ...

def listmounts(volume: str) -> list[str]:
  """
  Call `nt.listmounts(volume)`. The annotated result is `list[str]`.
  """
  ...

def listvolumes() -> list[str]:
  """
  Call `nt.listvolumes()`. The annotated result is `list[str]`.
  """
  ...

def set_blocking(fd: int, blocking: bool, /) -> None:
  """
  Call `nt.set_blocking(fd, blocking)`. The operation returns no value.
  """
  ...

def fchmod(fd: int, mode: int) -> None:
  """
  Call `nt.fchmod(fd, mode)`. The operation returns no value.
  """
  ...

def lchmod(path: StrOrBytesPath, mode: int) -> None:
  """
  Call `nt.lchmod(path, mode)`. The operation returns no value.
  """
  ...

def readinto(fd: int, buffer: ReadableBuffer, /) -> int:
  """
  Call `nt.readinto(fd, buffer)`. The annotated result is `int`.
  """
  ...
