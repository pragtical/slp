const std = @import("std");

/// Access `std.os.plan9` after `const std = @import("std");`.
pub const plan9 = struct {

  /// Use `std.os.plan9.fd_t` from `std.os.plan9`. Defined as `i32`.
  pub const fd_t = i32;

  /// Use `std.os.plan9.STDIN_FILENO` from `std.os.plan9`. Defined as `0`.
  pub const STDIN_FILENO = 0;

  /// Use `std.os.plan9.STDOUT_FILENO` from `std.os.plan9`. Defined as `1`.
  pub const STDOUT_FILENO = 1;

  /// Use `std.os.plan9.STDERR_FILENO` from `std.os.plan9`. Defined as `2`.
  pub const STDERR_FILENO = 2;

  /// Use `std.os.plan9.PATH_MAX` from `std.os.plan9`. Defined as `1023`.
  pub const PATH_MAX = 1023;

  /// Use `std.os.plan9.syscall_bits` from `std.os.plan9`. See `plan9.zig` for the target-specific definition.
  pub const syscall_bits = undefined;

  /// Ported from /sys/include/ape/errno.h
  pub const E = enum {

    /// Use `.SUCCESS` when a `std.os.plan9.E` value is expected.
    SUCCESS,

    /// Use `.DOM` when a `std.os.plan9.E` value is expected.
    DOM,

    /// Use `.RANGE` when a `std.os.plan9.E` value is expected.
    RANGE,

    /// Use `.PLAN9` when a `std.os.plan9.E` value is expected.
    PLAN9,

    /// Use `.ACCES` when a `std.os.plan9.E` value is expected.
    ACCES,

    /// Use `.AGAIN` when a `std.os.plan9.E` value is expected.
    AGAIN,

    /// Use `.BADF` when a `std.os.plan9.E` value is expected.
    BADF,

    /// Use `.BUSY` when a `std.os.plan9.E` value is expected.
    BUSY,

    /// Use `.CHILD` when a `std.os.plan9.E` value is expected.
    CHILD,

    /// Use `.DEADLK` when a `std.os.plan9.E` value is expected.
    DEADLK,

    /// Use `.EXIST` when a `std.os.plan9.E` value is expected.
    EXIST,

    /// Use `.FAULT` when a `std.os.plan9.E` value is expected.
    FAULT,

    /// Use `.FBIG` when a `std.os.plan9.E` value is expected.
    FBIG,

    /// Use `.INTR` when a `std.os.plan9.E` value is expected.
    INTR,

    /// Use `.INVAL` when a `std.os.plan9.E` value is expected.
    INVAL,

    /// Use `.IO` when a `std.os.plan9.E` value is expected.
    IO,

    /// Use `.ISDIR` when a `std.os.plan9.E` value is expected.
    ISDIR,

    /// Use `.MFILE` when a `std.os.plan9.E` value is expected.
    MFILE,

    /// Use `.MLINK` when a `std.os.plan9.E` value is expected.
    MLINK,

    /// Use `.NAMETOOLONG` when a `std.os.plan9.E` value is expected.
    NAMETOOLONG,

    /// Use `.NFILE` when a `std.os.plan9.E` value is expected.
    NFILE,

    /// Use `.NODEV` when a `std.os.plan9.E` value is expected.
    NODEV,

    /// Use `.NOENT` when a `std.os.plan9.E` value is expected.
    NOENT,

    /// Use `.NOEXEC` when a `std.os.plan9.E` value is expected.
    NOEXEC,

    /// Use `.NOLCK` when a `std.os.plan9.E` value is expected.
    NOLCK,

    /// Use `.NOMEM` when a `std.os.plan9.E` value is expected.
    NOMEM,

    /// Use `.NOSPC` when a `std.os.plan9.E` value is expected.
    NOSPC,

    /// Use `.NOSYS` when a `std.os.plan9.E` value is expected.
    NOSYS,

    /// Use `.NOTDIR` when a `std.os.plan9.E` value is expected.
    NOTDIR,

    /// Use `.NOTEMPTY` when a `std.os.plan9.E` value is expected.
    NOTEMPTY,

    /// Use `.NOTTY` when a `std.os.plan9.E` value is expected.
    NOTTY,

    /// Use `.NXIO` when a `std.os.plan9.E` value is expected.
    NXIO,

    /// Use `.PERM` when a `std.os.plan9.E` value is expected.
    PERM,

    /// Use `.PIPE` when a `std.os.plan9.E` value is expected.
    PIPE,

    /// Use `.ROFS` when a `std.os.plan9.E` value is expected.
    ROFS,

    /// Use `.SPIPE` when a `std.os.plan9.E` value is expected.
    SPIPE,

    /// Use `.SRCH` when a `std.os.plan9.E` value is expected.
    SRCH,

    /// Use `.XDEV` when a `std.os.plan9.E` value is expected.
    XDEV,

    /// Use `.NOTSOCK` when a `std.os.plan9.E` value is expected.
    NOTSOCK,

    /// Use `.PROTONOSUPPORT` when a `std.os.plan9.E` value is expected.
    PROTONOSUPPORT,

    /// Use `.CONNREFUSED` when a `std.os.plan9.E` value is expected.
    CONNREFUSED,

    /// Use `.AFNOSUPPORT` when a `std.os.plan9.E` value is expected.
    AFNOSUPPORT,

    /// Use `.NOBUFS` when a `std.os.plan9.E` value is expected.
    NOBUFS,

    /// Use `.OPNOTSUPP` when a `std.os.plan9.E` value is expected.
    OPNOTSUPP,

    /// Use `.ADDRINUSE` when a `std.os.plan9.E` value is expected.
    ADDRINUSE,

    /// Use `.DESTADDRREQ` when a `std.os.plan9.E` value is expected.
    DESTADDRREQ,

    /// Use `.MSGSIZE` when a `std.os.plan9.E` value is expected.
    MSGSIZE,

    /// Use `.NOPROTOOPT` when a `std.os.plan9.E` value is expected.
    NOPROTOOPT,

    /// Use `.SOCKTNOSUPPORT` when a `std.os.plan9.E` value is expected.
    SOCKTNOSUPPORT,

    /// Use `.PFNOSUPPORT` when a `std.os.plan9.E` value is expected.
    PFNOSUPPORT,

    /// Use `.ADDRNOTAVAIL` when a `std.os.plan9.E` value is expected.
    ADDRNOTAVAIL,

    /// Use `.NETDOWN` when a `std.os.plan9.E` value is expected.
    NETDOWN,

    /// Use `.NETUNREACH` when a `std.os.plan9.E` value is expected.
    NETUNREACH,

    /// Use `.NETRESET` when a `std.os.plan9.E` value is expected.
    NETRESET,

    /// Use `.CONNABORTED` when a `std.os.plan9.E` value is expected.
    CONNABORTED,

    /// Use `.ISCONN` when a `std.os.plan9.E` value is expected.
    ISCONN,

    /// Use `.NOTCONN` when a `std.os.plan9.E` value is expected.
    NOTCONN,

    /// Use `.SHUTDOWN` when a `std.os.plan9.E` value is expected.
    SHUTDOWN,

    /// Use `.TOOMANYREFS` when a `std.os.plan9.E` value is expected.
    TOOMANYREFS,

    /// Use `.TIMEDOUT` when a `std.os.plan9.E` value is expected.
    TIMEDOUT,

    /// Use `.HOSTDOWN` when a `std.os.plan9.E` value is expected.
    HOSTDOWN,

    /// Use `.HOSTUNREACH` when a `std.os.plan9.E` value is expected.
    HOSTUNREACH,

    /// Use `.GREG` when a `std.os.plan9.E` value is expected.
    GREG,

    /// Use `.CANCELED` when a `std.os.plan9.E` value is expected.
    CANCELED,

    /// Use `.INPROGRESS` when a `std.os.plan9.E` value is expected.
    INPROGRESS,

    /// Use `.DQUOT` when a `std.os.plan9.E` value is expected.
    DQUOT,

    /// Use `.CONNRESET` when a `std.os.plan9.E` value is expected.
    CONNRESET,

    /// Use `.OVERFLOW` when a `std.os.plan9.E` value is expected.
    OVERFLOW,

    /// Use `.LOOP` when a `std.os.plan9.E` value is expected.
    LOOP,

    /// Use `.TXTBSY` when a `std.os.plan9.E` value is expected.
    TXTBSY,
  };

  /// Get the errno from a syscall return value. SUCCESS means no error.
  pub fn errno(r: usize) E { unreachable; }

  /// Use `std.os.plan9.ERRMAX` from `std.os.plan9`. Defined as `128`.
  pub const ERRMAX = 128;

  /// Gets whatever the last errstr was
  pub fn errstr() []const u8 { unreachable; }

  /// Use `std.os.plan9.Plink` from `std.os.plan9`. Defined as `anyopaque`.
  pub const Plink = anyopaque;

  /// The `std.os.plan9.Tos` struct in `std.os.plan9`.
  pub const Tos = struct {

    /// cycle clock frequency if there is one, 0 otherwise
    cyclefreq: u64,

    /// cycles spent in kernel
    kcycles: i64,

    /// cycles spent in process (kernel + user)
    pcycles: i64,

    /// might as well put the pid here
    pid: u32,

    /// Field of `std.os.plan9.Tos` with type `u32`.
    clock: u32,
  };

  /// Use `std.os.plan9.tos` from `std.os.plan9`. See `plan9.zig` for the target-specific definition.
  pub var tos: *Tos = undefined;

  /// Call `std.os.plan9.getpid()`. The result type is `u32`.
  pub fn getpid() u32 { unreachable; }

  /// The `std.os.plan9.SIG` struct in `std.os.plan9`.
  pub const SIG = struct {

    /// hangup
    pub const HUP = 1;

    /// interrupt
    pub const INT = 2;

    /// quit
    pub const QUIT = 3;

    /// illegal instruction (not reset when caught)
    pub const ILL = 4;

    /// used by abort
    pub const ABRT = 5;

    /// floating point exception
    pub const FPE = 6;

    /// kill (cannot be caught or ignored)
    pub const KILL = 7;

    /// segmentation violation
    pub const SEGV = 8;

    /// write on a pipe with no one to read it
    pub const PIPE = 9;

    /// alarm clock
    pub const ALRM = 10;

    /// software termination signal from kill
    pub const TERM = 11;

    /// user defined signal 1
    pub const USR1 = 12;

    /// user defined signal 2
    pub const USR2 = 13;

    /// bus error
    pub const BUS = 14;

    /// child process terminated or stopped
    pub const CHLD = 15;

    /// continue if stopped
    pub const CONT = 16;

    /// stop
    pub const STOP = 17;

    /// interactive stop
    pub const TSTP = 18;

    /// read from ctl tty by member of background
    pub const TTIN = 19;

    /// write to ctl tty by member of background
    pub const TTOU = 20;
  };

  /// Use `std.os.plan9.sigset_t` from `std.os.plan9`. Defined as `c_long`.
  pub const sigset_t = c_long;

  /// Use `std.os.plan9.siginfo_t` from `std.os.plan9`. Defined as `c_long`.
  pub const siginfo_t = c_long;

  /// The `std.os.plan9.Sigaction` struct in `std.os.plan9`.
  pub const Sigaction = struct {

    /// Use `std.os.plan9.Sigaction.handler_fn` from `std.os.plan9.Sigaction`. Defined as `*const fn (i32) callconv(.c) void`.
    pub const handler_fn = *const fn (i32) callconv(.c) void;

    /// Use `std.os.plan9.Sigaction.sigaction_fn` from `std.os.plan9.Sigaction`. Defined as `*const fn (i32, *const siginfo_t, ?*anyopaque) callconv(.c) void`.
    pub const sigaction_fn = *const fn (i32, *const siginfo_t, ?*anyopaque) callconv(.c) void;

    /// Field of `std.os.plan9.Sigaction` with type `sigset_t`.
    mask: sigset_t,

    /// Field of `std.os.plan9.Sigaction` with type `c_int`.
    flags: c_int,
  };

  /// The `std.os.plan9.AT` struct in `std.os.plan9`.
  pub const AT = struct {

    /// Use `std.os.plan9.AT.FDCWD` from `std.os.plan9.AT`. See `plan9.zig` for the target-specific definition.
    pub const FDCWD = undefined;
  };

  /// Call `std.os.plan9.sigemptyset()`. The result type is `sigset_t`.
  pub fn sigemptyset() sigset_t { unreachable; }

  /// Call `std.os.plan9.sigaction(sig: u6, noalias act: ?*const Sigaction, noalias oact: ?*Sigaction)`. The result type is `usize`.
  pub fn sigaction(sig: u6, noalias act: ?*const Sigaction, noalias oact: ?*Sigaction) usize { unreachable; }

  /// The `std.os.plan9.SYS` enum in `std.os.plan9`.
  pub const SYS = enum {

    /// Use `.SYSR1` when a `std.os.plan9.SYS` value is expected.
    SYSR1,

    /// Use `._ERRSTR` when a `std.os.plan9.SYS` value is expected.
    _ERRSTR,

    /// Use `.BIND` when a `std.os.plan9.SYS` value is expected.
    BIND,

    /// Use `.CHDIR` when a `std.os.plan9.SYS` value is expected.
    CHDIR,

    /// Use `.CLOSE` when a `std.os.plan9.SYS` value is expected.
    CLOSE,

    /// Use `.DUP` when a `std.os.plan9.SYS` value is expected.
    DUP,

    /// Use `.ALARM` when a `std.os.plan9.SYS` value is expected.
    ALARM,

    /// Use `.EXEC` when a `std.os.plan9.SYS` value is expected.
    EXEC,

    /// Use `.EXITS` when a `std.os.plan9.SYS` value is expected.
    EXITS,

    /// Use `._FSESSION` when a `std.os.plan9.SYS` value is expected.
    _FSESSION,

    /// Use `.FAUTH` when a `std.os.plan9.SYS` value is expected.
    FAUTH,

    /// Use `._FSTAT` when a `std.os.plan9.SYS` value is expected.
    _FSTAT,

    /// Use `.SEGBRK` when a `std.os.plan9.SYS` value is expected.
    SEGBRK,

    /// Use `._MOUNT` when a `std.os.plan9.SYS` value is expected.
    _MOUNT,

    /// Use `.OPEN` when a `std.os.plan9.SYS` value is expected.
    OPEN,

    /// Use `._READ` when a `std.os.plan9.SYS` value is expected.
    _READ,

    /// Use `.OSEEK` when a `std.os.plan9.SYS` value is expected.
    OSEEK,

    /// Use `.SLEEP` when a `std.os.plan9.SYS` value is expected.
    SLEEP,

    /// Use `._STAT` when a `std.os.plan9.SYS` value is expected.
    _STAT,

    /// Use `.RFORK` when a `std.os.plan9.SYS` value is expected.
    RFORK,

    /// Use `._WRITE` when a `std.os.plan9.SYS` value is expected.
    _WRITE,

    /// Use `.PIPE` when a `std.os.plan9.SYS` value is expected.
    PIPE,

    /// Use `.CREATE` when a `std.os.plan9.SYS` value is expected.
    CREATE,

    /// Use `.FD2PATH` when a `std.os.plan9.SYS` value is expected.
    FD2PATH,

    /// Use `.BRK_` when a `std.os.plan9.SYS` value is expected.
    BRK_,

    /// Use `.REMOVE` when a `std.os.plan9.SYS` value is expected.
    REMOVE,

    /// Use `._WSTAT` when a `std.os.plan9.SYS` value is expected.
    _WSTAT,

    /// Use `._FWSTAT` when a `std.os.plan9.SYS` value is expected.
    _FWSTAT,

    /// Use `.NOTIFY` when a `std.os.plan9.SYS` value is expected.
    NOTIFY,

    /// Use `.NOTED` when a `std.os.plan9.SYS` value is expected.
    NOTED,

    /// Use `.SEGATTACH` when a `std.os.plan9.SYS` value is expected.
    SEGATTACH,

    /// Use `.SEGDETACH` when a `std.os.plan9.SYS` value is expected.
    SEGDETACH,

    /// Use `.SEGFREE` when a `std.os.plan9.SYS` value is expected.
    SEGFREE,

    /// Use `.SEGFLUSH` when a `std.os.plan9.SYS` value is expected.
    SEGFLUSH,

    /// Use `.RENDEZVOUS` when a `std.os.plan9.SYS` value is expected.
    RENDEZVOUS,

    /// Use `.UNMOUNT` when a `std.os.plan9.SYS` value is expected.
    UNMOUNT,

    /// Use `._WAIT` when a `std.os.plan9.SYS` value is expected.
    _WAIT,

    /// Use `.SEMACQUIRE` when a `std.os.plan9.SYS` value is expected.
    SEMACQUIRE,

    /// Use `.SEMRELEASE` when a `std.os.plan9.SYS` value is expected.
    SEMRELEASE,

    /// Use `.SEEK` when a `std.os.plan9.SYS` value is expected.
    SEEK,

    /// Use `.FVERSION` when a `std.os.plan9.SYS` value is expected.
    FVERSION,

    /// Use `.ERRSTR` when a `std.os.plan9.SYS` value is expected.
    ERRSTR,

    /// Use `.STAT` when a `std.os.plan9.SYS` value is expected.
    STAT,

    /// Use `.FSTAT` when a `std.os.plan9.SYS` value is expected.
    FSTAT,

    /// Use `.WSTAT` when a `std.os.plan9.SYS` value is expected.
    WSTAT,

    /// Use `.FWSTAT` when a `std.os.plan9.SYS` value is expected.
    FWSTAT,

    /// Use `.MOUNT` when a `std.os.plan9.SYS` value is expected.
    MOUNT,

    /// Use `.AWAIT` when a `std.os.plan9.SYS` value is expected.
    AWAIT,

    /// Use `.PREAD` when a `std.os.plan9.SYS` value is expected.
    PREAD,

    /// Use `.PWRITE` when a `std.os.plan9.SYS` value is expected.
    PWRITE,

    /// Use `.TSEMACQUIRE` when a `std.os.plan9.SYS` value is expected.
    TSEMACQUIRE,

    /// Use `._NSEC` when a `std.os.plan9.SYS` value is expected.
    _NSEC,
  };

  /// Call `std.os.plan9.write(fd: i32, buf: [*]const u8, count: usize)`. The result type is `usize`.
  pub fn write(fd: i32, buf: [*]const u8, count: usize) usize { unreachable; }

  /// Call `std.os.plan9.pwrite(fd: i32, buf: [*]const u8, count: usize, offset: isize)`. The result type is `usize`.
  pub fn pwrite(fd: i32, buf: [*]const u8, count: usize, offset: isize) usize { unreachable; }

  /// Call `std.os.plan9.read(fd: i32, buf: [*]const u8, count: usize)`. The result type is `usize`.
  pub fn read(fd: i32, buf: [*]const u8, count: usize) usize { unreachable; }

  /// Call `std.os.plan9.pread(fd: i32, buf: [*]const u8, count: usize, offset: isize)`. The result type is `usize`.
  pub fn pread(fd: i32, buf: [*]const u8, count: usize, offset: isize) usize { unreachable; }

  /// Call `std.os.plan9.open(path: [*:0]const u8, flags: u32)`. The result type is `usize`.
  pub fn open(path: [*:0]const u8, flags: u32) usize { unreachable; }

  /// Call `std.os.plan9.openat(dirfd: i32, path: [*:0]const u8, flags: u32, _: mode_t)`. The result type is `usize`.
  pub fn openat(dirfd: i32, path: [*:0]const u8, flags: u32, _: mode_t) usize { unreachable; }

  /// Call `std.os.plan9.fd2path(fd: i32, buf: [*]u8, nbuf: usize)`. The result type is `usize`.
  pub fn fd2path(fd: i32, buf: [*]u8, nbuf: usize) usize { unreachable; }

  /// Call `std.os.plan9.create(path: [*:0]const u8, omode: mode_t, perms: usize)`. The result type is `usize`.
  pub fn create(path: [*:0]const u8, omode: mode_t, perms: usize) usize { unreachable; }

  /// Call `std.os.plan9.exit(status: u8)`. The result type is `noreturn`.
  pub fn exit(status: u8) noreturn { unreachable; }

  /// Call `std.os.plan9.exits(status: ?[*:0]const u8)`. The result type is `noreturn`.
  pub fn exits(status: ?[*:0]const u8) noreturn { unreachable; }

  /// Call `std.os.plan9.close(fd: i32)`. The result type is `usize`.
  pub fn close(fd: i32) usize { unreachable; }

  /// Use `std.os.plan9.mode_t` from `std.os.plan9`. Defined as `i32`.
  pub const mode_t = i32;

  /// The `std.os.plan9.AccessMode` enum in `std.os.plan9`.
  pub const AccessMode = enum {

    /// Use `.RDONLY` when a `std.os.plan9.AccessMode` value is expected.
    RDONLY,

    /// Use `.WRONLY` when a `std.os.plan9.AccessMode` value is expected.
    WRONLY,

    /// Use `.RDWR` when a `std.os.plan9.AccessMode` value is expected.
    RDWR,

    /// Use `.EXEC` when a `std.os.plan9.AccessMode` value is expected.
    EXEC,
  };

  /// The `std.os.plan9.O` struct in `std.os.plan9`.
  pub const O = struct {

    /// Field of `std.os.plan9.O` with type `AccessMode`.
    access: AccessMode,

    /// Field of `std.os.plan9.O` with type `u2`. Defaults to `0`.
    _2: u2,

    /// Field of `std.os.plan9.O` with type `bool`. Defaults to `false`.
    TRUNC: bool,

    /// Field of `std.os.plan9.O` with type `bool`. Defaults to `false`.
    CEXEC: bool,

    /// Field of `std.os.plan9.O` with type `bool`. Defaults to `false`.
    RCLOSE: bool,

    /// Field of `std.os.plan9.O` with type `u5`. Defaults to `0`.
    _7: u5,

    /// Field of `std.os.plan9.O` with type `bool`. Defaults to `false`.
    EXCL: bool,

    /// Field of `std.os.plan9.O` with type `u19`. Defaults to `0`.
    _: u19,
  };

  /// The `std.os.plan9.ExecData` struct in `std.os.plan9`.
  pub const ExecData = struct {
  };

  /// Brk sets the system's idea of the lowest bss location not
  /// used by the program (called the break) to addr rounded up to
  /// the next multiple of 8 bytes.  Locations not less than addr
  /// and below the stack pointer may cause a memory violation if
  /// accessed. -9front brk(2)
  pub fn brk_(addr: usize) i32 { unreachable; }

  /// Call `std.os.plan9.sbrk(n: usize)`. The result type is `usize`.
  pub fn sbrk(n: usize) usize { unreachable; }
};
