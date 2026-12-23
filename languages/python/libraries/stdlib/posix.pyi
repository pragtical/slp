"""
The most common POSIX system calls (normally used via module os).
"""

environ: dict[bytes, bytes]
"""
A dictionary representing the string environment at the time the interpreter was started. Keys and values are bytes on Unix and str on Windows. For example, `environ[b'HOME']` (`environ['HOME']` on Windows) is the pathname of your home directory, equivalent to `getenv("HOME")` in C.
"""

CLD_CONTINUED: int
"""
Reference `posix.CLD_CONTINUED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLD_CONTINUED')` on other platforms.
"""

CLD_DUMPED: int
"""
Reference `posix.CLD_DUMPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLD_DUMPED')` on other platforms.
"""

CLD_EXITED: int
"""
Reference `posix.CLD_EXITED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLD_EXITED')` on other platforms.
"""

CLD_KILLED: int
"""
Reference `posix.CLD_KILLED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLD_KILLED')` on other platforms.
"""

CLD_STOPPED: int
"""
Reference `posix.CLD_STOPPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLD_STOPPED')` on other platforms.
"""

CLD_TRAPPED: int
"""
Reference `posix.CLD_TRAPPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLD_TRAPPED')` on other platforms.
"""

EX_CANTCREAT: int
"""
Reference `posix.EX_CANTCREAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_CANTCREAT')` on other platforms.
"""

EX_CONFIG: int
"""
Reference `posix.EX_CONFIG` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_CONFIG')` on other platforms.
"""

EX_DATAERR: int
"""
Reference `posix.EX_DATAERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_DATAERR')` on other platforms.
"""

EX_IOERR: int
"""
Reference `posix.EX_IOERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_IOERR')` on other platforms.
"""

EX_NOHOST: int
"""
Reference `posix.EX_NOHOST` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_NOHOST')` on other platforms.
"""

EX_NOINPUT: int
"""
Reference `posix.EX_NOINPUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_NOINPUT')` on other platforms.
"""

EX_NOPERM: int
"""
Reference `posix.EX_NOPERM` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_NOPERM')` on other platforms.
"""

EX_NOUSER: int
"""
Reference `posix.EX_NOUSER` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_NOUSER')` on other platforms.
"""

EX_OK: int
"""
Reference `posix.EX_OK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_OK')` on other platforms.
"""

EX_OSERR: int
"""
Reference `posix.EX_OSERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_OSERR')` on other platforms.
"""

EX_OSFILE: int
"""
Reference `posix.EX_OSFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_OSFILE')` on other platforms.
"""

EX_PROTOCOL: int
"""
Reference `posix.EX_PROTOCOL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_PROTOCOL')` on other platforms.
"""

EX_SOFTWARE: int
"""
Reference `posix.EX_SOFTWARE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_SOFTWARE')` on other platforms.
"""

EX_TEMPFAIL: int
"""
Reference `posix.EX_TEMPFAIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_TEMPFAIL')` on other platforms.
"""

EX_UNAVAILABLE: int
"""
Reference `posix.EX_UNAVAILABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_UNAVAILABLE')` on other platforms.
"""

EX_USAGE: int
"""
Reference `posix.EX_USAGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_USAGE')` on other platforms.
"""

F_LOCK: int
"""
Reference `posix.F_LOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'F_LOCK')` on other platforms.
"""

F_OK: int
"""
Declared as `F_OK = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

F_TEST: int
"""
Reference `posix.F_TEST` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'F_TEST')` on other platforms.
"""

F_TLOCK: int
"""
Reference `posix.F_TLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'F_TLOCK')` on other platforms.
"""

F_ULOCK: int
"""
Reference `posix.F_ULOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'F_ULOCK')` on other platforms.
"""

NGROUPS_MAX: int
"""
Reference `posix.NGROUPS_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'NGROUPS_MAX')` on other platforms.
"""

O_ACCMODE: int
"""
Reference `posix.O_ACCMODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_ACCMODE')` on other platforms.
"""

O_APPEND: int
"""
Reference `posix.O_APPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_APPEND')` on other platforms.
"""

O_ASYNC: int
"""
Reference `posix.O_ASYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_ASYNC')` on other platforms.
"""

O_CLOEXEC: int
"""
Reference `posix.O_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_CLOEXEC')` on other platforms.
"""

O_CREAT: int
"""
Reference `posix.O_CREAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_CREAT')` on other platforms.
"""

O_DIRECTORY: int
"""
Reference `posix.O_DIRECTORY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_DIRECTORY')` on other platforms.
"""

O_DSYNC: int
"""
Reference `posix.O_DSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_DSYNC')` on other platforms.
"""

O_EXCL: int
"""
Reference `posix.O_EXCL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_EXCL')` on other platforms.
"""

O_FSYNC: int
"""
Reference `posix.O_FSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_FSYNC')` on other platforms.
"""

O_NDELAY: int
"""
Reference `posix.O_NDELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_NDELAY')` on other platforms.
"""

O_NOCTTY: int
"""
Reference `posix.O_NOCTTY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_NOCTTY')` on other platforms.
"""

O_NOFOLLOW: int
"""
Reference `posix.O_NOFOLLOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_NOFOLLOW')` on other platforms.
"""

O_NONBLOCK: int
"""
Reference `posix.O_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_NONBLOCK')` on other platforms.
"""

O_RDONLY: int
"""
Reference `posix.O_RDONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_RDONLY')` on other platforms.
"""

O_RDWR: int
"""
Reference `posix.O_RDWR` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_RDWR')` on other platforms.
"""

O_SYNC: int
"""
Reference `posix.O_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_SYNC')` on other platforms.
"""

O_TRUNC: int
"""
Reference `posix.O_TRUNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_TRUNC')` on other platforms.
"""

O_WRONLY: int
"""
Reference `posix.O_WRONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_WRONLY')` on other platforms.
"""

P_ALL: int
"""
Reference `posix.P_ALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'P_ALL')` on other platforms.
"""

P_PGID: int
"""
Reference `posix.P_PGID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'P_PGID')` on other platforms.
"""

P_PID: int
"""
Reference `posix.P_PID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'P_PID')` on other platforms.
"""

POSIX_SPAWN_CLOSE: int
"""
Declared as `POSIX_SPAWN_CLOSE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

POSIX_SPAWN_DUP2: int
"""
Declared as `POSIX_SPAWN_DUP2 = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

POSIX_SPAWN_OPEN: int
"""
Declared as `POSIX_SPAWN_OPEN = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

PRIO_PGRP: int
"""
Reference `posix.PRIO_PGRP` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_PGRP')` on other platforms.
"""

PRIO_PROCESS: int
"""
Reference `posix.PRIO_PROCESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_PROCESS')` on other platforms.
"""

PRIO_USER: int
"""
Reference `posix.PRIO_USER` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_USER')` on other platforms.
"""

R_OK: int
"""
Declared as `R_OK = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

RTLD_GLOBAL: int
"""
Reference `posix.RTLD_GLOBAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_GLOBAL')` on other platforms.
"""

RTLD_LAZY: int
"""
Reference `posix.RTLD_LAZY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_LAZY')` on other platforms.
"""

RTLD_LOCAL: int
"""
Reference `posix.RTLD_LOCAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_LOCAL')` on other platforms.
"""

RTLD_NODELETE: int
"""
Reference `posix.RTLD_NODELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_NODELETE')` on other platforms.
"""

RTLD_NOLOAD: int
"""
Reference `posix.RTLD_NOLOAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_NOLOAD')` on other platforms.
"""

RTLD_NOW: int
"""
Reference `posix.RTLD_NOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_NOW')` on other platforms.
"""

SCHED_FIFO: int
"""
Reference `posix.SCHED_FIFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_FIFO')` on other platforms.
"""

SCHED_OTHER: int
"""
Reference `posix.SCHED_OTHER` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_OTHER')` on other platforms.
"""

SCHED_RR: int
"""
Reference `posix.SCHED_RR` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_RR')` on other platforms.
"""

SEEK_DATA: int
"""
Declared as `SEEK_DATA = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_DATA: int
"""
Declared as `SEEK_DATA = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_HOLE: int
"""
Declared as `SEEK_HOLE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_HOLE: int
"""
Declared as `SEEK_HOLE = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

ST_NOSUID: int
"""
Reference `posix.ST_NOSUID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_NOSUID')` on other platforms.
"""

ST_RDONLY: int
"""
Reference `posix.ST_RDONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_RDONLY')` on other platforms.
"""

TMP_MAX: int
"""
Reference `posix.TMP_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'TMP_MAX')` on other platforms.
"""

W_OK: int
"""
Declared as `W_OK = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

WCONTINUED: int
"""
Reference `posix.WCONTINUED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'WCONTINUED')` on other platforms.
"""

def WCOREDUMP(status: int, /) -> bool:
  """
  Call `posix.WCOREDUMP(status)`. The annotated result is `bool`.
  """
  ...

WEXITED: int
"""
Reference `posix.WEXITED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'WEXITED')` on other platforms.
"""

def WEXITSTATUS(status: int) -> int:
  """
  Call `posix.WEXITSTATUS(status)`. The annotated result is `int`.
  """
  ...

def WIFCONTINUED(status: int) -> bool:
  """
  Call `posix.WIFCONTINUED(status)`. The annotated result is `bool`.
  """
  ...

def WIFEXITED(status: int) -> bool:
  """
  Call `posix.WIFEXITED(status)`. The annotated result is `bool`.
  """
  ...

def WIFSIGNALED(status: int) -> bool:
  """
  Call `posix.WIFSIGNALED(status)`. The annotated result is `bool`.
  """
  ...

def WIFSTOPPED(status: int) -> bool:
  """
  Call `posix.WIFSTOPPED(status)`. The annotated result is `bool`.
  """
  ...

WNOHANG: int
"""
Reference `posix.WNOHANG` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'WNOHANG')` on other platforms.
"""

WNOWAIT: int
"""
Reference `posix.WNOWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'WNOWAIT')` on other platforms.
"""

WSTOPPED: int
"""
Reference `posix.WSTOPPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'WSTOPPED')` on other platforms.
"""

def WSTOPSIG(status: int) -> int:
  """
  Call `posix.WSTOPSIG(status)`. The annotated result is `int`.
  """
  ...

def WTERMSIG(status: int) -> int:
  """
  Call `posix.WTERMSIG(status)`. The annotated result is `int`.
  """
  ...

WUNTRACED: int
"""
Reference `posix.WUNTRACED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'WUNTRACED')` on other platforms.
"""

X_OK: int
"""
Declared as `X_OK = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

class DirEntry:
  """
  Use `posix.DirEntry` in annotations or in `isinstance(value, posix.DirEntry)` for runtime classes.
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
  Call `posix.abort()`. The annotated result is `NoReturn`.
  """
  ...

def access(path: FileDescriptorOrPath, mode: int, *, dir_fd: int | None=None, effective_ids: bool=False, follow_symlinks: bool=True) -> bool:
  """
  Call `posix.access(path, mode, dir_fd, effective_ids, follow_symlinks)`. The annotated result is `bool`.
  """
  ...

def chdir(path: FileDescriptorOrPath) -> None:
  """
  Call `posix.chdir(path)`. The operation returns no value.
  """
  ...

def chmod(path: FileDescriptorOrPath, mode: int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `posix.chmod(path, mode, dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def chown(path: FileDescriptorOrPath, uid: int, gid: int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `posix.chown(path, uid, gid, dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def chroot(path: StrOrBytesPath) -> None:
  """
  Call `posix.chroot(path)`. The operation returns no value.
  """
  ...

def close(fd: int) -> None:
  """
  Call `posix.close(fd)`. The operation returns no value.
  """
  ...

def closerange(fd_low: int, fd_high: int, /) -> None:
  """
  Call `posix.closerange(fd_low, fd_high)`. The operation returns no value.
  """
  ...

def confstr(name: str | int, /) -> str | None:
  """
  Call `posix.confstr(name)`. Check for `None` before using the result.
  """
  ...

confstr_names: dict[str, int]
"""
Access `posix.confstr_names` as a `dict[str, int]` value after importing `posix`.
"""

def cpu_count() -> int | None:
  """
  Call `posix.cpu_count()`. Check for `None` before using the result.
  """
  ...

def ctermid() -> str:
  """
  Call `posix.ctermid()`. The annotated result is `str`.
  """
  ...

def device_encoding(fd: int) -> str | None:
  """
  Call `posix.device_encoding(fd)`. Check for `None` before using the result.
  """
  ...

def dup(fd: int, /) -> int:
  """
  Call `posix.dup(fd)`. The annotated result is `int`.
  """
  ...

def dup2(fd: int, fd2: int, inheritable: bool=True) -> int:
  """
  Call `posix.dup2(fd, fd2, inheritable)`. The annotated result is `int`.
  """
  ...

error: OSError
"""
Declared as `error = OSError`.
"""

def execv(path: StrOrBytesPath, argv: _ExecVArgs, /) -> NoReturn:
  """
  Call `posix.execv(path, argv)`. The annotated result is `NoReturn`.
  """
  ...

def execve(path: FileDescriptorOrPath, argv: _ExecVArgs, env: _ExecEnv) -> NoReturn:
  """
  Call `posix.execve(path, argv, env)`. The annotated result is `NoReturn`.
  """
  ...

def fchdir(fd: FileDescriptorLike) -> None:
  """
  Call `posix.fchdir(fd)`. The operation returns no value.
  """
  ...

def fchmod(fd: int, mode: int) -> None:
  """
  Call `posix.fchmod(fd, mode)`. The operation returns no value.
  """
  ...

def fchown(fd: int, uid: int, gid: int) -> None:
  """
  Call `posix.fchown(fd, uid, gid)`. The operation returns no value.
  """
  ...

def fork() -> int:
  """
  Call `posix.fork()`. The annotated result is `int`.
  """
  ...

def forkpty() -> tuple[int, int]:
  """
  Call `posix.forkpty()`. The annotated result is `tuple[int, int]`.
  """
  ...

def fpathconf(fd: int, name: str | int, /) -> int:
  """
  Call `posix.fpathconf(fd, name)`. The annotated result is `int`.
  """
  ...

def fspath(path: str) -> str:
  """
  Call `posix.fspath(path)`. The annotated result is `str`.
  """
  ...

def fspath(path: bytes) -> bytes:
  """
  Call `posix.fspath(path)`. The annotated result is `bytes`.
  """
  ...

def fspath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Call `posix.fspath(path)`. The annotated result is `AnyStr`.
  """
  ...

def fstat(fd: int) -> stat_result:
  """
  Call `posix.fstat(fd)`. The annotated result is `stat_result`.
  """
  ...

def fstatvfs(fd: int, /) -> statvfs_result:
  """
  Call `posix.fstatvfs(fd)`. The annotated result is `statvfs_result`.
  """
  ...

def fsync(fd: FileDescriptorLike) -> None:
  """
  Call `posix.fsync(fd)`. The operation returns no value.
  """
  ...

def ftruncate(fd: int, length: int, /) -> None:
  """
  Call `posix.ftruncate(fd, length)`. The operation returns no value.
  """
  ...

def get_blocking(fd: int, /) -> bool:
  """
  Call `posix.get_blocking(fd)`. The annotated result is `bool`.
  """
  ...

def get_inheritable(fd: int, /) -> bool:
  """
  Call `posix.get_inheritable(fd)`. The annotated result is `bool`.
  """
  ...

def get_terminal_size(fd: int=..., /) -> terminal_size:
  """
  Call `posix.get_terminal_size(fd)`. The annotated result is `terminal_size`.
  """
  ...

def getcwd() -> str:
  """
  Call `posix.getcwd()`. The annotated result is `str`.
  """
  ...

def getcwdb() -> bytes:
  """
  Call `posix.getcwdb()`. The annotated result is `bytes`.
  """
  ...

def getegid() -> int:
  """
  Call `posix.getegid()`. The annotated result is `int`.
  """
  ...

def geteuid() -> int:
  """
  Call `posix.geteuid()`. The annotated result is `int`.
  """
  ...

def getgid() -> int:
  """
  Call `posix.getgid()`. The annotated result is `int`.
  """
  ...

def getgrouplist(user: str, group: int, /) -> list[int]:
  """
  Call `posix.getgrouplist(user, group)`. The annotated result is `list[int]`.
  """
  ...

def getgroups() -> list[int]:
  """
  Call `posix.getgroups()`. The annotated result is `list[int]`.
  """
  ...

def getloadavg() -> tuple[float, float, float]:
  """
  Call `posix.getloadavg()`. The annotated result is `tuple[float, float, float]`.
  """
  ...

def getlogin() -> str:
  """
  Call `posix.getlogin()`. The annotated result is `str`.
  """
  ...

def getpgid(pid: int) -> int:
  """
  Call `posix.getpgid(pid)`. The annotated result is `int`.
  """
  ...

def getpgrp() -> int:
  """
  Call `posix.getpgrp()`. The annotated result is `int`.
  """
  ...

def getpid() -> int:
  """
  Call `posix.getpid()`. The annotated result is `int`.
  """
  ...

def getppid() -> int:
  """
  Call `posix.getppid()`. The annotated result is `int`.
  """
  ...

def getpriority(which: int, who: int) -> int:
  """
  Call `posix.getpriority(which, who)`. The annotated result is `int`.
  """
  ...

def getsid(pid: int, /) -> int:
  """
  Call `posix.getsid(pid)`. The annotated result is `int`.
  """
  ...

def getuid() -> int:
  """
  Call `posix.getuid()`. The annotated result is `int`.
  """
  ...

def initgroups(username: str, gid: int, /) -> None:
  """
  Call `posix.initgroups(username, gid)`. The operation returns no value.
  """
  ...

def isatty(fd: int, /) -> bool:
  """
  Call `posix.isatty(fd)`. The annotated result is `bool`.
  """
  ...

def kill(pid: int, signal: int, /) -> None:
  """
  Call `posix.kill(pid, signal)`. The operation returns no value.
  """
  ...

def killpg(pgid: int, signal: int, /) -> None:
  """
  Call `posix.killpg(pgid, signal)`. The operation returns no value.
  """
  ...

def lchown(path: StrOrBytesPath, uid: int, gid: int) -> None:
  """
  Call `posix.lchown(path, uid, gid)`. The operation returns no value.
  """
  ...

def link(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `posix.link(src, dst, src_dir_fd, dst_dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def listdir(path: StrPath | None=None) -> list[str]:
  """
  Call `posix.listdir(path)`. The annotated result is `list[str]`.
  """
  ...

def listdir(path: BytesPath) -> list[bytes]:
  """
  Call `posix.listdir(path)`. The annotated result is `list[bytes]`.
  """
  ...

def listdir(path: int) -> list[str]:
  """
  Call `posix.listdir(path)`. The annotated result is `list[str]`.
  """
  ...

def lockf(fd: int, command: int, length: int, /) -> None:
  """
  Call `posix.lockf(fd, command, length)`. The operation returns no value.
  """
  ...

def lseek(fd: int, position: int, whence: int, /) -> int:
  """
  Call `posix.lseek(fd, position, whence)`. The annotated result is `int`.
  """
  ...

def lseek(fd: int, position: int, how: int, /) -> int:
  """
  Call `posix.lseek(fd, position, how)`. The annotated result is `int`.
  """
  ...

def lstat(path: StrOrBytesPath, *, dir_fd: int | None=None) -> stat_result:
  """
  Call `posix.lstat(path, dir_fd)`. The annotated result is `stat_result`.
  """
  ...

def major(device: int, /) -> int:
  """
  Call `posix.major(device)`. The annotated result is `int`.
  """
  ...

def makedev(major: int, minor: int, /) -> int:
  """
  Call `posix.makedev(major, minor)`. The annotated result is `int`.
  """
  ...

def minor(device: int, /) -> int:
  """
  Call `posix.minor(device)`. The annotated result is `int`.
  """
  ...

def mkdir(path: StrOrBytesPath, mode: int=511, *, dir_fd: int | None=None) -> None:
  """
  Call `posix.mkdir(path, mode, dir_fd)`. The operation returns no value.
  """
  ...

def mkfifo(path: StrOrBytesPath, mode: int=438, *, dir_fd: int | None=None) -> None:
  """
  Call `posix.mkfifo(path, mode, dir_fd)`. The operation returns no value.
  """
  ...

def mknod(path: StrOrBytesPath, mode: int=384, device: int=0, *, dir_fd: int | None=None) -> None:
  """
  Call `posix.mknod(path, mode, device, dir_fd)`. The operation returns no value.
  """
  ...

def nice(increment: int, /) -> int:
  """
  Call `posix.nice(increment)`. The annotated result is `int`.
  """
  ...

def open(path: StrOrBytesPath, flags: int, mode: int=511, *, dir_fd: int | None=None) -> int:
  """
  Call `posix.open(path, flags, mode, dir_fd)`. The annotated result is `int`.
  """
  ...

def openpty() -> tuple[int, int]:
  """
  Call `posix.openpty()`. The annotated result is `tuple[int, int]`.
  """
  ...

def pathconf(path: FileDescriptorOrPath, name: str | int) -> int:
  """
  Call `posix.pathconf(path, name)`. The annotated result is `int`.
  """
  ...

pathconf_names: dict[str, int]
"""
Access `posix.pathconf_names` as a `dict[str, int]` value after importing `posix`.
"""

def pipe() -> tuple[int, int]:
  """
  Call `posix.pipe()`. The annotated result is `tuple[int, int]`.
  """
  ...

def posix_spawn(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int | None=None, resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param] | None=None) -> int:
  """
  Call `posix.posix_spawn(path, argv, env, file_actions, setpgroup, resetids, setsid, setsigmask, setsigdef, scheduler)`. The annotated result is `int`.
  """
  ...

def posix_spawn(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Call `posix.posix_spawn(path, argv, env, file_actions, setpgroup, resetids, setsid, setsigmask, setsigdef, scheduler)`. The annotated result is `int`.
  """
  ...

def posix_spawn(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Call `posix.posix_spawn(path, argv, env, file_actions, setpgroup, resetids, setsid, setsigmask, setsigdef, scheduler)`. The annotated result is `int`.
  """
  ...

def posix_spawnp(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int | None=None, resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param] | None=None) -> int:
  """
  Call `posix.posix_spawnp(path, argv, env, file_actions, setpgroup, resetids, setsid, setsigmask, setsigdef, scheduler)`. The annotated result is `int`.
  """
  ...

def posix_spawnp(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Call `posix.posix_spawnp(path, argv, env, file_actions, setpgroup, resetids, setsid, setsigmask, setsigdef, scheduler)`. The annotated result is `int`.
  """
  ...

def posix_spawnp(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Call `posix.posix_spawnp(path, argv, env, file_actions, setpgroup, resetids, setsid, setsigmask, setsigdef, scheduler)`. The annotated result is `int`.
  """
  ...

def pread(fd: int, length: int, offset: int, /) -> bytes:
  """
  Call `posix.pread(fd, length, offset)`. The annotated result is `bytes`.
  """
  ...

def preadv(fd: int, buffers: SupportsLenAndGetItem[WriteableBuffer], offset: int, flags: int=0, /) -> int:
  """
  Call `posix.preadv(fd, buffers, offset, flags)`. The annotated result is `int`.
  """
  ...

def putenv(name: StrOrBytesPath, value: StrOrBytesPath, /) -> None:
  """
  Call `posix.putenv(name, value)`. The operation returns no value.
  """
  ...

def putenv(name: str, value: str, /) -> None:
  """
  Call `posix.putenv(name, value)`. The operation returns no value.
  """
  ...

def pwrite(fd: int, buffer: ReadableBuffer, offset: int, /) -> int:
  """
  Call `posix.pwrite(fd, buffer, offset)`. The annotated result is `int`.
  """
  ...

def pwritev(fd: int, buffers: SupportsLenAndGetItem[ReadableBuffer], offset: int, flags: int=0, /) -> int:
  """
  Call `posix.pwritev(fd, buffers, offset, flags)`. The annotated result is `int`.
  """
  ...

def read(fd: int, length: int, /) -> bytes:
  """
  Call `posix.read(fd, length)`. The annotated result is `bytes`.
  """
  ...

def readlink(path: GenericPath[AnyStr], *, dir_fd: int | None=None) -> AnyStr:
  """
  Call `posix.readlink(path, dir_fd)`. The annotated result is `AnyStr`.
  """
  ...

def readv(fd: int, buffers: SupportsLenAndGetItem[WriteableBuffer], /) -> int:
  """
  Call `posix.readv(fd, buffers)`. The annotated result is `int`.
  """
  ...

def register_at_fork(*, before: Callable[..., Any] | None=..., after_in_parent: Callable[..., Any] | None=..., after_in_child: Callable[..., Any] | None=...) -> None:
  """
  Call `posix.register_at_fork(before, after_in_parent, after_in_child)`. The operation returns no value.
  """
  ...

def remove(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Call `posix.remove(path, dir_fd)`. The operation returns no value.
  """
  ...

def rename(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None) -> None:
  """
  Call `posix.rename(src, dst, src_dir_fd, dst_dir_fd)`. The operation returns no value.
  """
  ...

def replace(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None) -> None:
  """
  Call `posix.replace(src, dst, src_dir_fd, dst_dir_fd)`. The operation returns no value.
  """
  ...

def rmdir(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Call `posix.rmdir(path, dir_fd)`. The operation returns no value.
  """
  ...

def scandir(path: None=None) -> _ScandirIterator[str]:
  """
  Call `posix.scandir(path)`. The annotated result is `_ScandirIterator[str]`.
  """
  ...

def scandir(path: int) -> _ScandirIterator[str]:
  """
  Call `posix.scandir(path)`. The annotated result is `_ScandirIterator[str]`.
  """
  ...

def scandir(path: GenericPath[AnyStr]) -> _ScandirIterator[AnyStr]:
  """
  Call `posix.scandir(path)`. The annotated result is `_ScandirIterator[AnyStr]`.
  """
  ...

def sched_get_priority_max(policy: int) -> int:
  """
  Call `posix.sched_get_priority_max(policy)`. The annotated result is `int`.
  """
  ...

def sched_get_priority_min(policy: int) -> int:
  """
  Call `posix.sched_get_priority_min(policy)`. The annotated result is `int`.
  """
  ...

class sched_param:
  """
  Use `posix.sched_param` in annotations or in `isinstance(value, posix.sched_param)` for runtime classes.
  """

  sched_priority: int
  """
  Read `value.sched_priority` on a `sched_param` instance. The annotated type is `int`.
  """

def sched_yield() -> None:
  """
  Call `posix.sched_yield()`. The operation returns no value.
  """
  ...

def sendfile(out_fd: FileDescriptor, in_fd: FileDescriptor, offset: int | None, count: int) -> int:
  """
  Call `posix.sendfile(out_fd, in_fd, offset, count)`. The annotated result is `int`.
  """
  ...

def sendfile(out_fd: FileDescriptor, in_fd: FileDescriptor, offset: int, count: int, headers: Sequence[ReadableBuffer]=(), trailers: Sequence[ReadableBuffer]=(), flags: int=0) -> int:
  """
  Call `posix.sendfile(out_fd, in_fd, offset, count, headers, trailers, flags)`. The annotated result is `int`.
  """
  ...

def set_blocking(fd: int, blocking: bool, /) -> None:
  """
  Call `posix.set_blocking(fd, blocking)`. The operation returns no value.
  """
  ...

def set_inheritable(fd: int, inheritable: bool, /) -> None:
  """
  Call `posix.set_inheritable(fd, inheritable)`. The operation returns no value.
  """
  ...

def setegid(egid: int, /) -> None:
  """
  Call `posix.setegid(egid)`. The operation returns no value.
  """
  ...

def seteuid(euid: int, /) -> None:
  """
  Call `posix.seteuid(euid)`. The operation returns no value.
  """
  ...

def setgid(gid: int, /) -> None:
  """
  Call `posix.setgid(gid)`. The operation returns no value.
  """
  ...

def setgroups(groups: Sequence[int], /) -> None:
  """
  Call `posix.setgroups(groups)`. The operation returns no value.
  """
  ...

def setpgid(pid: int, pgrp: int, /) -> None:
  """
  Call `posix.setpgid(pid, pgrp)`. The operation returns no value.
  """
  ...

def setpgrp() -> None:
  """
  Call `posix.setpgrp()`. The operation returns no value.
  """
  ...

def setpriority(which: int, who: int, priority: int) -> None:
  """
  Call `posix.setpriority(which, who, priority)`. The operation returns no value.
  """
  ...

def setregid(rgid: int, egid: int, /) -> None:
  """
  Call `posix.setregid(rgid, egid)`. The operation returns no value.
  """
  ...

def setreuid(ruid: int, euid: int, /) -> None:
  """
  Call `posix.setreuid(ruid, euid)`. The operation returns no value.
  """
  ...

def setsid() -> None:
  """
  Call `posix.setsid()`. The operation returns no value.
  """
  ...

def setuid(uid: int, /) -> None:
  """
  Call `posix.setuid(uid)`. The operation returns no value.
  """
  ...

def stat(path: FileDescriptorOrPath, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> stat_result:
  """
  Call `posix.stat(path, dir_fd, follow_symlinks)`. The annotated result is `stat_result`.
  """
  ...

class stat_result:
  """
  Use `posix.stat_result` in annotations or in `isinstance(value, posix.stat_result)` for runtime classes.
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

def statvfs(path: FileDescriptorOrPath) -> statvfs_result:
  """
  Call `posix.statvfs(path)`. The annotated result is `statvfs_result`.
  """
  ...

class statvfs_result:
  """
  Use `posix.statvfs_result` in annotations or in `isinstance(value, posix.statvfs_result)` for runtime classes.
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
  Call `posix.strerror(code)`. The annotated result is `str`.
  """
  ...

def symlink(src: StrOrBytesPath, dst: StrOrBytesPath, target_is_directory: bool=False, *, dir_fd: int | None=None) -> None:
  """
  Call `posix.symlink(src, dst, target_is_directory, dir_fd)`. The operation returns no value.
  """
  ...

def sync() -> None:
  """
  Call `posix.sync()`. The operation returns no value.
  """
  ...

def sysconf(name: str | int, /) -> int:
  """
  Call `posix.sysconf(name)`. The annotated result is `int`.
  """
  ...

sysconf_names: dict[str, int]
"""
Access `posix.sysconf_names` as a `dict[str, int]` value after importing `posix`.
"""

def system(command: StrOrBytesPath) -> int:
  """
  Call `posix.system(command)`. The annotated result is `int`.
  """
  ...

def tcgetpgrp(fd: int, /) -> int:
  """
  Call `posix.tcgetpgrp(fd)`. The annotated result is `int`.
  """
  ...

def tcsetpgrp(fd: int, pgid: int, /) -> None:
  """
  Call `posix.tcsetpgrp(fd, pgid)`. The operation returns no value.
  """
  ...

class terminal_size:
  """
  Use `posix.terminal_size` in annotations or in `isinstance(value, posix.terminal_size)` for runtime classes.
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
  Call `posix.times()`. The annotated result is `times_result`.
  """
  ...

class times_result:
  """
  Use `posix.times_result` in annotations or in `isinstance(value, posix.times_result)` for runtime classes.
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
  Call `posix.truncate(path, length)`. The operation returns no value.
  """
  ...

def ttyname(fd: int, /) -> str:
  """
  Call `posix.ttyname(fd)`. The annotated result is `str`.
  """
  ...

def umask(mask: int, /) -> int:
  """
  Call `posix.umask(mask)`. The annotated result is `int`.
  """
  ...

def uname() -> uname_result:
  """
  Call `posix.uname()`. The annotated result is `uname_result`.
  """
  ...

class uname_result:
  """
  Use `posix.uname_result` in annotations or in `isinstance(value, posix.uname_result)` for runtime classes.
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
  Call `posix.unlink(path, dir_fd)`. The operation returns no value.
  """
  ...

def unsetenv(name: StrOrBytesPath, /) -> None:
  """
  Call `posix.unsetenv(name)`. The operation returns no value.
  """
  ...

def unsetenv(name: str, /) -> None:
  """
  Call `posix.unsetenv(name)`. The operation returns no value.
  """
  ...

def urandom(size: int, /) -> bytes:
  """
  Call `posix.urandom(size)`. The annotated result is `bytes`.
  """
  ...

def utime(path: FileDescriptorOrPath, times: tuple[int, int] | tuple[float, float] | None=None, *, ns: tuple[int, int]=..., dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Call `posix.utime(path, times, ns, dir_fd, follow_symlinks)`. The operation returns no value.
  """
  ...

def wait() -> tuple[int, int]:
  """
  Call `posix.wait()`. The annotated result is `tuple[int, int]`.
  """
  ...

def wait3(options: int) -> tuple[int, int, struct_rusage]:
  """
  Call `posix.wait3(options)`. The annotated result is `tuple[int, int, struct_rusage]`.
  """
  ...

def wait4(pid: int, options: int) -> tuple[int, int, struct_rusage]:
  """
  Call `posix.wait4(pid, options)`. The annotated result is `tuple[int, int, struct_rusage]`.
  """
  ...

def waitpid(pid: int, options: int, /) -> tuple[int, int]:
  """
  Call `posix.waitpid(pid, options)`. The annotated result is `tuple[int, int]`.
  """
  ...

def waitstatus_to_exitcode(status: int) -> int:
  """
  Call `posix.waitstatus_to_exitcode(status)`. The annotated result is `int`.
  """
  ...

def write(fd: int, data: ReadableBuffer, /) -> int:
  """
  Call `posix.write(fd, data)`. The annotated result is `int`.
  """
  ...

def writev(fd: int, buffers: SupportsLenAndGetItem[ReadableBuffer], /) -> int:
  """
  Call `posix.writev(fd, buffers)`. The annotated result is `int`.
  """
  ...

def login_tty(fd: int, /) -> None:
  """
  Call `posix.login_tty(fd)`. The operation returns no value.
  """
  ...

def grantpt(fd: FileDescriptorLike, /) -> None:
  """
  Call `posix.grantpt(fd)`. The operation returns no value.
  """
  ...

def posix_openpt(oflag: int, /) -> int:
  """
  Call `posix.posix_openpt(oflag)`. The annotated result is `int`.
  """
  ...

def ptsname(fd: FileDescriptorLike, /) -> str:
  """
  Call `posix.ptsname(fd)`. The annotated result is `str`.
  """
  ...

def unlockpt(fd: FileDescriptorLike, /) -> None:
  """
  Call `posix.unlockpt(fd)`. The operation returns no value.
  """
  ...

POSIX_SPAWN_CLOSEFROM: int
"""
Reference `posix.POSIX_SPAWN_CLOSEFROM` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_SPAWN_CLOSEFROM')` on other platforms.
"""

TFD_CLOEXEC: int
"""
Reference `posix.TFD_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'TFD_CLOEXEC')` on other platforms.
"""

TFD_NONBLOCK: int
"""
Reference `posix.TFD_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'TFD_NONBLOCK')` on other platforms.
"""

TFD_TIMER_ABSTIME: int
"""
Declared as `TFD_TIMER_ABSTIME = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

TFD_TIMER_CANCEL_ON_SET: int
"""
Declared as `TFD_TIMER_CANCEL_ON_SET = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

def timerfd_create(clockid: int, /, *, flags: int=0) -> int:
  """
  Call `posix.timerfd_create(clockid, flags)`. The annotated result is `int`.
  """
  ...

def timerfd_gettime(fd: FileDescriptor, /) -> tuple[float, float]:
  """
  Call `posix.timerfd_gettime(fd)`. The annotated result is `tuple[float, float]`.
  """
  ...

def timerfd_gettime_ns(fd: FileDescriptor, /) -> tuple[int, int]:
  """
  Call `posix.timerfd_gettime_ns(fd)`. The annotated result is `tuple[int, int]`.
  """
  ...

def timerfd_settime(fd: FileDescriptor, /, *, flags: int=0, initial: float=0.0, interval: float=0.0) -> tuple[float, float]:
  """
  Call `posix.timerfd_settime(fd, flags, initial, interval)`. The annotated result is `tuple[float, float]`.
  """
  ...

def timerfd_settime_ns(fd: FileDescriptor, /, *, flags: int=0, initial: int=0, interval: int=0) -> tuple[int, int]:
  """
  Call `posix.timerfd_settime_ns(fd, flags, initial, interval)`. The annotated result is `tuple[int, int]`.
  """
  ...

def readinto(fd: int, buffer: ReadableBuffer, /) -> int:
  """
  Call `posix.readinto(fd, buffer)`. The annotated result is `int`.
  """
  ...

SCHED_DEADLINE: int
"""
Reference `posix.SCHED_DEADLINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_DEADLINE')` on other platforms.
"""

SCHED_NORMAL: int
"""
Reference `posix.SCHED_NORMAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_NORMAL')` on other platforms.
"""

O_EXLOCK: int
"""
Reference `posix.O_EXLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_EXLOCK')` on other platforms.
"""

O_SHLOCK: int
"""
Reference `posix.O_SHLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_SHLOCK')` on other platforms.
"""

def chflags(path: StrOrBytesPath, flags: int, follow_symlinks: bool=True) -> None:
  """
  Call `posix.chflags(path, flags, follow_symlinks)`. The operation returns no value.
  """
  ...

def lchflags(path: StrOrBytesPath, flags: int) -> None:
  """
  Call `posix.lchflags(path, flags)`. The operation returns no value.
  """
  ...

def lchmod(path: StrOrBytesPath, mode: int) -> None:
  """
  Call `posix.lchmod(path, mode)`. The operation returns no value.
  """
  ...

EX_NOTFOUND: int
"""
Reference `posix.EX_NOTFOUND` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EX_NOTFOUND')` on other platforms.
"""

SCHED_SPORADIC: int
"""
Reference `posix.SCHED_SPORADIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_SPORADIC')` on other platforms.
"""

O_EXEC: int
"""
Reference `posix.O_EXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_EXEC')` on other platforms.
"""

O_SEARCH: int
"""
Reference `posix.O_SEARCH` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_SEARCH')` on other platforms.
"""

NODEV: int
"""
Reference `posix.NODEV` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'NODEV')` on other platforms.
"""

AT_NO_AUTOMOUNT: int
"""
Reference `posix.AT_NO_AUTOMOUNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'AT_NO_AUTOMOUNT')` on other platforms.
"""

AT_STATX_DONT_SYNC: int
"""
Reference `posix.AT_STATX_DONT_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'AT_STATX_DONT_SYNC')` on other platforms.
"""

AT_STATX_FORCE_SYNC: int
"""
Reference `posix.AT_STATX_FORCE_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'AT_STATX_FORCE_SYNC')` on other platforms.
"""

AT_STATX_SYNC_AS_STAT: int
"""
Reference `posix.AT_STATX_SYNC_AS_STAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'AT_STATX_SYNC_AS_STAT')` on other platforms.
"""

STATX_ATIME: int
"""
Reference `posix.STATX_ATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_ATIME')` on other platforms.
"""

STATX_BASIC_STATS: int
"""
Reference `posix.STATX_BASIC_STATS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_BASIC_STATS')` on other platforms.
"""

STATX_BLOCKS: int
"""
Reference `posix.STATX_BLOCKS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_BLOCKS')` on other platforms.
"""

STATX_BTIME: int
"""
Reference `posix.STATX_BTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_BTIME')` on other platforms.
"""

STATX_CTIME: int
"""
Reference `posix.STATX_CTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_CTIME')` on other platforms.
"""

STATX_DIOALIGN: int
"""
Reference `posix.STATX_DIOALIGN` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_DIOALIGN')` on other platforms.
"""

STATX_GID: int
"""
Reference `posix.STATX_GID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_GID')` on other platforms.
"""

STATX_INO: int
"""
Reference `posix.STATX_INO` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_INO')` on other platforms.
"""

STATX_MNT_ID: int
"""
Reference `posix.STATX_MNT_ID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_MNT_ID')` on other platforms.
"""

STATX_MNT_ID_UNIQUE: int
"""
Reference `posix.STATX_MNT_ID_UNIQUE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_MNT_ID_UNIQUE')` on other platforms.
"""

STATX_MODE: int
"""
Reference `posix.STATX_MODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_MODE')` on other platforms.
"""

STATX_MTIME: int
"""
Reference `posix.STATX_MTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_MTIME')` on other platforms.
"""

STATX_NLINK: int
"""
Reference `posix.STATX_NLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_NLINK')` on other platforms.
"""

STATX_SIZE: int
"""
Reference `posix.STATX_SIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_SIZE')` on other platforms.
"""

STATX_TYPE: int
"""
Reference `posix.STATX_TYPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_TYPE')` on other platforms.
"""

STATX_UID: int
"""
Reference `posix.STATX_UID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'STATX_UID')` on other platforms.
"""

def statx(path: FileDescriptorOrPath, mask: int, *, flags: int=0, dir_fd: int | None=None, follow_symlinks: bool=True) -> statx_result:
  """
  Call `posix.statx(path, mask, flags, dir_fd, follow_symlinks)`. The annotated result is `statx_result`.
  """
  ...

class statx_result:
  """
  Use `posix.statx_result` in annotations or in `isinstance(value, posix.statx_result)` for runtime classes.
  """

  stx_mask: int
  """
  Read `value.stx_mask` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_blksize: int
  """
  Read `value.stx_blksize` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_attributes: int
  """
  Read `value.stx_attributes` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_attributes_mask: int
  """
  Read `value.stx_attributes_mask` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_rdev_major: int
  """
  Read `value.stx_rdev_major` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_rdev_minor: int
  """
  Read `value.stx_rdev_minor` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_rdev: int
  """
  Read `value.stx_rdev` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_dev_major: int
  """
  Read `value.stx_dev_major` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_dev_minor: int
  """
  Read `value.stx_dev_minor` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_dev: int
  """
  Read `value.stx_dev` on a `statx_result` instance. The annotated type is `int`.
  """

  stx_mode: int | None
  """
  Read `value.stx_mode` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_nlink: int | None
  """
  Read `value.stx_nlink` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_uid: int | None
  """
  Read `value.stx_uid` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_gid: int | None
  """
  Read `value.stx_gid` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_ino: int | None
  """
  Read `value.stx_ino` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_size: int | None
  """
  Read `value.stx_size` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_blocks: int | None
  """
  Read `value.stx_blocks` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_atime: float | None
  """
  Read `value.stx_atime` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_atime_ns: int | None
  """
  Read `value.stx_atime_ns` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_btime: float | None
  """
  Read `value.stx_btime` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_btime_ns: int | None
  """
  Read `value.stx_btime_ns` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_ctime: float | None
  """
  Read `value.stx_ctime` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_ctime_ns: int | None
  """
  Read `value.stx_ctime_ns` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_mtime: float | None
  """
  Read `value.stx_mtime` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_mtime_ns: int | None
  """
  Read `value.stx_mtime_ns` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_mnt_id: int | None
  """
  Read `value.stx_mnt_id` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_dio_mem_align: int | None
  """
  Read `value.stx_dio_mem_align` on a `statx_result` instance. Handle `None` before using the value.
  """

  stx_dio_offset_align: int | None
  """
  Read `value.stx_dio_offset_align` on a `statx_result` instance. Handle `None` before using the value.
  """

POSIX_FADV_DONTNEED: int
"""
Reference `posix.POSIX_FADV_DONTNEED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_FADV_DONTNEED')` on other platforms.
"""

POSIX_FADV_NOREUSE: int
"""
Reference `posix.POSIX_FADV_NOREUSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_FADV_NOREUSE')` on other platforms.
"""

POSIX_FADV_NORMAL: int
"""
Reference `posix.POSIX_FADV_NORMAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_FADV_NORMAL')` on other platforms.
"""

POSIX_FADV_RANDOM: int
"""
Reference `posix.POSIX_FADV_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_FADV_RANDOM')` on other platforms.
"""

POSIX_FADV_SEQUENTIAL: int
"""
Reference `posix.POSIX_FADV_SEQUENTIAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_FADV_SEQUENTIAL')` on other platforms.
"""

POSIX_FADV_WILLNEED: int
"""
Reference `posix.POSIX_FADV_WILLNEED` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'POSIX_FADV_WILLNEED')` on other platforms.
"""

RWF_APPEND: int
"""
Reference `posix.RWF_APPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RWF_APPEND')` on other platforms.
"""

RWF_DSYNC: int
"""
Reference `posix.RWF_DSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RWF_DSYNC')` on other platforms.
"""

RWF_HIPRI: int
"""
Reference `posix.RWF_HIPRI` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RWF_HIPRI')` on other platforms.
"""

RWF_NOWAIT: int
"""
Reference `posix.RWF_NOWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RWF_NOWAIT')` on other platforms.
"""

RWF_SYNC: int
"""
Reference `posix.RWF_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RWF_SYNC')` on other platforms.
"""

ST_APPEND: int
"""
Reference `posix.ST_APPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_APPEND')` on other platforms.
"""

ST_MANDLOCK: int
"""
Reference `posix.ST_MANDLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_MANDLOCK')` on other platforms.
"""

ST_NOATIME: int
"""
Reference `posix.ST_NOATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_NOATIME')` on other platforms.
"""

ST_NODEV: int
"""
Reference `posix.ST_NODEV` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_NODEV')` on other platforms.
"""

ST_NODIRATIME: int
"""
Reference `posix.ST_NODIRATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_NODIRATIME')` on other platforms.
"""

ST_NOEXEC: int
"""
Reference `posix.ST_NOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_NOEXEC')` on other platforms.
"""

ST_RELATIME: int
"""
Reference `posix.ST_RELATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_RELATIME')` on other platforms.
"""

ST_SYNCHRONOUS: int
"""
Reference `posix.ST_SYNCHRONOUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_SYNCHRONOUS')` on other platforms.
"""

ST_WRITE: int
"""
Reference `posix.ST_WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'ST_WRITE')` on other platforms.
"""

def fdatasync(fd: FileDescriptorLike) -> None:
  """
  Call `posix.fdatasync(fd)`. The operation returns no value.
  """
  ...

def getresgid() -> tuple[int, int, int]:
  """
  Call `posix.getresgid()`. The annotated result is `tuple[int, int, int]`.
  """
  ...

def getresuid() -> tuple[int, int, int]:
  """
  Call `posix.getresuid()`. The annotated result is `tuple[int, int, int]`.
  """
  ...

def pipe2(flags: int, /) -> tuple[int, int]:
  """
  Call `posix.pipe2(flags)`. The annotated result is `tuple[int, int]`.
  """
  ...

def posix_fadvise(fd: int, offset: int, length: int, advice: int, /) -> None:
  """
  Call `posix.posix_fadvise(fd, offset, length, advice)`. The operation returns no value.
  """
  ...

def posix_fallocate(fd: int, offset: int, length: int, /) -> None:
  """
  Call `posix.posix_fallocate(fd, offset, length)`. The operation returns no value.
  """
  ...

def sched_getaffinity(pid: int, /) -> set[int]:
  """
  Call `posix.sched_getaffinity(pid)`. The annotated result is `set[int]`.
  """
  ...

def sched_getparam(pid: int, /) -> sched_param:
  """
  Call `posix.sched_getparam(pid)`. The annotated result is `sched_param`.
  """
  ...

def sched_getscheduler(pid: int, /) -> int:
  """
  Call `posix.sched_getscheduler(pid)`. The annotated result is `int`.
  """
  ...

def sched_rr_get_interval(pid: int, /) -> float:
  """
  Call `posix.sched_rr_get_interval(pid)`. The annotated result is `float`.
  """
  ...

def sched_setaffinity(pid: int, mask: Iterable[int], /) -> None:
  """
  Call `posix.sched_setaffinity(pid, mask)`. The operation returns no value.
  """
  ...

def sched_setparam(pid: int, param: sched_param, /) -> None:
  """
  Call `posix.sched_setparam(pid, param)`. The operation returns no value.
  """
  ...

def sched_setscheduler(pid: int, policy: int, param: sched_param, /) -> None:
  """
  Call `posix.sched_setscheduler(pid, policy, param)`. The operation returns no value.
  """
  ...

def setresgid(rgid: int, egid: int, sgid: int, /) -> None:
  """
  Call `posix.setresgid(rgid, egid, sgid)`. The operation returns no value.
  """
  ...

def setresuid(ruid: int, euid: int, suid: int, /) -> None:
  """
  Call `posix.setresuid(ruid, euid, suid)`. The operation returns no value.
  """
  ...

def waitid(idtype: int, ident: int, options: int, /) -> waitid_result | None:
  """
  Call `posix.waitid(idtype, ident, options)`. Check for `None` before using the result.
  """
  ...

class waitid_result:
  """
  Use `posix.waitid_result` in annotations or in `isinstance(value, posix.waitid_result)` for runtime classes.
  """

  si_pid: int
  """
  Read `value.si_pid` on a `waitid_result` instance. The annotated type is `int`.
  """

  si_uid: int
  """
  Read `value.si_uid` on a `waitid_result` instance. The annotated type is `int`.
  """

  si_signo: int
  """
  Read `value.si_signo` on a `waitid_result` instance. The annotated type is `int`.
  """

  si_status: int
  """
  Read `value.si_status` on a `waitid_result` instance. The annotated type is `int`.
  """

  si_code: int
  """
  Read `value.si_code` on a `waitid_result` instance. The annotated type is `int`.
  """

EFD_CLOEXEC: int
"""
Reference `posix.EFD_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EFD_CLOEXEC')` on other platforms.
"""

EFD_NONBLOCK: int
"""
Reference `posix.EFD_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EFD_NONBLOCK')` on other platforms.
"""

EFD_SEMAPHORE: int
"""
Reference `posix.EFD_SEMAPHORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'EFD_SEMAPHORE')` on other platforms.
"""

GRND_NONBLOCK: int
"""
Reference `posix.GRND_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'GRND_NONBLOCK')` on other platforms.
"""

GRND_RANDOM: int
"""
Reference `posix.GRND_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'GRND_RANDOM')` on other platforms.
"""

MFD_ALLOW_SEALING: int
"""
Reference `posix.MFD_ALLOW_SEALING` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_ALLOW_SEALING')` on other platforms.
"""

MFD_CLOEXEC: int
"""
Reference `posix.MFD_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_CLOEXEC')` on other platforms.
"""

MFD_HUGE_1GB: int
"""
Reference `posix.MFD_HUGE_1GB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_1GB')` on other platforms.
"""

MFD_HUGE_1MB: int
"""
Reference `posix.MFD_HUGE_1MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_1MB')` on other platforms.
"""

MFD_HUGE_2GB: int
"""
Reference `posix.MFD_HUGE_2GB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_2GB')` on other platforms.
"""

MFD_HUGE_2MB: int
"""
Reference `posix.MFD_HUGE_2MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_2MB')` on other platforms.
"""

MFD_HUGE_8MB: int
"""
Reference `posix.MFD_HUGE_8MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_8MB')` on other platforms.
"""

MFD_HUGE_16GB: int
"""
Reference `posix.MFD_HUGE_16GB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_16GB')` on other platforms.
"""

MFD_HUGE_16MB: int
"""
Reference `posix.MFD_HUGE_16MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_16MB')` on other platforms.
"""

MFD_HUGE_32MB: int
"""
Reference `posix.MFD_HUGE_32MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_32MB')` on other platforms.
"""

MFD_HUGE_64KB: int
"""
Reference `posix.MFD_HUGE_64KB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_64KB')` on other platforms.
"""

MFD_HUGE_256MB: int
"""
Reference `posix.MFD_HUGE_256MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_256MB')` on other platforms.
"""

MFD_HUGE_512KB: int
"""
Reference `posix.MFD_HUGE_512KB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_512KB')` on other platforms.
"""

MFD_HUGE_512MB: int
"""
Reference `posix.MFD_HUGE_512MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_512MB')` on other platforms.
"""

MFD_HUGE_MASK: int
"""
Reference `posix.MFD_HUGE_MASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_MASK')` on other platforms.
"""

MFD_HUGE_SHIFT: int
"""
Reference `posix.MFD_HUGE_SHIFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGE_SHIFT')` on other platforms.
"""

MFD_HUGETLB: int
"""
Reference `posix.MFD_HUGETLB` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'MFD_HUGETLB')` on other platforms.
"""

O_DIRECT: int
"""
Reference `posix.O_DIRECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_DIRECT')` on other platforms.
"""

O_LARGEFILE: int
"""
Reference `posix.O_LARGEFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_LARGEFILE')` on other platforms.
"""

O_NOATIME: int
"""
Reference `posix.O_NOATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_NOATIME')` on other platforms.
"""

O_PATH: int
"""
Reference `posix.O_PATH` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_PATH')` on other platforms.
"""

O_RSYNC: int
"""
Reference `posix.O_RSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_RSYNC')` on other platforms.
"""

O_TMPFILE: int
"""
Reference `posix.O_TMPFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_TMPFILE')` on other platforms.
"""

P_PIDFD: int
"""
Reference `posix.P_PIDFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'P_PIDFD')` on other platforms.
"""

RTLD_DEEPBIND: int
"""
Reference `posix.RTLD_DEEPBIND` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'RTLD_DEEPBIND')` on other platforms.
"""

SCHED_BATCH: int
"""
Reference `posix.SCHED_BATCH` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_BATCH')` on other platforms.
"""

SCHED_IDLE: int
"""
Reference `posix.SCHED_IDLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_IDLE')` on other platforms.
"""

SCHED_RESET_ON_FORK: int
"""
Reference `posix.SCHED_RESET_ON_FORK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SCHED_RESET_ON_FORK')` on other platforms.
"""

SPLICE_F_MORE: int
"""
Reference `posix.SPLICE_F_MORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SPLICE_F_MORE')` on other platforms.
"""

SPLICE_F_MOVE: int
"""
Reference `posix.SPLICE_F_MOVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SPLICE_F_MOVE')` on other platforms.
"""

SPLICE_F_NONBLOCK: int
"""
Reference `posix.SPLICE_F_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'SPLICE_F_NONBLOCK')` on other platforms.
"""

XATTR_CREATE: int
"""
Reference `posix.XATTR_CREATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'XATTR_CREATE')` on other platforms.
"""

XATTR_REPLACE: int
"""
Reference `posix.XATTR_REPLACE` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'XATTR_REPLACE')` on other platforms.
"""

XATTR_SIZE_MAX: int
"""
Reference `posix.XATTR_SIZE_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'XATTR_SIZE_MAX')` on other platforms.
"""

def copy_file_range(src: int, dst: int, count: int, offset_src: int | None=None, offset_dst: int | None=None) -> int:
  """
  Call `posix.copy_file_range(src, dst, count, offset_src, offset_dst)`. The annotated result is `int`.
  """
  ...

def eventfd(initval: int, flags: int=524288) -> FileDescriptor:
  """
  Call `posix.eventfd(initval, flags)`. The annotated result is `FileDescriptor`.
  """
  ...

def eventfd_read(fd: FileDescriptor) -> int:
  """
  Call `posix.eventfd_read(fd)`. The annotated result is `int`.
  """
  ...

def eventfd_write(fd: FileDescriptor, value: int) -> None:
  """
  Call `posix.eventfd_write(fd, value)`. The operation returns no value.
  """
  ...

def getrandom(size: int, flags: int=0) -> bytes:
  """
  Call `posix.getrandom(size, flags)`. The annotated result is `bytes`.
  """
  ...

def getxattr(path: FileDescriptorOrPath, attribute: StrOrBytesPath, *, follow_symlinks: bool=True) -> bytes:
  """
  Call `posix.getxattr(path, attribute, follow_symlinks)`. The annotated result is `bytes`.
  """
  ...

def listxattr(path: FileDescriptorOrPath | None=None, *, follow_symlinks: bool=True) -> list[str]:
  """
  Call `posix.listxattr(path, follow_symlinks)`. The annotated result is `list[str]`.
  """
  ...

def memfd_create(name: str, flags: int=...) -> int:
  """
  Call `posix.memfd_create(name, flags)`. The annotated result is `int`.
  """
  ...

def pidfd_open(pid: int, flags: int=0) -> int:
  """
  Call `posix.pidfd_open(pid, flags)`. The annotated result is `int`.
  """
  ...

def removexattr(path: FileDescriptorOrPath, attribute: StrOrBytesPath, *, follow_symlinks: bool=True) -> None:
  """
  Call `posix.removexattr(path, attribute, follow_symlinks)`. The operation returns no value.
  """
  ...

def setxattr(path: FileDescriptorOrPath, attribute: StrOrBytesPath, value: ReadableBuffer, flags: int=0, *, follow_symlinks: bool=True) -> None:
  """
  Call `posix.setxattr(path, attribute, value, flags, follow_symlinks)`. The operation returns no value.
  """
  ...

def splice(src: FileDescriptor, dst: FileDescriptor, count: int, offset_src: int | None=None, offset_dst: int | None=None, flags: int=0) -> int:
  """
  Call `posix.splice(src, dst, count, offset_src, offset_dst, flags)`. The annotated result is `int`.
  """
  ...

CLONE_FILES: int
"""
Reference `posix.CLONE_FILES` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_FILES')` on other platforms.
"""

CLONE_FS: int
"""
Reference `posix.CLONE_FS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_FS')` on other platforms.
"""

CLONE_NEWCGROUP: int
"""
Reference `posix.CLONE_NEWCGROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWCGROUP')` on other platforms.
"""

CLONE_NEWIPC: int
"""
Reference `posix.CLONE_NEWIPC` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWIPC')` on other platforms.
"""

CLONE_NEWNET: int
"""
Reference `posix.CLONE_NEWNET` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWNET')` on other platforms.
"""

CLONE_NEWNS: int
"""
Reference `posix.CLONE_NEWNS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWNS')` on other platforms.
"""

CLONE_NEWPID: int
"""
Reference `posix.CLONE_NEWPID` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWPID')` on other platforms.
"""

CLONE_NEWTIME: int
"""
Reference `posix.CLONE_NEWTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWTIME')` on other platforms.
"""

CLONE_NEWUSER: int
"""
Reference `posix.CLONE_NEWUSER` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWUSER')` on other platforms.
"""

CLONE_NEWUTS: int
"""
Reference `posix.CLONE_NEWUTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_NEWUTS')` on other platforms.
"""

CLONE_SIGHAND: int
"""
Reference `posix.CLONE_SIGHAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_SIGHAND')` on other platforms.
"""

CLONE_SYSVSEM: int
"""
Reference `posix.CLONE_SYSVSEM` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_SYSVSEM')` on other platforms.
"""

CLONE_THREAD: int
"""
Reference `posix.CLONE_THREAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_THREAD')` on other platforms.
"""

CLONE_VM: int
"""
Reference `posix.CLONE_VM` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'CLONE_VM')` on other platforms.
"""

PIDFD_NONBLOCK: int
"""
Declared as `PIDFD_NONBLOCK = 2048`. Use the symbolic name because values can differ between platforms or releases.
"""

def setns(fd: FileDescriptorLike, nstype: int=0) -> None:
  """
  Call `posix.setns(fd, nstype)`. The operation returns no value.
  """
  ...

def unshare(flags: int) -> None:
  """
  Call `posix.unshare(flags)`. The operation returns no value.
  """
  ...

O_EVTONLY: int
"""
Reference `posix.O_EVTONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_EVTONLY')` on other platforms.
"""

O_NOFOLLOW_ANY: int
"""
Reference `posix.O_NOFOLLOW_ANY` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_NOFOLLOW_ANY')` on other platforms.
"""

O_SYMLINK: int
"""
Reference `posix.O_SYMLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'O_SYMLINK')` on other platforms.
"""

PRIO_DARWIN_BG: int
"""
Reference `posix.PRIO_DARWIN_BG` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_DARWIN_BG')` on other platforms.
"""

PRIO_DARWIN_NONUI: int
"""
Reference `posix.PRIO_DARWIN_NONUI` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_DARWIN_NONUI')` on other platforms.
"""

PRIO_DARWIN_PROCESS: int
"""
Reference `posix.PRIO_DARWIN_PROCESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_DARWIN_PROCESS')` on other platforms.
"""

PRIO_DARWIN_THREAD: int
"""
Reference `posix.PRIO_DARWIN_THREAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(posix, 'PRIO_DARWIN_THREAD')` on other platforms.
"""
