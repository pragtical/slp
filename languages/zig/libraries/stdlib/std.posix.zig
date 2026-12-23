const std = @import("std");

/// POSIX API layer.
///
/// This is more cross platform than using OS-specific APIs, however, it is
/// lower-level and less portable than other namespaces such as `std.Io` and
/// `std.process`.
///
/// These APIs are generally lowered to libc function calls if and only if libc
/// is linked. Most operating systems other than Windows, Linux, and WASI
/// require always linking libc because they use it as the stable syscall ABI.
pub const posix = struct {

  /// A libc-compatible API layer.
  pub const system = undefined;

  /// Use `std.posix.AF` from `std.posix`. Defined as `system.AF`.
  pub const AF = system.AF;

  /// Use `std.posix.AF_SUN` from `std.posix`. Defined as `system.AF_SUN`.
  pub const AF_SUN = system.AF_SUN;

  /// Use `std.posix.AI` from `std.posix`. Defined as `system.AI`.
  pub const AI = system.AI;

  /// Use `std.posix.ARCH` from `std.posix`. Defined as `system.ARCH`.
  pub const ARCH = system.ARCH;

  /// Use `std.posix.AT` from `std.posix`. Defined as `system.AT`.
  pub const AT = system.AT;

  /// Use `std.posix.AT_SUN` from `std.posix`. Defined as `system.AT_SUN`.
  pub const AT_SUN = system.AT_SUN;

  /// Use `std.posix.CLOCK` from `std.posix`. Defined as `system.CLOCK`.
  pub const CLOCK = system.CLOCK;

  /// Use `std.posix.CPU_COUNT` from `std.posix`. Defined as `system.CPU_COUNT`.
  pub const CPU_COUNT = system.CPU_COUNT;

  /// Use `std.posix.CTL` from `std.posix`. Defined as `system.CTL`.
  pub const CTL = system.CTL;

  /// Use `std.posix.DT` from `std.posix`. Defined as `system.DT`.
  pub const DT = system.DT;

  /// Use `std.posix.E` from `std.posix`. Defined as `system.E`.
  pub const E = system.E;

  /// Use `std.posix.Elf_Symndx` from `std.posix`. Defined as `system.Elf_Symndx`.
  pub const Elf_Symndx = system.Elf_Symndx;

  /// Use `std.posix.F` from `std.posix`. Defined as `system.F`.
  pub const F = system.F;

  /// Use `std.posix.FD_CLOEXEC` from `std.posix`. Defined as `system.FD_CLOEXEC`.
  pub const FD_CLOEXEC = system.FD_CLOEXEC;

  /// Use `std.posix.Flock` from `std.posix`. Defined as `system.Flock`.
  pub const Flock = system.Flock;

  /// Use `std.posix.HOST_NAME_MAX` from `std.posix`. Defined as `system.HOST_NAME_MAX`.
  pub const HOST_NAME_MAX = system.HOST_NAME_MAX;

  /// Use `std.posix.HW` from `std.posix`. Defined as `system.HW`.
  pub const HW = system.HW;

  /// Use `std.posix.IFNAMESIZE` from `std.posix`. Defined as `system.IFNAMESIZE`.
  pub const IFNAMESIZE = system.IFNAMESIZE;

  /// Use `std.posix.IOV_MAX` from `std.posix`. Defined as `system.IOV_MAX`.
  pub const IOV_MAX = system.IOV_MAX;

  /// Use `std.posix.IP` from `std.posix`. Defined as `system.IP`.
  pub const IP = system.IP;

  /// Use `std.posix.IPV6` from `std.posix`. Defined as `system.IPV6`.
  pub const IPV6 = system.IPV6;

  /// Use `std.posix.IPPROTO` from `std.posix`. Defined as `system.IPPROTO`.
  pub const IPPROTO = system.IPPROTO;

  /// Use `std.posix.IPTOS` from `std.posix`. Defined as `system.IPTOS`.
  pub const IPTOS = system.IPTOS;

  /// Use `std.posix.KERN` from `std.posix`. Defined as `system.KERN`.
  pub const KERN = system.KERN;

  /// Use `std.posix.Kevent` from `std.posix`. Defined as `system.Kevent`.
  pub const Kevent = system.Kevent;

  /// Use `std.posix.MADV` from `std.posix`. Defined as `system.MADV`.
  pub const MADV = system.MADV;

  /// Use `std.posix.MAP` from `std.posix`. Defined as `system.MAP`.
  pub const MAP = system.MAP;

  /// Use `std.posix.MAX_ADDR_LEN` from `std.posix`. Defined as `system.MAX_ADDR_LEN`.
  pub const MAX_ADDR_LEN = system.MAX_ADDR_LEN;

  /// Use `std.posix.MCL` from `std.posix`. Defined as `system.MCL`.
  pub const MCL = system.MCL;

  /// Use `std.posix.MFD` from `std.posix`. Defined as `system.MFD`.
  pub const MFD = system.MFD;

  /// Use `std.posix.MLOCK` from `std.posix`. Defined as `system.MLOCK`.
  pub const MLOCK = system.MLOCK;

  /// Use `std.posix.MREMAP` from `std.posix`. Defined as `system.MREMAP`.
  pub const MREMAP = system.MREMAP;

  /// Use `std.posix.MSF` from `std.posix`. Defined as `system.MSF`.
  pub const MSF = system.MSF;

  /// Use `std.posix.MSG` from `std.posix`. Defined as `system.MSG`.
  pub const MSG = system.MSG;

  /// Use `std.posix.NAME_MAX` from `std.posix`. Defined as `system.NAME_MAX`.
  pub const NAME_MAX = system.NAME_MAX;

  /// Use `std.posix.NSIG` from `std.posix`. Defined as `system.NSIG`.
  pub const NSIG = system.NSIG;

  /// Use `std.posix.O` from `std.posix`. Defined as `system.O`.
  pub const O = system.O;

  /// Use `std.posix.PATH_MAX` from `std.posix`. Defined as `system.PATH_MAX`.
  pub const PATH_MAX = system.PATH_MAX;

  /// Use `std.posix.POLL` from `std.posix`. Defined as `system.POLL`.
  pub const POLL = system.POLL;

  /// Use `std.posix.POSIX_FADV` from `std.posix`. Defined as `system.POSIX_FADV`.
  pub const POSIX_FADV = system.POSIX_FADV;

  /// Use `std.posix.PR` from `std.posix`. Defined as `system.PR`.
  pub const PR = system.PR;

  /// Use `std.posix.PROT` from `std.posix`. Defined as `system.PROT`.
  pub const PROT = system.PROT;

  /// Use `std.posix.RLIM` from `std.posix`. Defined as `system.RLIM`.
  pub const RLIM = system.RLIM;

  /// Use `std.posix.S` from `std.posix`. Defined as `system.S`.
  pub const S = system.S;

  /// Use `std.posix.SA` from `std.posix`. Defined as `system.SA`.
  pub const SA = system.SA;

  /// Use `std.posix.SC` from `std.posix`. Defined as `system.SC`.
  pub const SC = system.SC;

  /// Use `std.posix.SCM` from `std.posix`. Defined as `system.SCM`.
  pub const SCM = system.SCM;

  /// Use `std.posix.SEEK` from `std.posix`. Defined as `system.SEEK`.
  pub const SEEK = system.SEEK;

  /// Use `std.posix.SHUT` from `std.posix`. Defined as `system.SHUT`.
  pub const SHUT = system.SHUT;

  /// Use `std.posix.SIG` from `std.posix`. Defined as `system.SIG`.
  pub const SIG = system.SIG;

  /// Use `std.posix.SIOCGIFINDEX` from `std.posix`. Defined as `system.SIOCGIFINDEX`.
  pub const SIOCGIFINDEX = system.SIOCGIFINDEX;

  /// Use `std.posix.SO` from `std.posix`. Defined as `system.SO`.
  pub const SO = system.SO;

  /// Use `std.posix.SOCK` from `std.posix`. Defined as `system.SOCK`.
  pub const SOCK = system.SOCK;

  /// Use `std.posix.SOL` from `std.posix`. Defined as `system.SOL`.
  pub const SOL = system.SOL;

  /// Use `std.posix.IFF` from `std.posix`. Defined as `system.IFF`.
  pub const IFF = system.IFF;

  /// Use `std.posix.STDERR_FILENO` from `std.posix`. Defined as `system.STDERR_FILENO`.
  pub const STDERR_FILENO = system.STDERR_FILENO;

  /// Use `std.posix.STDIN_FILENO` from `std.posix`. Defined as `system.STDIN_FILENO`.
  pub const STDIN_FILENO = system.STDIN_FILENO;

  /// Use `std.posix.STDOUT_FILENO` from `std.posix`. Defined as `system.STDOUT_FILENO`.
  pub const STDOUT_FILENO = system.STDOUT_FILENO;

  /// Use `std.posix.SYS` from `std.posix`. Defined as `system.SYS`.
  pub const SYS = system.SYS;

  /// Use `std.posix.Sigaction` from `std.posix`. Defined as `system.Sigaction`.
  pub const Sigaction = system.Sigaction;

  /// Windows has no concept of `stat`.
  ///
  /// On Linux, the `stat` bits/wrappers are removed due to having to maintain
  /// the different varying stat structs per target and libc, leading to runtime
  /// errors. Users targeting Linux should add a comptime check and use statx,
  /// similar to how `Io.File.stat` does.
  pub const Stat = undefined;

  /// Use `std.posix.T` from `std.posix`. Defined as `system.T`.
  pub const T = system.T;

  /// Use `std.posix.TCP` from `std.posix`. Defined as `system.TCP`.
  pub const TCP = system.TCP;

  /// Use `std.posix.VDSO` from `std.posix`. Defined as `system.VDSO`.
  pub const VDSO = system.VDSO;

  /// Use `std.posix.W` from `std.posix`. Defined as `system.W`.
  pub const W = system.W;

  /// Use `std.posix._SC` from `std.posix`. Defined as `system._SC`.
  pub const _SC = system._SC;

  /// Use `std.posix.addrinfo` from `std.posix`. Defined as `system.addrinfo`.
  pub const addrinfo = system.addrinfo;

  /// Use `std.posix.blkcnt_t` from `std.posix`. Defined as `system.blkcnt_t`.
  pub const blkcnt_t = system.blkcnt_t;

  /// Use `std.posix.blksize_t` from `std.posix`. Defined as `system.blksize_t`.
  pub const blksize_t = system.blksize_t;

  /// Use `std.posix.clock_t` from `std.posix`. Defined as `system.clock_t`.
  pub const clock_t = system.clock_t;

  /// Use `std.posix.clockid_t` from `std.posix`. Defined as `system.clockid_t`.
  pub const clockid_t = system.clockid_t;

  /// Use `std.posix.cmsghdr` from `std.posix`. Defined as `system.cmsghdr`.
  pub const cmsghdr = system.cmsghdr;

  /// Use `std.posix.cmsg_align` from `std.posix`. Defined as `system.cmsg_align`.
  pub const cmsg_align = system.cmsg_align;

  /// Use `std.posix.timerfd_clockid_t` from `std.posix`. Defined as `system.timerfd_clockid_t`.
  pub const timerfd_clockid_t = system.timerfd_clockid_t;

  /// Use `std.posix.cpu_set_t` from `std.posix`. Defined as `system.cpu_set_t`.
  pub const cpu_set_t = system.cpu_set_t;

  /// Use `std.posix.dev_t` from `std.posix`. Defined as `system.dev_t`.
  pub const dev_t = system.dev_t;

  /// Use `std.posix.dl_phdr_info` from `std.posix`. Defined as `system.dl_phdr_info`.
  pub const dl_phdr_info = system.dl_phdr_info;

  /// Use `std.posix.fd_t` from `std.posix`. Defined as `system.fd_t`.
  pub const fd_t = system.fd_t;

  /// Use `std.posix.file_obj` from `std.posix`. Defined as `system.file_obj`.
  pub const file_obj = system.file_obj;

  /// Use `std.posix.gid_t` from `std.posix`. Defined as `system.gid_t`.
  pub const gid_t = system.gid_t;

  /// Use `std.posix.ifreq` from `std.posix`. Defined as `system.ifreq`.
  pub const ifreq = system.ifreq;

  /// Use `std.posix.in_pktinfo` from `std.posix`. Defined as `system.in_pktinfo`.
  pub const in_pktinfo = system.in_pktinfo;

  /// Use `std.posix.in6_pktinfo` from `std.posix`. Defined as `system.in6_pktinfo`.
  pub const in6_pktinfo = system.in6_pktinfo;

  /// Use `std.posix.ino_t` from `std.posix`. Defined as `system.ino_t`.
  pub const ino_t = system.ino_t;

  /// Use `std.posix.linger` from `std.posix`. Defined as `system.linger`.
  pub const linger = system.linger;

  /// Use `std.posix.mode_t` from `std.posix`. Defined as `system.mode_t`.
  pub const mode_t = system.mode_t;

  /// Use `std.posix.msghdr` from `std.posix`. Defined as `system.msghdr`.
  pub const msghdr = system.msghdr;

  /// Use `std.posix.msghdr_const` from `std.posix`. Defined as `system.msghdr_const`.
  pub const msghdr_const = system.msghdr_const;

  /// Use `std.posix.nfds_t` from `std.posix`. Defined as `system.nfds_t`.
  pub const nfds_t = system.nfds_t;

  /// Use `std.posix.nlink_t` from `std.posix`. Defined as `system.nlink_t`.
  pub const nlink_t = system.nlink_t;

  /// Use `std.posix.off_t` from `std.posix`. Defined as `system.off_t`.
  pub const off_t = system.off_t;

  /// Use `std.posix.pid_t` from `std.posix`. Defined as `system.pid_t`.
  pub const pid_t = system.pid_t;

  /// Use `std.posix.pollfd` from `std.posix`. Defined as `system.pollfd`.
  pub const pollfd = system.pollfd;

  /// Use `std.posix.port_event` from `std.posix`. Defined as `system.port_event`.
  pub const port_event = system.port_event;

  /// Use `std.posix.port_notify` from `std.posix`. Defined as `system.port_notify`.
  pub const port_notify = system.port_notify;

  /// Use `std.posix.port_t` from `std.posix`. Defined as `system.port_t`.
  pub const port_t = system.port_t;

  /// Use `std.posix.rlim_t` from `std.posix`. Defined as `system.rlim_t`.
  pub const rlim_t = system.rlim_t;

  /// Use `std.posix.rlimit` from `std.posix`. Defined as `system.rlimit`.
  pub const rlimit = system.rlimit;

  /// Use `std.posix.rlimit_resource` from `std.posix`. Defined as `system.rlimit_resource`.
  pub const rlimit_resource = system.rlimit_resource;

  /// Use `std.posix.rusage` from `std.posix`. Defined as `system.rusage`.
  pub const rusage = system.rusage;

  /// Use `std.posix.sa_family_t` from `std.posix`. Defined as `system.sa_family_t`.
  pub const sa_family_t = system.sa_family_t;

  /// Use `std.posix.siginfo_t` from `std.posix`. Defined as `system.siginfo_t`.
  pub const siginfo_t = system.siginfo_t;

  /// Use `std.posix.sigset_t` from `std.posix`. Defined as `system.sigset_t`.
  pub const sigset_t = system.sigset_t;

  /// Use `std.posix.sigrtmin` from `std.posix`. Defined as `system.sigrtmin`.
  pub const sigrtmin = system.sigrtmin;

  /// Use `std.posix.sigrtmax` from `std.posix`. Defined as `system.sigrtmax`.
  pub const sigrtmax = system.sigrtmax;

  /// Use `std.posix.sockaddr` from `std.posix`. Defined as `system.sockaddr`.
  pub const sockaddr = system.sockaddr;

  /// Use `std.posix.socklen_t` from `std.posix`. Defined as `system.socklen_t`.
  pub const socklen_t = system.socklen_t;

  /// Use `std.posix.stack_t` from `std.posix`. Defined as `system.stack_t`.
  pub const stack_t = system.stack_t;

  /// Use `std.posix.time_t` from `std.posix`. Defined as `system.time_t`.
  pub const time_t = system.time_t;

  /// Use `std.posix.timespec` from `std.posix`. Defined as `system.timespec`.
  pub const timespec = system.timespec;

  /// Use `std.posix.timestamp_t` from `std.posix`. Defined as `system.timestamp_t`.
  pub const timestamp_t = system.timestamp_t;

  /// Use `std.posix.timeval` from `std.posix`. Defined as `system.timeval`.
  pub const timeval = system.timeval;

  /// Use `std.posix.timezone` from `std.posix`. Defined as `system.timezone`.
  pub const timezone = system.timezone;

  /// Use `std.posix.UTIME` from `std.posix`. Defined as `system.UTIME`.
  pub const UTIME = system.UTIME;

  /// Use `std.posix.uid_t` from `std.posix`. Defined as `system.uid_t`.
  pub const uid_t = system.uid_t;

  /// Use `std.posix.user_desc` from `std.posix`. Defined as `system.user_desc`.
  pub const user_desc = system.user_desc;

  /// Use `std.posix.utsname` from `std.posix`. Defined as `system.utsname`.
  pub const utsname = system.utsname;

  /// Use `std.posix.termios` from `std.posix`. Defined as `system.termios`.
  pub const termios = system.termios;

  /// Use `std.posix.CSIZE` from `std.posix`. Defined as `system.CSIZE`.
  pub const CSIZE = system.CSIZE;

  /// Use `std.posix.NCCS` from `std.posix`. Defined as `system.NCCS`.
  pub const NCCS = system.NCCS;

  /// Use `std.posix.cc_t` from `std.posix`. Defined as `system.cc_t`.
  pub const cc_t = system.cc_t;

  /// Use `std.posix.V` from `std.posix`. Defined as `system.V`.
  pub const V = system.V;

  /// Use `std.posix.speed_t` from `std.posix`. Defined as `system.speed_t`.
  pub const speed_t = system.speed_t;

  /// Use `std.posix.tc_iflag_t` from `std.posix`. Defined as `system.tc_iflag_t`.
  pub const tc_iflag_t = system.tc_iflag_t;

  /// Use `std.posix.tc_oflag_t` from `std.posix`. Defined as `system.tc_oflag_t`.
  pub const tc_oflag_t = system.tc_oflag_t;

  /// Use `std.posix.tc_cflag_t` from `std.posix`. Defined as `system.tc_cflag_t`.
  pub const tc_cflag_t = system.tc_cflag_t;

  /// Use `std.posix.tc_lflag_t` from `std.posix`. Defined as `system.tc_lflag_t`.
  pub const tc_lflag_t = system.tc_lflag_t;

  /// Use `std.posix.F_OK` from `std.posix`. Defined as `system.F_OK`.
  pub const F_OK = system.F_OK;

  /// Use `std.posix.R_OK` from `std.posix`. Defined as `system.R_OK`.
  pub const R_OK = system.R_OK;

  /// Use `std.posix.W_OK` from `std.posix`. Defined as `system.W_OK`.
  pub const W_OK = system.W_OK;

  /// Use `std.posix.X_OK` from `std.posix`. Defined as `system.X_OK`.
  pub const X_OK = system.X_OK;

  /// The `std.posix.iovec` struct in `std.posix`.
  pub const iovec = struct {

    /// Field of `std.posix.iovec` with type `[*]u8`.
    base: [*]u8,

    /// Field of `std.posix.iovec` with type `usize`.
    len: usize,
  };

  /// The `std.posix.iovec_const` struct in `std.posix`.
  pub const iovec_const = struct {

    /// Field of `std.posix.iovec_const` with type `[*]const u8`.
    base: [*]const u8,

    /// Field of `std.posix.iovec_const` with type `usize`.
    len: usize,
  };

  /// Use `std.posix.ACCMODE` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const ACCMODE = undefined;

  /// The `std.posix.TCSA` enum in `std.posix`.
  pub const TCSA = enum {

    /// Use `.NOW` when a `std.posix.TCSA` value is expected.
    NOW,

    /// Use `.DRAIN` when a `std.posix.TCSA` value is expected.
    DRAIN,

    /// Use `.FLUSH` when a `std.posix.TCSA` value is expected.
    FLUSH,
  };

  /// The `std.posix.winsize` struct in `std.posix`.
  pub const winsize = struct {

    /// Field of `std.posix.winsize` with type `u16`.
    row: u16,

    /// Field of `std.posix.winsize` with type `u16`.
    col: u16,

    /// Field of `std.posix.winsize` with type `u16`.
    xpixel: u16,

    /// Field of `std.posix.winsize` with type `u16`.
    ypixel: u16,
  };

  /// The `std.posix.LOCK` struct in `std.posix`.
  pub const LOCK = struct {

    /// Use `std.posix.LOCK.SH` from `std.posix.LOCK`. Defined as `1`.
    pub const SH = 1;

    /// Use `std.posix.LOCK.EX` from `std.posix.LOCK`. Defined as `2`.
    pub const EX = 2;

    /// Use `std.posix.LOCK.NB` from `std.posix.LOCK`. Defined as `4`.
    pub const NB = 4;

    /// Use `std.posix.LOCK.UN` from `std.posix.LOCK`. Defined as `8`.
    pub const UN = 8;
  };

  /// The `std.posix.LOG` struct in `std.posix`.
  pub const LOG = struct {

    /// system is unusable
    pub const EMERG = 0;

    /// action must be taken immediately
    pub const ALERT = 1;

    /// critical conditions
    pub const CRIT = 2;

    /// error conditions
    pub const ERR = 3;

    /// warning conditions
    pub const WARNING = 4;

    /// normal but significant condition
    pub const NOTICE = 5;

    /// informational
    pub const INFO = 6;

    /// debug-level messages
    pub const DEBUG = 7;
  };

  /// Use `std.posix.socket_t` from `std.posix`. Defined as `fd_t`.
  pub const socket_t = fd_t;

  /// Obtains errno from the return value of a system function call.
  ///
  /// For some systems this will obtain the value directly from the syscall return value;
  /// for others it will use a thread-local errno variable. Therefore, this
  /// function only returns a well-defined value when it is called directly after
  /// the system function call whose errno value is intended to be observed.
  pub const errno = system.errno;

  /// Use `std.posix.RebootError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const RebootError = undefined;

  /// Use `std.posix.RebootCommand` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const RebootCommand = undefined;

  /// Call `std.posix.reboot(cmd: RebootCommand)`. The result type is `RebootError!void`.
  pub fn reboot(cmd: RebootCommand) RebootError!void { unreachable; }

  /// Use `std.posix.RaiseError` from `std.posix`. Defined as `UnexpectedError`.
  pub const RaiseError = UnexpectedError;

  /// Call `std.posix.raise(sig: SIG)`. The result type is `RaiseError!void`.
  pub fn raise(sig: SIG) RaiseError!void { unreachable; }

  /// Use `std.posix.KillError` from `std.posix`. Defined as `error{ ProcessNotFound, PermissionDenied } || UnexpectedError`.
  pub const KillError = error{ ProcessNotFound, PermissionDenied } || UnexpectedError;

  /// Call `std.posix.kill(pid: pid_t, sig: SIG)`. The result type is `KillError!void`.
  pub fn kill(pid: pid_t, sig: SIG) KillError!void { unreachable; }

  /// Use `std.posix.ReadError` from `std.posix`. Defined as `std.Io.File.Reader.Error`.
  pub const ReadError = std.Io.File.Reader.Error;

  /// Returns the number of bytes that were read, which can be less than
  /// buf.len. If 0 bytes were read, that means EOF.
  /// If `fd` is opened in non blocking mode, the function will return error.WouldBlock
  /// when EAGAIN is received.
  ///
  /// Linux has a limit on how many bytes may be transferred in one `read` call, which is `0x7ffff000`
  /// on both 64-bit and 32-bit systems. This is due to using a signed C int as the return value, as
  /// well as stuffing the errno codes into the last `4096` values. This is noted on the `read` man page.
  /// The limit on Darwin is `0x7fffffff`, trying to read more than that returns EINVAL.
  /// The corresponding POSIX limit is `maxInt(isize)`.
  pub fn read(fd: fd_t, buf: []u8) ReadError!usize { unreachable; }

  /// Use `std.posix.OpenError` from `std.posix`. Defined as `std.Io.File.OpenError || error{WouldBlock}`.
  pub const OpenError = std.Io.File.OpenError || error{WouldBlock};

  /// Open and possibly create a file. Keeps trying if it gets interrupted.
  /// `file_path` is relative to the open directory handle `dir_fd`.
  /// On Windows, `file_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `file_path` should be encoded as valid UTF-8.
  /// On other platforms, `file_path` is an opaque sequence of bytes with no particular encoding.
  /// See also `openatZ`.
  pub fn openat(dir_fd: fd_t, file_path: []const u8, flags: O, mode: mode_t) OpenError!fd_t { unreachable; }

  /// Open and possibly create a file. Keeps trying if it gets interrupted.
  /// `file_path` is relative to the open directory handle `dir_fd`.
  /// On Windows, `file_path` should be encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On WASI, `file_path` should be encoded as valid UTF-8.
  /// On other platforms, `file_path` is an opaque sequence of bytes with no particular encoding.
  /// See also `openat`.
  pub fn openatZ(dir_fd: fd_t, file_path: [*:0]const u8, flags: O, mode: mode_t) OpenError!fd_t { unreachable; }

  /// Call `std.posix.getppid()`. The result type is `pid_t`.
  pub fn getppid() pid_t { unreachable; }

  /// Use `std.posix.GetSockNameError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const GetSockNameError = undefined;

  /// Call `std.posix.getpeername(sock: socket_t, addr: *sockaddr, addrlen: *socklen_t)`. The result type is `GetSockNameError!void`.
  pub fn getpeername(sock: socket_t, addr: *sockaddr, addrlen: *socklen_t) GetSockNameError!void { unreachable; }

  /// Use `std.posix.FanotifyInitError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const FanotifyInitError = undefined;

  /// Call `std.posix.fanotify_init(flags: std.os.linux.fanotify.InitFlags, event_f_flags: u32)`. The result type is `FanotifyInitError!i32`.
  pub fn fanotify_init(flags: std.os.linux.fanotify.InitFlags, event_f_flags: u32) FanotifyInitError!i32 { unreachable; }

  /// Use `std.posix.FanotifyMarkError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const FanotifyMarkError = undefined;

  /// Call `std.posix.fanotify_mark(fanotify_fd: fd_t, flags: std.os.linux.fanotify.MarkFlags, mask: std.os.linux.fanotify.MarkMask, dirfd: fd_t, pathname: ?[]const u8)`. The result type is `FanotifyMarkError!void`.
  pub fn fanotify_mark(fanotify_fd: fd_t, flags: std.os.linux.fanotify.MarkFlags, mask: std.os.linux.fanotify.MarkMask, dirfd: fd_t, pathname: ?[]const u8) FanotifyMarkError!void { unreachable; }

  /// Call `std.posix.fanotify_markZ(fanotify_fd: fd_t, flags: std.os.linux.fanotify.MarkFlags, mask: std.os.linux.fanotify.MarkMask, dirfd: fd_t, pathname: ?[*:0]const u8)`. The result type is `FanotifyMarkError!void`.
  pub fn fanotify_markZ(fanotify_fd: fd_t, flags: std.os.linux.fanotify.MarkFlags, mask: std.os.linux.fanotify.MarkMask, dirfd: fd_t, pathname: ?[*:0]const u8) FanotifyMarkError!void { unreachable; }

  /// Use `std.posix.MMapError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const MMapError = undefined;

  /// Map files or devices into memory.
  /// `length` does not need to be aligned.
  /// Use of a mapped region can result in these signals:
  /// * SIGSEGV - Attempted write into a region mapped as read-only.
  /// * SIGBUS - Attempted  access to a portion of the buffer that does not correspond to the file
  pub fn mmap(ptr: ?[*]align(page_size_min) u8, length: usize, prot: PROT, flags: MAP, fd: fd_t, offset: u64) MMapError![]align(page_size_min) u8 { unreachable; }

  /// Deletes the mappings for the specified address range, causing
  /// further references to addresses within the range to generate invalid memory references.
  /// Note that while POSIX allows unmapping a region in the middle of an existing mapping,
  /// Zig's munmap function does not, for two reasons:
  /// * It violates the Zig principle that resource deallocation must succeed.
  /// * The Windows function, NtFreeVirtualMemory, has this restriction.
  pub fn munmap(memory: []align(page_size_min) const u8) void { unreachable; }

  /// Use `std.posix.MRemapError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const MRemapError = undefined;

  /// Call `std.posix.mremap(old_address: ?[*]align(page_size_min) u8, old_len: usize, new_len: usize, flags: system.MREMAP, new_address: ?[*]align(page_size_min) u8)`. The result type is `MRemapError![]align(page_size_min) u8`.
  pub fn mremap(old_address: ?[*]align(page_size_min) u8, old_len: usize, new_len: usize, flags: system.MREMAP, new_address: ?[*]align(page_size_min) u8) MRemapError![]align(page_size_min) u8 { unreachable; }

  /// Use `std.posix.MSyncError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const MSyncError = undefined;

  /// Call `std.posix.msync(memory: []align(page_size_min) u8, flags: i32)`. The result type is `MSyncError!void`.
  pub fn msync(memory: []align(page_size_min) u8, flags: i32) MSyncError!void { unreachable; }

  /// Use `std.posix.SysCtlError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const SysCtlError = undefined;

  /// Call `std.posix.sysctl(name: []const c_int, oldp: ?*anyopaque, oldlenp: ?*usize, newp: ?*anyopaque, newlen: usize)`. The result type is `SysCtlError!void`.
  pub fn sysctl(name: []const c_int, oldp: ?*anyopaque, oldlenp: ?*usize, newp: ?*anyopaque, newlen: usize) SysCtlError!void { unreachable; }

  /// Call `std.posix.getSelfPhdrs()`. The result type is `[]std.elf.ElfN.Phdr`.
  pub fn getSelfPhdrs() []std.elf.ElfN.Phdr { unreachable; }

  /// Call `std.posix.dl_iterate_phdr(context: anytype, comptime Error: type, comptime callback: fn (info: *dl_phdr_info, size: usize, context: @TypeOf(context)) Error!void)`. The result type is `Error!void`.
  pub fn dl_iterate_phdr(context: anytype, comptime Error: type, comptime callback: fn (info: *dl_phdr_info, size: usize, context: @TypeOf(context)) Error!void) Error!void { unreachable; }

  /// Use `std.posix.SchedGetAffinityError` from `std.posix`. Defined as `error{PermissionDenied} || UnexpectedError`.
  pub const SchedGetAffinityError = error{PermissionDenied} || UnexpectedError;

  /// Call `std.posix.sched_getaffinity(pid: pid_t)`. The result type is `SchedGetAffinityError!cpu_set_t`.
  pub fn sched_getaffinity(pid: pid_t) SchedGetAffinityError!cpu_set_t { unreachable; }

  /// Use `std.posix.SigaltstackError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const SigaltstackError = undefined;

  /// Call `std.posix.sigaltstack(ss: ?*const stack_t, old_ss: ?*stack_t)`. The result type is `SigaltstackError!void`.
  pub fn sigaltstack(ss: ?*const stack_t, old_ss: ?*stack_t) SigaltstackError!void { unreachable; }

  /// Return a filled sigset_t.
  pub fn sigfillset() sigset_t { unreachable; }

  /// Return an empty sigset_t.
  pub fn sigemptyset() sigset_t { unreachable; }

  /// Call `std.posix.sigaddset(set: *sigset_t, sig: SIG)`. The result type is `void`.
  pub fn sigaddset(set: *sigset_t, sig: SIG) void { unreachable; }

  /// Call `std.posix.sigdelset(set: *sigset_t, sig: SIG)`. The result type is `void`.
  pub fn sigdelset(set: *sigset_t, sig: SIG) void { unreachable; }

  /// Call `std.posix.sigismember(set: *const sigset_t, sig: SIG)`. The result type is `bool`.
  pub fn sigismember(set: *const sigset_t, sig: SIG) bool { unreachable; }

  /// Examine and change a signal action.
  pub fn sigaction(sig: SIG, noalias act: ?*const Sigaction, noalias oact: ?*Sigaction) void { unreachable; }

  /// Sets the thread signal mask.
  pub fn sigprocmask(flags: u32, noalias set: ?*const sigset_t, noalias oldset: ?*sigset_t) void { unreachable; }

  /// Use `std.posix.GetHostNameError` from `std.posix`. Defined as `error{PermissionDenied} || UnexpectedError`.
  pub const GetHostNameError = error{PermissionDenied} || UnexpectedError;

  /// Call `std.posix.gethostname(name_buffer: *[HOST_NAME_MAX]u8)`. The result type is `GetHostNameError![]u8`.
  pub fn gethostname(name_buffer: *[HOST_NAME_MAX]u8) GetHostNameError![]u8 { unreachable; }

  /// Call `std.posix.uname()`. The result type is `utsname`.
  pub fn uname() utsname { unreachable; }

  /// Use `std.posix.PollError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const PollError = undefined;

  /// Call `std.posix.poll(fds: []pollfd, timeout: i32)`. The result type is `PollError!usize`.
  pub fn poll(fds: []pollfd, timeout: i32) PollError!usize { unreachable; }

  /// Use `std.posix.PPollError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const PPollError = undefined;

  /// Call `std.posix.ppoll(fds: []pollfd, timeout: ?*const timespec, mask: ?*const sigset_t)`. The result type is `PPollError!usize`.
  pub fn ppoll(fds: []pollfd, timeout: ?*const timespec, mask: ?*const sigset_t) PPollError!usize { unreachable; }

  /// Use `std.posix.SetSockOptError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const SetSockOptError = undefined;

  /// Set a socket's options.
  pub fn setsockopt(fd: socket_t, level: i32, optname: u32, opt: []const u8) SetSockOptError!void { unreachable; }

  /// Use `std.posix.MemFdCreateError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const MemFdCreateError = undefined;

  /// Call `std.posix.memfd_createZ(name: [*:0]const u8, flags: u32)`. The result type is `MemFdCreateError!fd_t`.
  pub fn memfd_createZ(name: [*:0]const u8, flags: u32) MemFdCreateError!fd_t { unreachable; }

  /// Call `std.posix.memfd_create(name: []const u8, flags: u32)`. The result type is `MemFdCreateError!fd_t`.
  pub fn memfd_create(name: []const u8, flags: u32) MemFdCreateError!fd_t { unreachable; }

  /// Call `std.posix.getrusage(who: i32)`. The result type is `rusage`.
  pub fn getrusage(who: i32) rusage { unreachable; }

  /// Use `std.posix.TIOCError` from `std.posix`. Defined as `error{NotATerminal}`.
  pub const TIOCError = error{NotATerminal};

  /// Use `std.posix.TermiosGetError` from `std.posix`. Defined as `TIOCError || UnexpectedError`.
  pub const TermiosGetError = TIOCError || UnexpectedError;

  /// Call `std.posix.tcgetattr(handle: fd_t)`. The result type is `TermiosGetError!termios`.
  pub fn tcgetattr(handle: fd_t) TermiosGetError!termios { unreachable; }

  /// Use `std.posix.TermiosSetError` from `std.posix`. Defined as `TermiosGetError || error{ProcessOrphaned}`.
  pub const TermiosSetError = TermiosGetError || error{ProcessOrphaned};

  /// Call `std.posix.tcsetattr(handle: fd_t, optional_action: TCSA, termios_p: termios)`. The result type is `TermiosSetError!void`.
  pub fn tcsetattr(handle: fd_t, optional_action: TCSA, termios_p: termios) TermiosSetError!void { unreachable; }

  /// Use `std.posix.TermioGetPgrpError` from `std.posix`. Defined as `TIOCError || UnexpectedError`.
  pub const TermioGetPgrpError = TIOCError || UnexpectedError;

  /// Returns the process group ID for the TTY associated with the given handle.
  pub fn tcgetpgrp(handle: fd_t) TermioGetPgrpError!pid_t { unreachable; }

  /// Use `std.posix.TermioSetPgrpError` from `std.posix`. Defined as `TermioGetPgrpError || error{NotAPgrpMember}`.
  pub const TermioSetPgrpError = TermioGetPgrpError || error{NotAPgrpMember};

  /// Sets the controlling process group ID for given TTY.
  /// handle must be valid fd_t to a TTY associated with calling process.
  /// pgrp must be a valid process group, and the calling process must be a member
  /// of that group.
  pub fn tcsetpgrp(handle: fd_t, pgrp: pid_t) TermioSetPgrpError!void { unreachable; }

  /// Call `std.posix.signalfd(fd: fd_t, mask: *const sigset_t, flags: u32)`. The result type is `!fd_t`.
  pub fn signalfd(fd: fd_t, mask: *const sigset_t, flags: u32) !fd_t { unreachable; }

  /// Use `std.posix.SyncError` from `std.posix`. Defined as `std.Io.File.SyncError`.
  pub const SyncError = std.Io.File.SyncError;

  /// Write all pending file contents and metadata modifications to all filesystems.
  pub fn sync() void { unreachable; }

  /// Write all pending file contents and metadata modifications to the filesystem which contains the specified file.
  pub fn syncfs(fd: fd_t) SyncError!void { unreachable; }

  /// Write all pending file contents for the specified file descriptor to the underlying filesystem, but not necessarily the metadata.
  pub fn fdatasync(fd: fd_t) SyncError!void { unreachable; }

  /// Use `std.posix.PrctlError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const PrctlError = undefined;

  /// Call `std.posix.prctl(option: PR, args: anytype)`. The result type is `PrctlError!u31`.
  pub fn prctl(option: PR, args: anytype) PrctlError!u31 { unreachable; }

  /// Use `std.posix.GetrlimitError` from `std.posix`. Defined as `UnexpectedError`.
  pub const GetrlimitError = UnexpectedError;

  /// Call `std.posix.getrlimit(resource: rlimit_resource)`. The result type is `GetrlimitError!rlimit`.
  pub fn getrlimit(resource: rlimit_resource) GetrlimitError!rlimit { unreachable; }

  /// Use `std.posix.SetrlimitError` from `std.posix`. Defined as `error{ PermissionDenied, LimitTooBig } || UnexpectedError`.
  pub const SetrlimitError = error{ PermissionDenied, LimitTooBig } || UnexpectedError;

  /// Call `std.posix.setrlimit(resource: rlimit_resource, limits: rlimit)`. The result type is `SetrlimitError!void`.
  pub fn setrlimit(resource: rlimit_resource, limits: rlimit) SetrlimitError!void { unreachable; }

  /// Use `std.posix.MincoreError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const MincoreError = undefined;

  /// Determine whether pages are resident in memory.
  pub fn mincore(ptr: [*]align(page_size_min) u8, length: usize, vec: [*]u8) MincoreError!void { unreachable; }

  /// Use `std.posix.MadviseError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const MadviseError = undefined;

  /// Give advice about use of memory.
  /// This syscall is optional and is sometimes configured to be disabled.
  pub fn madvise(ptr: [*]align(page_size_min) u8, length: usize, advice: u32) MadviseError!void { unreachable; }

  /// Use `std.posix.PerfEventOpenError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const PerfEventOpenError = undefined;

  /// Call `std.posix.perf_event_open(attr: *system.perf_event_attr, pid: pid_t, cpu: i32, group_fd: fd_t, flags: usize)`. The result type is `PerfEventOpenError!fd_t`.
  pub fn perf_event_open(attr: *system.perf_event_attr, pid: pid_t, cpu: i32, group_fd: fd_t, flags: usize) PerfEventOpenError!fd_t { unreachable; }

  /// Use `std.posix.PtraceError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const PtraceError = undefined;

  /// Call `std.posix.ptrace(request: u32, pid: pid_t, addr: usize, data: usize)`. The result type is `PtraceError!void`.
  pub fn ptrace(request: u32, pid: pid_t, addr: usize, data: usize) PtraceError!void { unreachable; }

  /// Use `std.posix.NameToFileHandleAtError` from `std.posix`. See `posix.zig` for the target-specific definition.
  pub const NameToFileHandleAtError = undefined;

  /// Call `std.posix.name_to_handle_at(dirfd: fd_t, pathname: []const u8, handle: *std.os.linux.file_handle, mount_id: *i32, flags: u32)`. The result type is `NameToFileHandleAtError!void`.
  pub fn name_to_handle_at(dirfd: fd_t, pathname: []const u8, handle: *std.os.linux.file_handle, mount_id: *i32, flags: u32) NameToFileHandleAtError!void { unreachable; }

  /// Call `std.posix.name_to_handle_atZ(dirfd: fd_t, pathname_z: [*:0]const u8, handle: *std.os.linux.file_handle, mount_id: *i32, flags: u32)`. The result type is `NameToFileHandleAtError!void`.
  pub fn name_to_handle_atZ(dirfd: fd_t, pathname_z: [*:0]const u8, handle: *std.os.linux.file_handle, mount_id: *i32, flags: u32) NameToFileHandleAtError!void { unreachable; }

  /// Use `std.posix.lfs64_abi` from `std.posix`. Defined as `native_os == .linux and builtin.link_libc and (builtin.abi.isGnu() or builtin.abi.isAndroid())`.
  pub const lfs64_abi = native_os == .linux and builtin.link_libc and (builtin.abi.isGnu() or builtin.abi.isAndroid());

  /// Use `std.posix.UnexpectedError` from `std.posix`. Defined as `std.Io.UnexpectedError`.
  pub const UnexpectedError = std.Io.UnexpectedError;

  /// Call this when you made a syscall or something that sets errno
  /// and you get an unexpected error.
  pub fn unexpectedErrno(err: E) UnexpectedError { unreachable; }

  /// Used to convert a slice to a null terminated slice on the stack.
  pub fn toPosixPath(file_path: []const u8) error{NameTooLong}![PATH_MAX - 1:0]u8 { unreachable; }
};
