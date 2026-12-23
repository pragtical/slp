"""
OS routines for NT or Posix depending on what system we're on.
"""

path: _path
"""
Declared as `path = _path`.
"""

error: OSError
"""
Declared as `error = OSError`.
"""

supports_bytes_environ: bool
"""
`True` if the native OS type of the environment is bytes (eg. `False` on Windows).
"""

supports_dir_fd: set[Callable[..., Any]]
"""
A `set` object indicating which functions in the `!os` module accept an open file descriptor for their *dir_fd* parameter. Different platforms provide different features, and the underlying functionality Python uses to implement the *dir_fd* parameter is not available on all platforms Python supports.  For consistency's sake, functions that may support *dir_fd* always allow specifying the parameter, but will throw an exception if the functionality is used when it's not locally available.
"""

supports_fd: set[Callable[..., Any]]
"""
A `set` object indicating which functions in the
"""

supports_effective_ids: set[Callable[..., Any]]
"""
A `set` object indicating whether `os.access` permits specifying `True` for its *effective_ids* parameter on the local platform. (Specifying `False` for *effective_ids* is always supported on all platforms.)  If the local platform supports it, the collection will contain
"""

supports_follow_symlinks: set[Callable[..., Any]]
"""
A `set` object indicating which functions in the `!os` module accept `False` for their *follow_symlinks* parameter on the local platform. Different platforms provide different features, and the underlying functionality Python uses to implement *follow_symlinks* is not available on all platforms Python supports.
"""

PRIO_PROCESS: int
"""
Parameters for the `getpriority` and `setpriority` functions.
"""

PRIO_PGRP: int
"""
Reference `os.PRIO_PGRP` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'PRIO_PGRP')` on other platforms.
"""

PRIO_USER: int
"""
Reference `os.PRIO_USER` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'PRIO_USER')` on other platforms.
"""

F_LOCK: int
"""
Flags that specify what action `lockf` will take.
"""

F_TLOCK: int
"""
Reference `os.F_TLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'F_TLOCK')` on other platforms.
"""

F_ULOCK: int
"""
Reference `os.F_ULOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'F_ULOCK')` on other platforms.
"""

F_TEST: int
"""
Reference `os.F_TEST` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'F_TEST')` on other platforms.
"""

POSIX_FADV_NORMAL: int
"""
Flags that can be used in *advice* in `posix_fadvise` that specify the access pattern that is likely to be used.
"""

POSIX_FADV_SEQUENTIAL: int
"""
Reference `os.POSIX_FADV_SEQUENTIAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'POSIX_FADV_SEQUENTIAL')` on other platforms.
"""

POSIX_FADV_RANDOM: int
"""
Reference `os.POSIX_FADV_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'POSIX_FADV_RANDOM')` on other platforms.
"""

POSIX_FADV_NOREUSE: int
"""
Reference `os.POSIX_FADV_NOREUSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'POSIX_FADV_NOREUSE')` on other platforms.
"""

POSIX_FADV_WILLNEED: int
"""
Reference `os.POSIX_FADV_WILLNEED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'POSIX_FADV_WILLNEED')` on other platforms.
"""

POSIX_FADV_DONTNEED: int
"""
Reference `os.POSIX_FADV_DONTNEED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'POSIX_FADV_DONTNEED')` on other platforms.
"""

SF_NODISKIO: int
"""
Parameters to the `sendfile` function, if the implementation supports them.
"""

SF_MNOWAIT: int
"""
Reference `os.SF_MNOWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'SF_MNOWAIT')` on other platforms.
"""

SF_SYNC: int
"""
Reference `os.SF_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'SF_SYNC')` on other platforms.
"""

SF_NOCACHE: int
"""
Parameter to the `sendfile` function, if the implementation supports it. The data won't be cached in the virtual memory and will be freed afterwards.
"""

XATTR_SIZE_MAX: int
"""
The maximum size the value of an extended attribute can be. Currently, this is 64 KiB on Linux.
"""

XATTR_CREATE: int
"""
This is a possible value for the flags argument in `setxattr`. It indicates the operation must create an attribute.
"""

XATTR_REPLACE: int
"""
This is a possible value for the flags argument in `setxattr`. It indicates the operation must replace an existing attribute.
"""

P_PID: int
"""
Reference `os.P_PID` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_PID')` on other platforms.
"""

P_PGID: int
"""
Reference `os.P_PGID` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_PGID')` on other platforms.
"""

P_ALL: int
"""
Reference `os.P_ALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_ALL')` on other platforms.
"""

P_PIDFD: int
"""
Reference `os.P_PIDFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_PIDFD')` on other platforms.
"""

WEXITED: int
"""
This *options* flag for `waitid` causes child processes that have terminated to be reported.
"""

WSTOPPED: int
"""
This *options* flag for `waitid` causes child processes that have been stopped by the delivery of a signal to be reported.
"""

WNOWAIT: int
"""
This *options* flag causes `waitid` to leave the child in a waitable state, so that a later `!wait*` call can be used to retrieve the child status information again.
"""

CLD_EXITED: int
"""
These are the possible values for `!si_code` in the result returned by
"""

CLD_DUMPED: int
"""
Reference `os.CLD_DUMPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLD_DUMPED')` on other platforms.
"""

CLD_TRAPPED: int
"""
Reference `os.CLD_TRAPPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLD_TRAPPED')` on other platforms.
"""

CLD_CONTINUED: int
"""
Reference `os.CLD_CONTINUED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLD_CONTINUED')` on other platforms.
"""

CLD_KILLED: int
"""
Reference `os.CLD_KILLED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLD_KILLED')` on other platforms.
"""

CLD_STOPPED: int
"""
Reference `os.CLD_STOPPED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLD_STOPPED')` on other platforms.
"""

SCHED_OTHER: int
"""
The default scheduling policy.
"""

SCHED_FIFO: int
"""
A First In First Out scheduling policy.
"""

SCHED_RR: int
"""
A round-robin scheduling policy.
"""

SCHED_SPORADIC: int
"""
Scheduling policy for sporadic server programs.
"""

SCHED_BATCH: int
"""
Scheduling policy for CPU-intensive processes that tries to preserve interactivity on the rest of the computer.
"""

SCHED_IDLE: int
"""
Scheduling policy for extremely low priority background tasks.
"""

SCHED_RESET_ON_FORK: int
"""
This flag can be OR'ed with any other scheduling policy. When a process with this flag set forks, its child's scheduling policy and priority are reset to the default.
"""

SCHED_DEADLINE: int
"""
Scheduling policy for tasks with deadline constraints.
"""

SCHED_NORMAL: int
"""
Alias for `SCHED_OTHER`.
"""

RTLD_LAZY: int
"""
Flags for use with the `sys.setdlopenflags` and
"""

RTLD_NOW: int
"""
Reference `os.RTLD_NOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'RTLD_NOW')` on other platforms.
"""

RTLD_GLOBAL: int
"""
Reference `os.RTLD_GLOBAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'RTLD_GLOBAL')` on other platforms.
"""

RTLD_LOCAL: int
"""
Reference `os.RTLD_LOCAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'RTLD_LOCAL')` on other platforms.
"""

RTLD_NODELETE: int
"""
Reference `os.RTLD_NODELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'RTLD_NODELETE')` on other platforms.
"""

RTLD_NOLOAD: int
"""
Reference `os.RTLD_NOLOAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'RTLD_NOLOAD')` on other platforms.
"""

RTLD_DEEPBIND: int
"""
Reference `os.RTLD_DEEPBIND` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'RTLD_DEEPBIND')` on other platforms.
"""

GRND_NONBLOCK: int
"""
By  default, when reading from `/dev/random`, `getrandom` blocks if no random bytes are available, and when reading from `/dev/urandom`, it blocks if the entropy pool has not yet been initialized.
"""

GRND_RANDOM: int
"""
If  this  bit  is  set,  then  random bytes are drawn from the `/dev/random` pool instead of the `/dev/urandom` pool.
"""

PRIO_DARWIN_BG: int
"""
Reference `os.PRIO_DARWIN_BG` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'PRIO_DARWIN_BG')` on other platforms.
"""

PRIO_DARWIN_NONUI: int
"""
Reference `os.PRIO_DARWIN_NONUI` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'PRIO_DARWIN_NONUI')` on other platforms.
"""

PRIO_DARWIN_PROCESS: int
"""
Reference `os.PRIO_DARWIN_PROCESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'PRIO_DARWIN_PROCESS')` on other platforms.
"""

PRIO_DARWIN_THREAD: int
"""
Parameters for the `getpriority` and `setpriority` functions.
"""

SEEK_SET: int
"""
Declared as `SEEK_SET = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_CUR: int
"""
Declared as `SEEK_CUR = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_END: int
"""
Declared as `SEEK_END = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_DATA: int
"""
Declared as `SEEK_DATA = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_HOLE: int
"""
Declared as `SEEK_HOLE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_HOLE: int
"""
Declared as `SEEK_HOLE = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

SEEK_DATA: int
"""
Declared as `SEEK_DATA = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

O_RDONLY: int
"""
The above constants are available on Unix and Windows.
"""

O_WRONLY: int
"""
Reference `os.O_WRONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_WRONLY')` on other platforms.
"""

O_RDWR: int
"""
Reference `os.O_RDWR` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_RDWR')` on other platforms.
"""

O_APPEND: int
"""
Reference `os.O_APPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_APPEND')` on other platforms.
"""

O_CREAT: int
"""
Reference `os.O_CREAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_CREAT')` on other platforms.
"""

O_EXCL: int
"""
Reference `os.O_EXCL` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_EXCL')` on other platforms.
"""

O_TRUNC: int
"""
Reference `os.O_TRUNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_TRUNC')` on other platforms.
"""

O_BINARY: int
"""
The above constants are only available on Windows.
"""

O_NOINHERIT: int
"""
Reference `os.O_NOINHERIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NOINHERIT')` on other platforms.
"""

O_SHORT_LIVED: int
"""
Reference `os.O_SHORT_LIVED` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_SHORT_LIVED')` on other platforms.
"""

O_TEMPORARY: int
"""
Reference `os.O_TEMPORARY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_TEMPORARY')` on other platforms.
"""

O_RANDOM: int
"""
Reference `os.O_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_RANDOM')` on other platforms.
"""

O_SEQUENTIAL: int
"""
Reference `os.O_SEQUENTIAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_SEQUENTIAL')` on other platforms.
"""

O_TEXT: int
"""
Reference `os.O_TEXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_TEXT')` on other platforms.
"""

O_DSYNC: int
"""
The above constants are only available on Unix.
"""

O_SYNC: int
"""
Reference `os.O_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_SYNC')` on other platforms.
"""

O_NDELAY: int
"""
Reference `os.O_NDELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NDELAY')` on other platforms.
"""

O_NONBLOCK: int
"""
Reference `os.O_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NONBLOCK')` on other platforms.
"""

O_NOCTTY: int
"""
Reference `os.O_NOCTTY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NOCTTY')` on other platforms.
"""

O_CLOEXEC: int
"""
Reference `os.O_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_CLOEXEC')` on other platforms.
"""

O_ASYNC: int
"""
The above constants are extensions and not present if they are not defined by the C library.
"""

O_DIRECTORY: int
"""
Reference `os.O_DIRECTORY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_DIRECTORY')` on other platforms.
"""

O_NOFOLLOW: int
"""
Reference `os.O_NOFOLLOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NOFOLLOW')` on other platforms.
"""

O_ACCMODE: int
"""
Reference `os.O_ACCMODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_ACCMODE')` on other platforms.
"""

O_RSYNC: int
"""
Reference `os.O_RSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_RSYNC')` on other platforms.
"""

O_DIRECT: int
"""
Reference `os.O_DIRECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_DIRECT')` on other platforms.
"""

O_NOATIME: int
"""
Reference `os.O_NOATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NOATIME')` on other platforms.
"""

O_PATH: int
"""
Reference `os.O_PATH` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_PATH')` on other platforms.
"""

O_TMPFILE: int
"""
Reference `os.O_TMPFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_TMPFILE')` on other platforms.
"""

O_LARGEFILE: int
"""
Reference `os.O_LARGEFILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_LARGEFILE')` on other platforms.
"""

O_SHLOCK: int
"""
Reference `os.O_SHLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_SHLOCK')` on other platforms.
"""

O_EXLOCK: int
"""
Reference `os.O_EXLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_EXLOCK')` on other platforms.
"""

O_EVTONLY: int
"""
The above constants are only available on macOS.
"""

O_NOFOLLOW_ANY: int
"""
Reference `os.O_NOFOLLOW_ANY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_NOFOLLOW_ANY')` on other platforms.
"""

O_SYMLINK: int
"""
Reference `os.O_SYMLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_SYMLINK')` on other platforms.
"""

NODEV: int
"""
Reference `os.NODEV` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'NODEV')` on other platforms.
"""

AT_NO_AUTOMOUNT: int
"""
Reference `os.AT_NO_AUTOMOUNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'AT_NO_AUTOMOUNT')` on other platforms.
"""

AT_STATX_DONT_SYNC: int
"""
Reference `os.AT_STATX_DONT_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'AT_STATX_DONT_SYNC')` on other platforms.
"""

AT_STATX_FORCE_SYNC: int
"""
Reference `os.AT_STATX_FORCE_SYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'AT_STATX_FORCE_SYNC')` on other platforms.
"""

AT_STATX_SYNC_AS_STAT: int
"""
Reference `os.AT_STATX_SYNC_AS_STAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'AT_STATX_SYNC_AS_STAT')` on other platforms.
"""

STATX_ATIME: int
"""
Reference `os.STATX_ATIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_ATIME')` on other platforms.
"""

STATX_BASIC_STATS: int
"""
Reference `os.STATX_BASIC_STATS` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_BASIC_STATS')` on other platforms.
"""

STATX_BLOCKS: int
"""
Reference `os.STATX_BLOCKS` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_BLOCKS')` on other platforms.
"""

STATX_BTIME: int
"""
Reference `os.STATX_BTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_BTIME')` on other platforms.
"""

STATX_CTIME: int
"""
Reference `os.STATX_CTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_CTIME')` on other platforms.
"""

STATX_DIOALIGN: int
"""
Reference `os.STATX_DIOALIGN` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_DIOALIGN')` on other platforms.
"""

STATX_GID: int
"""
Reference `os.STATX_GID` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_GID')` on other platforms.
"""

STATX_INO: int
"""
Reference `os.STATX_INO` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_INO')` on other platforms.
"""

STATX_MNT_ID: int
"""
Reference `os.STATX_MNT_ID` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_MNT_ID')` on other platforms.
"""

STATX_MNT_ID_UNIQUE: int
"""
Reference `os.STATX_MNT_ID_UNIQUE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_MNT_ID_UNIQUE')` on other platforms.
"""

STATX_MODE: int
"""
Reference `os.STATX_MODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_MODE')` on other platforms.
"""

STATX_MTIME: int
"""
Reference `os.STATX_MTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_MTIME')` on other platforms.
"""

STATX_NLINK: int
"""
Reference `os.STATX_NLINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_NLINK')` on other platforms.
"""

STATX_SIZE: int
"""
Reference `os.STATX_SIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_SIZE')` on other platforms.
"""

STATX_TYPE: int
"""
Reference `os.STATX_TYPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_TYPE')` on other platforms.
"""

STATX_UID: int
"""
Reference `os.STATX_UID` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'STATX_UID')` on other platforms.
"""

O_FSYNC: int
"""
Reference `os.O_FSYNC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_FSYNC')` on other platforms.
"""

O_EXEC: int
"""
Reference `os.O_EXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_EXEC')` on other platforms.
"""

O_SEARCH: int
"""
Reference `os.O_SEARCH` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'O_SEARCH')` on other platforms.
"""

ST_APPEND: int
"""
Append-only file.
"""

ST_MANDLOCK: int
"""
Allow mandatory locks on an FS.
"""

ST_NOATIME: int
"""
Do not update access times.
"""

ST_NODEV: int
"""
Disallow access to device special files.
"""

ST_NODIRATIME: int
"""
Do not update directory access times.
"""

ST_NOEXEC: int
"""
Disallow program execution.
"""

ST_RELATIME: int
"""
Update atime relative to mtime/ctime.
"""

ST_SYNCHRONOUS: int
"""
Writes are synced at once.
"""

ST_WRITE: int
"""
Write on file/directory/symlink.
"""

NGROUPS_MAX: int
"""
Reference `os.NGROUPS_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'NGROUPS_MAX')` on other platforms.
"""

ST_NOSUID: int
"""
Setuid/setgid bits are disabled or not supported.
"""

ST_RDONLY: int
"""
Read-only filesystem.
"""

linesep: Literal['\n', '\r\n']
"""
Access `os.linesep` as a `Literal['\\n', '\\r\\n']` value after importing `os`.
"""

name: LiteralString
"""
The name of the operating system dependent module imported.  The following names have currently been registered: `'posix'`, `'nt'`, `'java'`.
"""

F_OK: int
"""
Declared as `F_OK = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

R_OK: int
"""
Declared as `R_OK = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

W_OK: int
"""
Declared as `W_OK = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

X_OK: int
"""
Declared as `X_OK = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

environ: _Environ[str]
"""
A `mapping` object where keys and values are strings that represent the process environment.  For example, `environ['HOME']` is the pathname of your home directory (on some platforms), and is equivalent to `getenv("HOME")` in C.
"""

environb: _Environ[bytes]
"""
Bytes version of `environ`: a `mapping` object where both keys and values are `bytes` objects representing the process environment.
"""

def reload_environ() -> None:
  """
  The `os.environ` and `os.environb` mappings are a cache of environment variables at the time that Python started. As such, changes to the current process environment are not reflected if made outside Python, or by `os.putenv` or `os.unsetenv`. Use `!os.reload_environ` to update `os.environ` and `os.environb` with any such changes to the current process environment.
  """
  ...

EX_OK: int
"""
Exit code that means no error occurred. May be taken from the defined value of `EXIT_SUCCESS` on some platforms. Generally has a value of zero.
"""

confstr_names: dict[str, int]
"""
Dictionary mapping names accepted by `confstr` to the integer values defined for those names by the host operating system. This can be used to determine the set of names known to the system.
"""

pathconf_names: dict[str, int]
"""
Dictionary mapping names accepted by `pathconf` and `fpathconf` to the integer values defined for those names by the host operating system.  This can be used to determine the set of names known to the system.
"""

sysconf_names: dict[str, int]
"""
Dictionary mapping names accepted by `sysconf` to the integer values defined for those names by the host operating system. This can be used to determine the set of names known to the system.
"""

EX_USAGE: int
"""
Exit code that means the command was used incorrectly, such as when the wrong number of arguments are given.
"""

EX_DATAERR: int
"""
Exit code that means the input data was incorrect.
"""

EX_NOINPUT: int
"""
Exit code that means an input file did not exist or was not readable.
"""

EX_NOUSER: int
"""
Exit code that means a specified user did not exist.
"""

EX_NOHOST: int
"""
Exit code that means a specified host did not exist.
"""

EX_UNAVAILABLE: int
"""
Exit code that means that a required service is unavailable.
"""

EX_SOFTWARE: int
"""
Exit code that means an internal software error was detected.
"""

EX_OSERR: int
"""
Exit code that means an operating system error was detected, such as the inability to fork or create a pipe.
"""

EX_OSFILE: int
"""
Exit code that means some system file did not exist, could not be opened, or had some other kind of error.
"""

EX_CANTCREAT: int
"""
Exit code that means a user specified output file could not be created.
"""

EX_IOERR: int
"""
Exit code that means that an error occurred while doing I/O on some file.
"""

EX_TEMPFAIL: int
"""
Exit code that means a temporary failure occurred.  This indicates something that may not really be an error, such as a network connection that couldn't be made during a retryable operation.
"""

EX_PROTOCOL: int
"""
Exit code that means that a protocol exchange was illegal, invalid, or not understood.
"""

EX_NOPERM: int
"""
Exit code that means that there were insufficient permissions to perform the operation (but not intended for file system problems).
"""

EX_CONFIG: int
"""
Exit code that means that some kind of configuration error occurred.
"""

EX_NOTFOUND: int
"""
Exit code that means something like "an entry was not found".
"""

P_NOWAIT: int
"""
Reference `os.P_NOWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_NOWAIT')` on other platforms.
"""

P_NOWAITO: int
"""
Reference `os.P_NOWAITO` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_NOWAITO')` on other platforms.
"""

P_WAIT: int
"""
Reference `os.P_WAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_WAIT')` on other platforms.
"""

P_DETACH: int
"""
Reference `os.P_DETACH` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_DETACH')` on other platforms.
"""

P_OVERLAY: int
"""
Reference `os.P_OVERLAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'P_OVERLAY')` on other platforms.
"""

WNOHANG: int
"""
This *options* flag causes `waitpid`, `wait3`, `wait4`, and
"""

WCONTINUED: int
"""
This *options* flag for `waitpid`, `wait3`, `wait4`, and
"""

WUNTRACED: int
"""
This *options* flag for `waitpid`, `wait3`, and `wait4` causes child processes to also be reported if they have been stopped but their current state has not been reported since they were stopped.
"""

TMP_MAX: int
"""
Reference `os.TMP_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'TMP_MAX')` on other platforms.
"""

class stat_result:
  """
  stat_result: Result from stat, fstat, or lstat.
  """

  st_mode: int
  """
  protection bits
  """

  st_ino: int
  """
  Inode number identifying this file within its filesystem. Compare both `st_dev` and `st_ino` for identity.
  """

  st_dev: int
  """
  Identifier of the device on which this file resides.
  """

  st_nlink: int
  """
  number of hard links
  """

  st_uid: int
  """
  user ID of owner
  """

  st_gid: int
  """
  group ID of owner
  """

  st_size: int
  """
  total size, in bytes
  """

  st_atime: float
  """
  time of last access
  """

  st_mtime: float
  """
  time of last modification
  """

  st_ctime: float
  """
  time of last change
  """

  st_atime_ns: int
  """
  time of last access in nanoseconds
  """

  st_mtime_ns: int
  """
  time of last modification in nanoseconds
  """

  st_ctime_ns: int
  """
  time of last change in nanoseconds
  """

  st_file_attributes: int
  """
  Windows file attributes: `dwFileAttributes` member of the `BY_HANDLE_FILE_INFORMATION` structure returned by
  """

  st_reparse_tag: int
  """
  When st_file_attributes` has the `stat.FILE_ATTRIBUTE_REPARSE_POINT` set, this field contains the tag identifying the type of reparse point. See the `IO_REPARSE_TAG_* constants in the :mod:`stat` module.
  """

  st_birthtime: float
  """
  Time of file creation expressed in seconds. This attribute is not always available, and may raise `AttributeError`.
  """

  st_birthtime_ns: int
  """
  Time of file creation expressed in nanoseconds as an integer. This attribute is not always available, and may raise
  """

  st_blocks: int
  """
  number of blocks allocated
  """

  st_blksize: int
  """
  blocksize for filesystem I/O
  """

  st_rdev: int
  """
  device type (if inode device)
  """

  st_gen: int
  """
  File generation number.
  """

  st_flags: int
  """
  User defined flags for file.
  """

class PathLike(ABC):
  """
  Abstract base class for implementing the file system path protocol.
  """

def listdir(path: StrPath | None=None) -> list[str]:
  """
  Return a list containing the names of the files in the directory.
  """
  ...

def listdir(path: BytesPath) -> list[bytes]:
  """
  Return a list containing the names of the files in the directory.
  """
  ...

def listdir(path: int) -> list[str]:
  """
  Return a list containing the names of the files in the directory.
  """
  ...

class DirEntry:
  """
  Object yielded by `scandir` to expose the file path and other file attributes of a directory entry.
  """

  name: AnyStr
  """
  the entry's base filename, relative to scandir() "path" argument
  """

  path: AnyStr
  """
  the entry's full path name; equivalent to os.path.join(scandir_path, entry.name)
  """

  def inode(self) -> int:
    """
    Return inode of the entry; cached per entry.
    """
    ...

  def is_dir(self, *, follow_symlinks: bool=True) -> bool:
    """
    Return True if the entry is a directory; cached per entry.
    """
    ...

  def is_file(self, *, follow_symlinks: bool=True) -> bool:
    """
    Return True if the entry is a file; cached per entry.
    """
    ...

  def is_symlink(self) -> bool:
    """
    Return True if the entry is a symbolic link; cached per entry.
    """
    ...

  def stat(self, *, follow_symlinks: bool=True) -> stat_result:
    """
    Return stat_result object for the entry; cached per entry.
    """
    ...

  def is_junction(self) -> bool:
    """
    Return True if the entry is a junction; cached per entry.
    """
    ...

class statvfs_result:
  """
  statvfs_result: Result from statvfs or fstatvfs.
  """

  f_bsize: int
  """
  F bsize exposed by `statvfs_result`. Read it from the instance as `obj.f_bsize`.
  """

  f_frsize: int
  """
  Fundamental allocation unit in bytes. Multiply by the block count to obtain the filesystem’s total size.
  """

  f_blocks: int
  """
  Number of `statvfs_result.f_frsize` sized blocks the filesystem can contain.
  """

  f_bfree: int
  """
  Number of free blocks.
  """

  f_bavail: int
  """
  Number of free blocks for unprivileged users.
  """

  f_files: int
  """
  Number of file entries, inodes, the filesystem can contain.
  """

  f_ffree: int
  """
  Number of free files entries.
  """

  f_favail: int
  """
  Number of free file entries for unprivileged users.
  """

  f_flag: int
  """
  Bit-mask of mount flags. The following flags are defined: `ST_RDONLY`, `ST_NOSUID`, `ST_NODEV`, `ST_NOEXEC`, `ST_SYNCHRONOUS`, `ST_MANDLOCK`, `ST_WRITE`, `ST_APPEND`, `ST_IMMUTABLE`, `ST_NOATIME`, `ST_NODIRATIME`, and `ST_RELATIME`.
  """

  f_namemax: int
  """
  Filesystem max filename length. OS specific limitations such as
  """

  f_fsid: int
  """
  Filesystem identifier reported by the operating system. Availability depends on the platform.
  """

def fsencode(filename: StrOrBytesPath) -> bytes:
  """
  Encode filename (an os.PathLike, bytes, or str) to the filesystem encoding with 'surrogateescape' error handler, return bytes unchanged. On Windows, use 'strict' error handler if the file system encoding is 'mbcs' (which is the default encoding).
  """
  ...

def fsdecode(filename: StrOrBytesPath) -> str:
  """
  Decode filename (an os.PathLike, bytes, or str) from the filesystem encoding with 'surrogateescape' error handler, return str unchanged. On Windows, use 'strict' error handler if the file system encoding is 'mbcs' (which is the default encoding).
  """
  ...

def fspath(path: str) -> str:
  """
  Return the file system path representation of the object.
  """
  ...

def fspath(path: bytes) -> bytes:
  """
  Return the file system path representation of the object.
  """
  ...

def fspath(path: PathLike[AnyStr]) -> AnyStr:
  """
  Return the file system path representation of the object.
  """
  ...

def get_exec_path(env: Mapping[str, str] | None=None) -> list[str]:
  """
  Returns the sequence of directories that will be searched for the named executable (similar to a shell) when launching a process.
  """
  ...

def getlogin() -> str:
  """
  Return the actual login name.
  """
  ...

def getpid() -> int:
  """
  Return the current process id.
  """
  ...

def getppid() -> int:
  """
  Return the parent's process id.
  """
  ...

def strerror(code: int, /) -> str:
  """
  Translate an error code to a message string.
  """
  ...

def umask(mask: int, /) -> int:
  """
  Set the current numeric umask and return the previous umask.
  """
  ...

class uname_result:
  """
  uname_result: Result from os.uname().
  """

  sysname: str
  """
  operating system name
  """

  nodename: str
  """
  name of machine on network (implementation-defined)
  """

  release: str
  """
  operating system release
  """

  version: str
  """
  operating system version
  """

  machine: str
  """
  hardware identifier
  """

def ctermid() -> str:
  """
  Return the name of the controlling terminal for this process.
  """
  ...

def getegid() -> int:
  """
  Return the current process's effective group id.
  """
  ...

def geteuid() -> int:
  """
  Return the current process's effective user id.
  """
  ...

def getgid() -> int:
  """
  Return the current process's group id.
  """
  ...

def getgrouplist(user: str, group: int, /) -> list[int]:
  """
  Returns a list of groups to which a user belongs.
  """
  ...

def getgroups() -> list[int]:
  """
  Return list of supplemental group IDs for the process.
  """
  ...

def initgroups(username: str, gid: int, /) -> None:
  """
  Initialize the group access list.
  """
  ...

def getpgid(pid: int) -> int:
  """
  Call the system call getpgid(), and return the result.
  """
  ...

def getpgrp() -> int:
  """
  Return the current process group id.
  """
  ...

def getpriority(which: int, who: int) -> int:
  """
  Return program scheduling priority.
  """
  ...

def setpriority(which: int, who: int, priority: int) -> None:
  """
  Set program scheduling priority.
  """
  ...

def getresuid() -> tuple[int, int, int]:
  """
  Return a tuple of the current process's real, effective, and saved user ids.
  """
  ...

def getresgid() -> tuple[int, int, int]:
  """
  Return a tuple of the current process's real, effective, and saved group ids.
  """
  ...

def getuid() -> int:
  """
  Return the current process's user id.
  """
  ...

def setegid(egid: int, /) -> None:
  """
  Set the current process's effective group id.
  """
  ...

def seteuid(euid: int, /) -> None:
  """
  Set the current process's effective user id.
  """
  ...

def setgid(gid: int, /) -> None:
  """
  Set the current process's group id.
  """
  ...

def setgroups(groups: Sequence[int], /) -> None:
  """
  Set the groups of the current process to list.
  """
  ...

def setpgrp() -> None:
  """
  Make the current process the leader of its process group.
  """
  ...

def setpgid(pid: int, pgrp: int, /) -> None:
  """
  Call the system call setpgid(pid, pgrp).
  """
  ...

def setregid(rgid: int, egid: int, /) -> None:
  """
  Set the current process's real and effective group ids.
  """
  ...

def setresgid(rgid: int, egid: int, sgid: int, /) -> None:
  """
  Set the current process's real, effective, and saved group ids.
  """
  ...

def setresuid(ruid: int, euid: int, suid: int, /) -> None:
  """
  Set the current process's real, effective, and saved user ids.
  """
  ...

def setreuid(ruid: int, euid: int, /) -> None:
  """
  Set the current process's real and effective user ids.
  """
  ...

def getsid(pid: int, /) -> int:
  """
  Call the system call getsid(pid) and return the result.
  """
  ...

def setsid() -> None:
  """
  Call the system call setsid().
  """
  ...

def setuid(uid: int, /) -> None:
  """
  Set the current process's user id.
  """
  ...

def uname() -> uname_result:
  """
  Return an object identifying the current operating system.
  """
  ...

def getenv(key: str) -> str | None:
  """
  Get an environment variable, return None if it doesn't exist. The optional second argument can specify an alternate default. key, default and the result are str.
  """
  ...

def getenv(key: str, default: _T) -> str | _T:
  """
  Get an environment variable, return None if it doesn't exist. The optional second argument can specify an alternate default. key, default and the result are str.
  """
  ...

def getenvb(key: bytes) -> bytes | None:
  """
  Get an environment variable, return None if it doesn't exist. The optional second argument can specify an alternate default. key, default and the result are bytes.
  """
  ...

def getenvb(key: bytes, default: _T) -> bytes | _T:
  """
  Get an environment variable, return None if it doesn't exist. The optional second argument can specify an alternate default. key, default and the result are bytes.
  """
  ...

def putenv(name: StrOrBytesPath, value: StrOrBytesPath, /) -> None:
  """
  Change or add an environment variable.
  """
  ...

def unsetenv(name: StrOrBytesPath, /) -> None:
  """
  Delete an environment variable.
  """
  ...

def putenv(name: str, value: str, /) -> None:
  """
  Change or add an environment variable.
  """
  ...

def unsetenv(name: str, /) -> None:
  """
  Delete an environment variable.
  """
  ...

def fdopen(fd: int, mode: OpenTextMode='r', buffering: int=-1, encoding: str | None=None, errors: str | None=None, newline: str | None=None, closefd: bool=True, opener: _Opener | None=None) -> TextIOWrapper:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def fdopen(fd: int, mode: OpenBinaryMode, buffering: Literal[0], encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> FileIO:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def fdopen(fd: int, mode: OpenBinaryModeUpdating, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BufferedRandom:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def fdopen(fd: int, mode: OpenBinaryModeWriting, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BufferedWriter:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def fdopen(fd: int, mode: OpenBinaryModeReading, buffering: Literal[-1, 1]=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BufferedReader:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def fdopen(fd: int, mode: OpenBinaryMode, buffering: int=-1, encoding: None=None, errors: None=None, newline: None=None, closefd: bool=True, opener: _Opener | None=None) -> BinaryIO:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def fdopen(fd: int, mode: str, buffering: int=-1, encoding: str | None=None, errors: str | None=None, newline: str | None=None, closefd: bool=True, opener: _Opener | None=None) -> IO[Any]:
  """
  Return an open file object connected to the file descriptor *fd*.  This is an alias of the `open` built-in function and accepts the same arguments. The only difference is that the first argument of `fdopen` must always be an integer.
  """
  ...

def close(fd: int) -> None:
  """
  Close a file descriptor.
  """
  ...

def closerange(fd_low: int, fd_high: int, /) -> None:
  """
  Closes all file descriptors in [fd_low, fd_high), ignoring errors.
  """
  ...

def device_encoding(fd: int) -> str | None:
  """
  Return a string describing the encoding of a terminal's file descriptor.
  """
  ...

def dup(fd: int, /) -> int:
  """
  Return a duplicate of a file descriptor.
  """
  ...

def dup2(fd: int, fd2: int, inheritable: bool=True) -> int:
  """
  Duplicate file descriptor.
  """
  ...

def fstat(fd: int) -> stat_result:
  """
  Perform a stat system call on the given file descriptor.
  """
  ...

def ftruncate(fd: int, length: int, /) -> None:
  """
  Truncate a file, specified by file descriptor, to a specific length.
  """
  ...

def fsync(fd: FileDescriptorLike) -> None:
  """
  Force write of fd to disk.
  """
  ...

def isatty(fd: int, /) -> bool:
  """
  Return True if the fd is connected to a terminal.
  """
  ...

def login_tty(fd: int, /) -> None:
  """
  Prepare the tty of which fd is a file descriptor for a new login session.
  """
  ...

def lseek(fd: int, position: int, whence: int, /) -> int:
  """
  Set the position of a file descriptor. Return the new position.
  """
  ...

def lseek(fd: int, position: int, how: int, /) -> int:
  """
  Set the position of a file descriptor. Return the new position.
  """
  ...

def open(path: StrOrBytesPath, flags: int, mode: int=511, *, dir_fd: int | None=None) -> int:
  """
  Open a file for low level IO. Returns a file descriptor (integer).
  """
  ...

def pipe() -> tuple[int, int]:
  """
  Create a pipe.
  """
  ...

def read(fd: int, length: int, /) -> bytes:
  """
  Read from a file descriptor. Returns a bytes object.
  """
  ...

def get_blocking(fd: int, /) -> bool:
  """
  Get the blocking mode of the file descriptor.
  """
  ...

def set_blocking(fd: int, blocking: bool, /) -> None:
  """
  Set the blocking mode of the specified file descriptor.
  """
  ...

def fchown(fd: int, uid: int, gid: int) -> None:
  """
  Change the owner and group id of the file specified by file descriptor.
  """
  ...

def fpathconf(fd: int, name: str | int, /) -> int:
  """
  Return the configuration limit name for the file descriptor fd.
  """
  ...

def fstatvfs(fd: int, /) -> statvfs_result:
  """
  Perform an fstatvfs system call on the given fd.
  """
  ...

def lockf(fd: int, command: int, length: int, /) -> None:
  """
  Apply, test or remove a POSIX lock on an open file descriptor.
  """
  ...

def openpty() -> tuple[int, int]:
  """
  Open a pseudo-terminal.
  """
  ...

def fdatasync(fd: FileDescriptorLike) -> None:
  """
  Force write of fd to disk without forcing update of metadata.
  """
  ...

def pipe2(flags: int, /) -> tuple[int, int]:
  """
  Create a pipe with flags set atomically.
  """
  ...

def posix_fallocate(fd: int, offset: int, length: int, /) -> None:
  """
  Ensure a file has allocated at least a particular number of bytes on disk.
  """
  ...

def posix_fadvise(fd: int, offset: int, length: int, advice: int, /) -> None:
  """
  Announce an intention to access data in a specific pattern.
  """
  ...

def pread(fd: int, length: int, offset: int, /) -> bytes:
  """
  Read a number of bytes from a file descriptor starting at a particular offset.
  """
  ...

def pwrite(fd: int, buffer: ReadableBuffer, offset: int, /) -> int:
  """
  Write bytes to a file descriptor starting at a particular offset.
  """
  ...

def preadv(fd: int, buffers: SupportsLenAndGetItem[WriteableBuffer], offset: int, flags: int=0, /) -> int:
  """
  Reads from a file descriptor into a number of mutable bytes-like objects.
  """
  ...

def pwritev(fd: int, buffers: SupportsLenAndGetItem[ReadableBuffer], offset: int, flags: int=0, /) -> int:
  """
  Writes the contents of bytes-like objects to a file descriptor at a given offset.
  """
  ...

RWF_APPEND: int
"""
Provide a per-write equivalent of the `O_APPEND` `os.open` flag. This flag is meaningful only for `os.pwritev`, and its effect applies only to the data range written by the system call. The *offset* argument does not affect the write operation; the data is always appended to the end of the file. However, if the *offset* argument is `-1`, the current file *offset* is updated.
"""

RWF_DSYNC: int
"""
Provide a per-write equivalent of the `O_DSYNC` `os.open` flag. This flag effect applies only to the data range written by the system call.
"""

RWF_SYNC: int
"""
Provide a per-write equivalent of the `O_SYNC` `os.open` flag. This flag effect applies only to the data range written by the system call.
"""

RWF_HIPRI: int
"""
High priority read/write. Allows block-based filesystems to use polling of the device, which provides lower latency, but may use additional resources.
"""

RWF_NOWAIT: int
"""
Do not wait for data which is not immediately available. If this flag is specified, the system call will return instantly if it would have to read data from the backing storage or wait for a lock.
"""

def sendfile(out_fd: FileDescriptor, in_fd: FileDescriptor, offset: int | None, count: int) -> int:
  """
  Copy count bytes from file descriptor in_fd to file descriptor out_fd.
  """
  ...

def sendfile(out_fd: FileDescriptor, in_fd: FileDescriptor, offset: int, count: int, headers: Sequence[ReadableBuffer]=(), trailers: Sequence[ReadableBuffer]=(), flags: int=0) -> int:
  """
  Copy count bytes from file descriptor in_fd to file descriptor out_fd.
  """
  ...

def readv(fd: int, buffers: SupportsLenAndGetItem[WriteableBuffer], /) -> int:
  """
  Read from a file descriptor fd into an iterable of buffers.
  """
  ...

def writev(fd: int, buffers: SupportsLenAndGetItem[ReadableBuffer], /) -> int:
  """
  Iterate over buffers, and write the contents of each to a file descriptor.
  """
  ...

def readinto(fd: int, buffer: ReadableBuffer, /) -> int:
  """
  Read into a buffer object from a file descriptor.
  """
  ...

class terminal_size:
  """
  A tuple of (columns, lines) for holding terminal window size
  """

  columns: int
  """
  width of the terminal window in characters
  """

  lines: int
  """
  height of the terminal window in characters
  """

def get_terminal_size(fd: int=..., /) -> terminal_size:
  """
  Return the size of the terminal window as (columns, lines).
  """
  ...

def get_inheritable(fd: int, /) -> bool:
  """
  Get the close-on-exe flag of the specified file descriptor.
  """
  ...

def set_inheritable(fd: int, inheritable: bool, /) -> None:
  """
  Set the inheritable flag of the specified file descriptor.
  """
  ...

def get_handle_inheritable(handle: int, /) -> bool:
  """
  Get the "inheritable" flag of the specified handle (a boolean).
  """
  ...

def set_handle_inheritable(handle: int, inheritable: bool, /) -> None:
  """
  Set the "inheritable" flag of the specified handle.
  """
  ...

def tcgetpgrp(fd: int, /) -> int:
  """
  Return the process group associated with the terminal specified by fd.
  """
  ...

def tcsetpgrp(fd: int, pgid: int, /) -> None:
  """
  Set the process group associated with the terminal specified by fd.
  """
  ...

def ttyname(fd: int, /) -> str:
  """
  Return the name of the terminal device connected to 'fd'.
  """
  ...

def write(fd: int, data: ReadableBuffer, /) -> int:
  """
  Write a bytes object to a file descriptor.
  """
  ...

def access(path: FileDescriptorOrPath, mode: int, *, dir_fd: int | None=None, effective_ids: bool=False, follow_symlinks: bool=True) -> bool:
  """
  Use the real uid/gid to test for access to a path.
  """
  ...

def chdir(path: FileDescriptorOrPath) -> None:
  """
  Change the current working directory to the specified path.
  """
  ...

def fchdir(fd: FileDescriptorLike) -> None:
  """
  Change to the directory of the given file descriptor.
  """
  ...

def getcwd() -> str:
  """
  Return a unicode string representing the current working directory.
  """
  ...

def getcwdb() -> bytes:
  """
  Return a bytes string representing the current working directory.
  """
  ...

def chmod(path: FileDescriptorOrPath, mode: int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Change the access permissions of a file.
  """
  ...

def chflags(path: StrOrBytesPath, flags: int, follow_symlinks: bool=True) -> None:
  """
  Chflags for `os`. Call `os.chflags(path, flags, follow_symlinks)`.
  """
  ...

def lchflags(path: StrOrBytesPath, flags: int) -> None:
  """
  Set the flags of *path* to the numeric *flags*, like `chflags`, but do not follow symbolic links.  As of Python 3.3, this is equivalent to `os.chflags(path, flags, follow_symlinks=False)`.
  """
  ...

def chroot(path: StrOrBytesPath) -> None:
  """
  Change root directory to path.
  """
  ...

def chown(path: FileDescriptorOrPath, uid: int, gid: int, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Change the owner and group id of path to the numeric uid and gid.
  """
  ...

def lchown(path: StrOrBytesPath, uid: int, gid: int) -> None:
  """
  Change the owner and group id of path to the numeric uid and gid.
  """
  ...

def link(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Create a hard link to a file.
  """
  ...

def lstat(path: StrOrBytesPath, *, dir_fd: int | None=None) -> stat_result:
  """
  Perform a stat system call on the given path, without following symbolic links.
  """
  ...

def mkdir(path: StrOrBytesPath, mode: int=511, *, dir_fd: int | None=None) -> None:
  """
  Create a directory.
  """
  ...

def mkfifo(path: StrOrBytesPath, mode: int=438, *, dir_fd: int | None=None) -> None:
  """
  Create a "fifo" (a POSIX named pipe).
  """
  ...

def makedirs(name: StrOrBytesPath, mode: int=511, exist_ok: bool=False, *, parent_mode: int | None=None) -> None:
  """
  Super-mkdir; create a leaf directory and all intermediate ones. Works like mkdir, except that any intermediate path segment (not just the rightmost) will be created if it does not exist. If the target directory already exists, raise an OSError if exist_ok is False. Otherwise no exception is raised. This is recursive.
  """
  ...

def makedirs(name: StrOrBytesPath, mode: int=511, exist_ok: bool=False) -> None:
  """
  Super-mkdir; create a leaf directory and all intermediate ones. Works like mkdir, except that any intermediate path segment (not just the rightmost) will be created if it does not exist. If the target directory already exists, raise an OSError if exist_ok is False. Otherwise no exception is raised. This is recursive.
  """
  ...

def mknod(path: StrOrBytesPath, mode: int=384, device: int=0, *, dir_fd: int | None=None) -> None:
  """
  Create a node in the file system.
  """
  ...

def major(device: int, /) -> int:
  """
  Extracts a device major number from a raw device number.
  """
  ...

def minor(device: int, /) -> int:
  """
  Extracts a device minor number from a raw device number.
  """
  ...

def makedev(major: int, minor: int, /) -> int:
  """
  Composes a raw device number from the major and minor device numbers.
  """
  ...

def pathconf(path: FileDescriptorOrPath, name: str | int) -> int:
  """
  Return the configuration limit name for the file or directory path.
  """
  ...

def readlink(path: GenericPath[AnyStr], *, dir_fd: int | None=None) -> AnyStr:
  """
  Return a string representing the path to which the symbolic link points.
  """
  ...

def remove(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Remove a file (same as unlink()).
  """
  ...

def removedirs(name: StrOrBytesPath) -> None:
  """
  Super-rmdir; remove a leaf directory and all empty intermediate ones. Works like rmdir except that, if the leaf directory is successfully removed, directories corresponding to rightmost path segments will be pruned away until either the whole path is consumed or an error occurs. Errors during this latter phase are ignored -- they generally mean that a directory was not empty.
  """
  ...

def rename(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None) -> None:
  """
  Rename a file or directory.
  """
  ...

def renames(old: StrOrBytesPath, new: StrOrBytesPath) -> None:
  """
  Super-rename; create directories as necessary and delete any left empty. Works like rename, except creation of any intermediate directories needed to make the new pathname good is attempted first. After the rename, directories corresponding to rightmost path segments of the old name will be pruned until either the whole path is consumed or a nonempty directory is found.
  """
  ...

def replace(src: StrOrBytesPath, dst: StrOrBytesPath, *, src_dir_fd: int | None=None, dst_dir_fd: int | None=None) -> None:
  """
  Rename a file or directory, overwriting the destination.
  """
  ...

def rmdir(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Remove a directory.
  """
  ...

def scandir(path: None=None) -> _ScandirIterator[str]:
  """
  Return an iterator of DirEntry objects for given path.
  """
  ...

def scandir(path: int) -> _ScandirIterator[str]:
  """
  Return an iterator of DirEntry objects for given path.
  """
  ...

def scandir(path: GenericPath[AnyStr]) -> _ScandirIterator[AnyStr]:
  """
  Return an iterator of DirEntry objects for given path.
  """
  ...

def stat(path: FileDescriptorOrPath, *, dir_fd: int | None=None, follow_symlinks: bool=True) -> stat_result:
  """
  Perform a stat system call on the given path.
  """
  ...

def statvfs(path: FileDescriptorOrPath) -> statvfs_result:
  """
  Perform a statvfs system call on the given path.
  """
  ...

class statx_result:
  """
  Represents statx result in `os`. Returned by `os.statx()`.
  """

  stx_mask: int
  """
  Bit mask of fields returned by the filesystem. Check it before using optional attributes.
  """

  stx_blksize: int
  """
  Preferred block size in bytes for efficient file I/O.
  """

  stx_attributes: int
  """
  File attribute flags. Test `stx_attributes_mask` to see which flags the filesystem supports.
  """

  stx_attributes_mask: int
  """
  Mask of file attributes supported by this filesystem.
  """

  stx_rdev_major: int
  """
  Extended file status for `rdev_major`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_rdev_minor: int
  """
  Extended file status for `rdev_minor`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_rdev: int
  """
  Extended file status for `rdev`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_dev_major: int
  """
  Extended file status for `dev_major`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_dev_minor: int
  """
  Extended file status for `dev_minor`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_dev: int
  """
  Extended file status for `dev`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_mode: int | None
  """
  Bit field combining the file type and permission bits. Use the `stat` helpers to test the type.
  """

  stx_nlink: int | None
  """
  Number of hard links to the inode.
  """

  stx_uid: int | None
  """
  User ID of the file owner.
  """

  stx_gid: int | None
  """
  Group ID of the file owner.
  """

  stx_ino: int | None
  """
  Inode number of the file within the device.
  """

  stx_size: int | None
  """
  File length in bytes, excluding any terminating byte.
  """

  stx_blocks: int | None
  """
  Number of allocated 512-byte blocks. A sparse file can occupy fewer blocks than its apparent length suggests.
  """

  stx_atime: float | None
  """
  Extended file status for `atime`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_atime_ns: int | None
  """
  Extended file status for `atime_ns`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_btime: float | None
  """
  Creation timestamp if supplied by the filesystem.
  """

  stx_btime_ns: int | None
  """
  Extended file status for `btime_ns`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_ctime: float | None
  """
  Extended file status for `ctime`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_ctime_ns: int | None
  """
  Extended file status for `ctime_ns`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_mtime: float | None
  """
  Extended file status for `mtime`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_mtime_ns: int | None
  """
  Extended file status for `mtime_ns`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_mnt_id: int | None
  """
  Mount identifier for the filesystem containing the file.
  """

  stx_dio_mem_align: int | None
  """
  Extended file status for `dio_mem_align`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

  stx_dio_offset_align: int | None
  """
  Extended file status for `dio_offset_align`. Check `stx_mask` before relying on fields that the filesystem may omit.
  """

def statx(path: FileDescriptorOrPath, mask: int, *, flags: int=0, dir_fd: int | None=None, follow_symlinks: bool=True) -> statx_result:
  """
  Statx using `os`. The result is returned as `statx_result`.
  """
  ...

def symlink(src: StrOrBytesPath, dst: StrOrBytesPath, target_is_directory: bool=False, *, dir_fd: int | None=None) -> None:
  """
  Create a symbolic link pointing to src named dst.
  """
  ...

def sync() -> None:
  """
  Force write of everything to disk.
  """
  ...

def truncate(path: FileDescriptorOrPath, length: int) -> None:
  """
  Truncate a file, specified by path, to a specific length.
  """
  ...

def unlink(path: StrOrBytesPath, *, dir_fd: int | None=None) -> None:
  """
  Remove a file (same as remove()).
  """
  ...

def utime(path: FileDescriptorOrPath, times: tuple[int, int] | tuple[float, float] | None=None, *, ns: tuple[int, int]=..., dir_fd: int | None=None, follow_symlinks: bool=True) -> None:
  """
  Set the access and modified time of path.
  """
  ...

def walk(top: GenericPath[AnyStr], topdown: bool=True, onerror: _OnError | None=None, followlinks: bool=False) -> Iterator[tuple[AnyStr, list[AnyStr], list[AnyStr]]]:
  """
  Directory tree generator.
  """
  ...

def fwalk(top: StrPath='.', topdown: bool=True, onerror: _OnError | None=None, *, follow_symlinks: bool=False, dir_fd: int | None=None) -> Iterator[tuple[str, list[str], list[str], int]]:
  """
  Directory tree generator.
  """
  ...

def fwalk(top: BytesPath, topdown: bool=True, onerror: _OnError | None=None, *, follow_symlinks: bool=False, dir_fd: int | None=None) -> Iterator[tuple[bytes, list[bytes], list[bytes], int]]:
  """
  Directory tree generator.
  """
  ...

def getxattr(path: FileDescriptorOrPath, attribute: StrOrBytesPath, *, follow_symlinks: bool=True) -> bytes:
  """
  Return the value of extended attribute attribute on path.
  """
  ...

def listxattr(path: FileDescriptorOrPath | None=None, *, follow_symlinks: bool=True) -> list[str]:
  """
  Return a list of extended attributes on path.
  """
  ...

def removexattr(path: FileDescriptorOrPath, attribute: StrOrBytesPath, *, follow_symlinks: bool=True) -> None:
  """
  Remove extended attribute attribute on path.
  """
  ...

def setxattr(path: FileDescriptorOrPath, attribute: StrOrBytesPath, value: ReadableBuffer, flags: int=0, *, follow_symlinks: bool=True) -> None:
  """
  Set extended attribute attribute on path to value.
  """
  ...

def abort() -> NoReturn:
  """
  Abort the interpreter immediately.
  """
  ...

def execl(file: StrOrBytesPath, *args: Unpack[tuple[StrOrBytesPath, Unpack[tuple[StrOrBytesPath, ...]]]]) -> NoReturn:
  """
  Execute the executable file with argument list args, replacing the current process.
  """
  ...

def execlp(file: StrOrBytesPath, *args: Unpack[tuple[StrOrBytesPath, Unpack[tuple[StrOrBytesPath, ...]]]]) -> NoReturn:
  """
  Execute the executable file (which is searched for along $PATH) with argument list args, replacing the current process.
  """
  ...

def execle(file: StrOrBytesPath, *args: Unpack[tuple[StrOrBytesPath, Unpack[tuple[StrOrBytesPath, ...]], _ExecEnv]]) -> NoReturn:
  """
  Execute the executable file with argument list args and environment env, replacing the current process.
  """
  ...

def execlpe(file: StrOrBytesPath, *args: Unpack[tuple[StrOrBytesPath, Unpack[tuple[StrOrBytesPath, ...]], _ExecEnv]]) -> NoReturn:
  """
  Execute the executable file (which is searched for along $PATH) with argument list args and environment env, replacing the current process.
  """
  ...

def execv(path: StrOrBytesPath, argv: _ExecVArgs, /) -> NoReturn:
  """
  Execute an executable path with arguments, replacing current process.
  """
  ...

def execve(path: FileDescriptorOrPath, argv: _ExecVArgs, env: _ExecEnv) -> NoReturn:
  """
  Execute an executable path with arguments, replacing current process.
  """
  ...

def execvp(file: StrOrBytesPath, args: _ExecVArgs) -> NoReturn:
  """
  Execute the executable file (which is searched for along $PATH) with argument list args, replacing the current process. args may be a list or tuple of strings.
  """
  ...

def execvpe(file: StrOrBytesPath, args: _ExecVArgs, env: _ExecEnv) -> NoReturn:
  """
  Execute the executable file (which is searched for along $PATH) with argument list args and environment env, replacing the current process. args may be a list or tuple of strings.
  """
  ...

def kill(pid: int, signal: int, /) -> None:
  """
  Kill a process with a signal.
  """
  ...

def fork() -> int:
  """
  Fork a child process.
  """
  ...

def forkpty() -> tuple[int, int]:
  """
  Fork a new process with a new pseudo-terminal as controlling tty.
  """
  ...

def killpg(pgid: int, signal: int, /) -> None:
  """
  Kill a process group with a signal.
  """
  ...

def nice(increment: int, /) -> int:
  """
  Add increment to the priority of process and return the new priority.
  """
  ...

def plock(op: int, /) -> None:
  """
  Lock program segments into memory.  The value of *op* (defined in `<sys/lock.h>`) determines which segments are locked.
  """
  ...

def popen(cmd: str, mode: str='r', buffering: int=-1) -> _wrap_close:
  """
  Open a pipe to or from command *cmd*. The return value is an open file object connected to the pipe, which can be read or written depending on whether *mode* is `'r'` (default) or `'w'`. The *buffering* argument have the same meaning as the corresponding argument to the built-in `open` function. The returned file object reads or writes text strings rather than bytes.
  """
  ...

def spawnl(mode: int, file: StrOrBytesPath, arg0: StrOrBytesPath, *args: StrOrBytesPath) -> int:
  """
  Execute file with arguments from args in a subprocess. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnle(mode: int, file: StrOrBytesPath, arg0: StrOrBytesPath, *args: Any) -> int:
  """
  Execute file with arguments from args in a subprocess with the supplied environment. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnv(mode: int, file: StrOrBytesPath, args: _ExecVArgs) -> int:
  """
  Execute file with arguments from args in a subprocess. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnve(mode: int, file: StrOrBytesPath, args: _ExecVArgs, env: _ExecEnv) -> int:
  """
  Execute file with arguments from args in a subprocess with the specified environment. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnv(mode: int, path: StrOrBytesPath, argv: _ExecVArgs, /) -> int:
  """
  Execute file with arguments from args in a subprocess. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnve(mode: int, path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv, /) -> int:
  """
  Execute file with arguments from args in a subprocess with the specified environment. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def system(command: StrOrBytesPath) -> int:
  """
  Execute the command in a subshell.
  """
  ...

class times_result:
  """
  times_result: Result from os.times().
  """

  user: float
  """
  User exposed by `times_result`. Read it from the instance as `obj.user`.
  """

  system: float
  """
  system time
  """

  children_user: float
  """
  user time of children
  """

  children_system: float
  """
  system time of children
  """

  elapsed: float
  """
  elapsed time since an arbitrary point in the past
  """

def times() -> times_result:
  """
  Return a collection containing process timing information.
  """
  ...

def waitpid(pid: int, options: int, /) -> tuple[int, int]:
  """
  Wait for completion of a given child process.
  """
  ...

def startfile(filepath: StrOrBytesPath, operation: str=..., arguments: str='', cwd: StrOrBytesPath | None=None, show_cmd: int=1) -> None:
  """
  Start a file with its associated application.
  """
  ...

def spawnlp(mode: int, file: StrOrBytesPath, arg0: StrOrBytesPath, *args: StrOrBytesPath) -> int:
  """
  Execute file (which is looked for along $PATH) with arguments from args in a subprocess with the supplied environment. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnlpe(mode: int, file: StrOrBytesPath, arg0: StrOrBytesPath, *args: Any) -> int:
  """
  Execute file (which is looked for along $PATH) with arguments from args in a subprocess with the supplied environment. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnvp(mode: int, file: StrOrBytesPath, args: _ExecVArgs) -> int:
  """
  Execute file (which is looked for along $PATH) with arguments from args in a subprocess. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def spawnvpe(mode: int, file: StrOrBytesPath, args: _ExecVArgs, env: _ExecEnv) -> int:
  """
  Execute file (which is looked for along $PATH) with arguments from args in a subprocess with the supplied environment. If mode == P_NOWAIT return the pid of the process. If mode == P_WAIT return the process's exit code if it exits normally; otherwise return -SIG, where SIG is the signal that killed it.
  """
  ...

def wait() -> tuple[int, int]:
  """
  Wait for completion of a child process.
  """
  ...

class waitid_result:
  """
  waitid_result: Result from waitid.
  """

  si_pid: int
  """
  Si PID exposed by `waitid_result`. Read it from the instance as `obj.si_pid`.
  """

  si_uid: int
  """
  Si uid exposed by `waitid_result`. Read it from the instance as `obj.si_uid`.
  """

  si_signo: int
  """
  Si signo exposed by `waitid_result`. Read it from the instance as `obj.si_signo`.
  """

  si_status: int
  """
  Si status exposed by `waitid_result`. Read it from the instance as `obj.si_status`.
  """

  si_code: int
  """
  Si code exposed by `waitid_result`. Read it from the instance as `obj.si_code`.
  """

def waitid(idtype: int, ident: int, options: int, /) -> waitid_result | None:
  """
  Returns the result of waiting for a process or processes.
  """
  ...

def wait3(options: int) -> tuple[int, int, struct_rusage]:
  """
  Wait for completion of a child process.
  """
  ...

def wait4(pid: int, options: int) -> tuple[int, int, struct_rusage]:
  """
  Wait for completion of a specific child process.
  """
  ...

def WCOREDUMP(status: int, /) -> bool:
  """
  Return True if the process returning status was dumped to a core file.
  """
  ...

def WIFCONTINUED(status: int) -> bool:
  """
  Return True if a particular process was continued from a job control stop.
  """
  ...

def WIFSTOPPED(status: int) -> bool:
  """
  Return True if the process returning status was stopped.
  """
  ...

def WIFSIGNALED(status: int) -> bool:
  """
  Return True if the process returning status was terminated by a signal.
  """
  ...

def WIFEXITED(status: int) -> bool:
  """
  Return True if the process returning status exited via the exit() system call.
  """
  ...

def WEXITSTATUS(status: int) -> int:
  """
  Return the process return code from status.
  """
  ...

def WSTOPSIG(status: int) -> int:
  """
  Return the signal that stopped the process that provided the status value.
  """
  ...

def WTERMSIG(status: int) -> int:
  """
  Return the signal that terminated the process that provided the status value.
  """
  ...

def posix_spawn(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int | None=None, resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param] | None=None) -> int:
  """
  Execute the program specified by path in a new process.
  """
  ...

def posix_spawnp(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int | None=None, resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param] | None=None) -> int:
  """
  Execute the program specified by path in a new process.
  """
  ...

def posix_spawn(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Execute the program specified by path in a new process.
  """
  ...

def posix_spawnp(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv | None, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Execute the program specified by path in a new process.
  """
  ...

def posix_spawn(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Execute the program specified by path in a new process.
  """
  ...

def posix_spawnp(path: StrOrBytesPath, argv: _ExecVArgs, env: _ExecEnv, /, *, file_actions: Sequence[tuple[Any, ...]] | None=(), setpgroup: int=..., resetids: bool=False, setsid: bool=False, setsigmask: Iterable[int]=(), setsigdef: Iterable[int]=(), scheduler: tuple[Any, sched_param]=...) -> int:
  """
  Execute the program specified by path in a new process.
  """
  ...

POSIX_SPAWN_OPEN: int
"""
Declared as `POSIX_SPAWN_OPEN = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

POSIX_SPAWN_CLOSE: int
"""
Declared as `POSIX_SPAWN_CLOSE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

POSIX_SPAWN_DUP2: int
"""
Declared as `POSIX_SPAWN_DUP2 = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

class sched_param:
  """
  Currently has only one field: sched_priority
  """

  sched_priority: int
  """
  the scheduling priority
  """

def sched_get_priority_min(policy: int) -> int:
  """
  Get the minimum scheduling priority for policy.
  """
  ...

def sched_get_priority_max(policy: int) -> int:
  """
  Get the maximum scheduling priority for policy.
  """
  ...

def sched_yield() -> None:
  """
  Voluntarily relinquish the CPU.
  """
  ...

def sched_setscheduler(pid: int, policy: int, param: sched_param, /) -> None:
  """
  Set the scheduling policy for the process identified by pid.
  """
  ...

def sched_getscheduler(pid: int, /) -> int:
  """
  Get the scheduling policy for the process identified by pid.
  """
  ...

def sched_rr_get_interval(pid: int, /) -> float:
  """
  Return the round-robin quantum for the process identified by pid, in seconds.
  """
  ...

def sched_setparam(pid: int, param: sched_param, /) -> None:
  """
  Set scheduling parameters for the process identified by pid.
  """
  ...

def sched_getparam(pid: int, /) -> sched_param:
  """
  Returns scheduling parameters for the process identified by pid.
  """
  ...

def sched_setaffinity(pid: int, mask: Iterable[int], /) -> None:
  """
  Set the CPU affinity of the process identified by pid to mask.
  """
  ...

def sched_getaffinity(pid: int, /) -> set[int]:
  """
  Return the affinity of the process identified by pid (or the current process if zero).
  """
  ...

def cpu_count() -> int | None:
  """
  Return the number of logical CPUs in the system.
  """
  ...

def process_cpu_count() -> int:
  """
  Get the number of CPUs of the current process.
  """
  ...

def process_cpu_count() -> int | None:
  """
  Get the number of CPUs of the current process.
  """
  ...

def confstr(name: str | int, /) -> str | None:
  """
  Return a string-valued system configuration variable.
  """
  ...

def getloadavg() -> tuple[float, float, float]:
  """
  Return average recent system load information.
  """
  ...

def sysconf(name: str | int, /) -> int:
  """
  Return an integer-valued system configuration variable.
  """
  ...

def getrandom(size: int, flags: int=0) -> bytes:
  """
  Obtain a series of random bytes.
  """
  ...

def urandom(size: int, /) -> bytes:
  """
  Return a bytes object containing random bytes suitable for cryptographic use.
  """
  ...

def register_at_fork(*, before: Callable[..., Any] | None=..., after_in_parent: Callable[..., Any] | None=..., after_in_child: Callable[..., Any] | None=...) -> None:
  """
  Register callables to be called when forking a new process.
  """
  ...

def add_dll_directory(path: str) -> _AddedDllDirectory:
  """
  Add a path to the DLL search path.
  """
  ...

MFD_CLOEXEC: int
"""
Reference `os.MFD_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_CLOEXEC')` on other platforms.
"""

MFD_ALLOW_SEALING: int
"""
Reference `os.MFD_ALLOW_SEALING` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_ALLOW_SEALING')` on other platforms.
"""

MFD_HUGETLB: int
"""
Reference `os.MFD_HUGETLB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGETLB')` on other platforms.
"""

MFD_HUGE_SHIFT: int
"""
Reference `os.MFD_HUGE_SHIFT` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_SHIFT')` on other platforms.
"""

MFD_HUGE_MASK: int
"""
Reference `os.MFD_HUGE_MASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_MASK')` on other platforms.
"""

MFD_HUGE_64KB: int
"""
Reference `os.MFD_HUGE_64KB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_64KB')` on other platforms.
"""

MFD_HUGE_512KB: int
"""
Reference `os.MFD_HUGE_512KB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_512KB')` on other platforms.
"""

MFD_HUGE_1MB: int
"""
Reference `os.MFD_HUGE_1MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_1MB')` on other platforms.
"""

MFD_HUGE_2MB: int
"""
Reference `os.MFD_HUGE_2MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_2MB')` on other platforms.
"""

MFD_HUGE_8MB: int
"""
Reference `os.MFD_HUGE_8MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_8MB')` on other platforms.
"""

MFD_HUGE_16MB: int
"""
Reference `os.MFD_HUGE_16MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_16MB')` on other platforms.
"""

MFD_HUGE_32MB: int
"""
Reference `os.MFD_HUGE_32MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_32MB')` on other platforms.
"""

MFD_HUGE_256MB: int
"""
Reference `os.MFD_HUGE_256MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_256MB')` on other platforms.
"""

MFD_HUGE_512MB: int
"""
Reference `os.MFD_HUGE_512MB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_512MB')` on other platforms.
"""

MFD_HUGE_1GB: int
"""
Reference `os.MFD_HUGE_1GB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_1GB')` on other platforms.
"""

MFD_HUGE_2GB: int
"""
Reference `os.MFD_HUGE_2GB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_2GB')` on other platforms.
"""

MFD_HUGE_16GB: int
"""
Reference `os.MFD_HUGE_16GB` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'MFD_HUGE_16GB')` on other platforms.
"""

def memfd_create(name: str, flags: int=...) -> int:
  """
  Create an anonymous file and return a file descriptor that refers to it. *flags* must be one of the `os.MFD_*` constants available on the system (or a bitwise ORed combination of them).  By default, the new file descriptor is non-inheritable.
  """
  ...

def copy_file_range(src: int, dst: int, count: int, offset_src: int | None=None, offset_dst: int | None=None) -> int:
  """
  Copy count bytes from one file descriptor to another.
  """
  ...

def waitstatus_to_exitcode(status: int) -> int:
  """
  Convert a wait status to an exit code.
  """
  ...

def pidfd_open(pid: int, flags: int=0) -> int:
  """
  Return a file descriptor referring to the process *pid*.
  """
  ...

PIDFD_NONBLOCK: int
"""
Declared as `PIDFD_NONBLOCK = 2048`. Use the symbolic name because values can differ between platforms or releases.
"""

def listdrives() -> list[str]:
  """
  Return a list containing the names of drives on a Windows system.
  """
  ...

def listmounts(volume: str) -> list[str]:
  """
  Return a list containing the mount points for a volume on a Windows system.
  """
  ...

def listvolumes() -> list[str]:
  """
  Return a list containing the volumes in the system.
  """
  ...

EFD_CLOEXEC: int
"""
Set close-on-exec flag for new `eventfd` file descriptor.
"""

EFD_NONBLOCK: int
"""
Set `O_NONBLOCK` status flag for new `eventfd` file descriptor.
"""

EFD_SEMAPHORE: int
"""
Provide semaphore-like semantics for reads from an `eventfd` file descriptor. On read the internal counter is decremented by one.
"""

SPLICE_F_MORE: int
"""
Reference `os.SPLICE_F_MORE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'SPLICE_F_MORE')` on other platforms.
"""

SPLICE_F_MOVE: int
"""
Reference `os.SPLICE_F_MOVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'SPLICE_F_MOVE')` on other platforms.
"""

SPLICE_F_NONBLOCK: int
"""
Reference `os.SPLICE_F_NONBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'SPLICE_F_NONBLOCK')` on other platforms.
"""

def eventfd(initval: int, flags: int=524288) -> FileDescriptor:
  """
  Creates and returns an event notification file descriptor.
  """
  ...

def eventfd_read(fd: FileDescriptor) -> int:
  """
  Read eventfd value
  """
  ...

def eventfd_write(fd: FileDescriptor, value: int) -> None:
  """
  Write eventfd value.
  """
  ...

def splice(src: FileDescriptor, dst: FileDescriptor, count: int, offset_src: int | None=None, offset_dst: int | None=None, flags: int=0) -> int:
  """
  Transfer count bytes from one pipe to a descriptor or vice versa.
  """
  ...

CLONE_FILES: int
"""
Reference `os.CLONE_FILES` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_FILES')` on other platforms.
"""

CLONE_FS: int
"""
Reference `os.CLONE_FS` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_FS')` on other platforms.
"""

CLONE_NEWCGROUP: int
"""
Reference `os.CLONE_NEWCGROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWCGROUP')` on other platforms.
"""

CLONE_NEWIPC: int
"""
Reference `os.CLONE_NEWIPC` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWIPC')` on other platforms.
"""

CLONE_NEWNET: int
"""
Reference `os.CLONE_NEWNET` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWNET')` on other platforms.
"""

CLONE_NEWNS: int
"""
Reference `os.CLONE_NEWNS` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWNS')` on other platforms.
"""

CLONE_NEWPID: int
"""
Reference `os.CLONE_NEWPID` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWPID')` on other platforms.
"""

CLONE_NEWTIME: int
"""
Reference `os.CLONE_NEWTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWTIME')` on other platforms.
"""

CLONE_NEWUSER: int
"""
Reference `os.CLONE_NEWUSER` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWUSER')` on other platforms.
"""

CLONE_NEWUTS: int
"""
Reference `os.CLONE_NEWUTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_NEWUTS')` on other platforms.
"""

CLONE_SIGHAND: int
"""
Reference `os.CLONE_SIGHAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_SIGHAND')` on other platforms.
"""

CLONE_SYSVSEM: int
"""
Reference `os.CLONE_SYSVSEM` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_SYSVSEM')` on other platforms.
"""

CLONE_THREAD: int
"""
Reference `os.CLONE_THREAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_THREAD')` on other platforms.
"""

CLONE_VM: int
"""
Reference `os.CLONE_VM` by name instead of assuming a particular numeric value. Check availability with `hasattr(os, 'CLONE_VM')` on other platforms.
"""

def unshare(flags: int) -> None:
  """
  Disassociate parts of a process (or thread) execution context.
  """
  ...

def setns(fd: FileDescriptorLike, nstype: int=0) -> None:
  """
  Move the calling thread into different namespaces.
  """
  ...

def posix_openpt(oflag: int, /) -> int:
  """
  Open and return a file descriptor for a master pseudo-terminal device.
  """
  ...

def grantpt(fd: FileDescriptorLike, /) -> None:
  """
  Grant access to the slave pseudo-terminal device.
  """
  ...

def unlockpt(fd: FileDescriptorLike, /) -> None:
  """
  Unlock a pseudo-terminal master/slave pair.
  """
  ...

def ptsname(fd: FileDescriptorLike, /) -> str:
  """
  Return the name of the slave pseudo-terminal device.
  """
  ...

TFD_TIMER_ABSTIME: int
"""
Declared as `TFD_TIMER_ABSTIME = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

TFD_TIMER_CANCEL_ON_SET: int
"""
Declared as `TFD_TIMER_CANCEL_ON_SET = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

TFD_NONBLOCK: int
"""
A flag for the `timerfd_create` function, which sets the `O_NONBLOCK` status flag for the new timer file descriptor. If `TFD_NONBLOCK` is not set as a flag, `read` blocks.
"""

TFD_CLOEXEC: int
"""
A flag for the `timerfd_create` function, If `TFD_CLOEXEC` is set as a flag, set close-on-exec flag for new file descriptor.
"""

POSIX_SPAWN_CLOSEFROM: int
"""
(`os.POSIX_SPAWN_CLOSEFROM`, *fd*)
"""

def timerfd_create(clockid: int, /, *, flags: int=0) -> int:
  """
  Create and return a timer file descriptor.
  """
  ...

def timerfd_settime(fd: FileDescriptor, /, *, flags: int=0, initial: float=0.0, interval: float=0.0) -> tuple[float, float]:
  """
  Alter a timer file descriptor's internal timer in seconds.
  """
  ...

def timerfd_settime_ns(fd: FileDescriptor, /, *, flags: int=0, initial: int=0, interval: int=0) -> tuple[int, int]:
  """
  Alter a timer file descriptor's internal timer in nanoseconds.
  """
  ...

def timerfd_gettime(fd: FileDescriptor, /) -> tuple[float, float]:
  """
  Return a tuple of a timer file descriptor's (next expiration, interval) in float seconds.
  """
  ...

def timerfd_gettime_ns(fd: FileDescriptor, /) -> tuple[int, int]:
  """
  Return a tuple of a timer file descriptor's (next expiration, interval) in nanoseconds.
  """
  ...

def fchmod(fd: int, mode: int) -> None:
  """
  Change the access permissions of the file given by file descriptor fd.
  """
  ...

def lchmod(path: StrOrBytesPath, mode: int) -> None:
  """
  Change the mode of *path* to the numeric *mode*. If path is a symlink, this affects the symlink rather than the target.  See the docs for `chmod` for possible values of *mode*.  As of Python 3.3, this is equivalent to `os.chmod(path, mode, follow_symlinks=False)`.
  """
  ...

altsep: LiteralString
"""
An alternative character used by the operating system to separate pathname components, or `None` if only one separator character exists.  This is set to `'/'` on Windows systems where `sep` is a backslash. Also available via
"""

curdir: LiteralString
"""
The constant string used by the operating system to refer to the current directory. This is `'.'` for Windows and POSIX. Also available via
"""

defpath: LiteralString
"""
Access `os.defpath` as a `LiteralString` value after importing `os`.
"""

devnull: LiteralString
"""
The file path of the null device. For example: `'/dev/null'` for POSIX, `'nul'` for Windows.  Also available via `os.path`.
"""

extsep: LiteralString
"""
The character which separates the base filename from the extension; for example, the `'.'` in `os.py`. Also available via `os.path`.
"""

pardir: LiteralString
"""
The constant string used by the operating system to refer to the parent directory. This is `'..'` for Windows and POSIX. Also available via
"""

pathsep: LiteralString
"""
The character conventionally used by the operating system to separate search path components (as in `PATH`), such as `':'` for POSIX or `';'` for Windows. Also available via `os.path`.
"""

sep: LiteralString
"""
Access `os.sep` as a `LiteralString` value after importing `os`.
"""
