const std = @import("std");

/// Access `std.c` after `const std = @import("std");`.
pub const c = struct {

  /// Use `std.c.iovec` from `std.c`. Defined as `std.posix.iovec`.
  pub const iovec = std.posix.iovec;

  /// Use `std.c.iovec_const` from `std.c`. Defined as `std.posix.iovec_const`.
  pub const iovec_const = std.posix.iovec_const;

  /// Use `std.c.LOCK` from `std.c`. Defined as `std.posix.LOCK`.
  pub const LOCK = std.posix.LOCK;

  /// Use `std.c.winsize` from `std.c`. Defined as `std.posix.winsize`.
  pub const winsize = std.posix.winsize;

  /// * If not linking libc, returns `false`.
  /// * If linking musl libc, returns `true`.
  /// * If linking GNU libc (glibc), returns `true` if the target version is greater than or equal to
  ///   `version`.
  /// * If linking Android libc (bionic), returns `true` if the target API level is greater than or
  ///   equal to `version.major`, ignoring other components.
  /// * If linking a libc other than these, returns `false`.
  pub fn versionCheck(comptime version: std.SemanticVersion) bool { unreachable; }

  /// Get the errno if rc is -1 and SUCCESS if rc is not -1.
  pub fn errno(rc: anytype) E { unreachable; }

  /// Use `std.c.ino_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const ino_t = undefined;

  /// Use `std.c.off_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const off_t = undefined;

  /// For use with `utimensat` and `futimens`.
  pub const UTIME = undefined;

  /// Use `std.c.timespec` from `std.c`. See `c.zig` for the target-specific definition.
  pub const timespec = undefined;

  /// Use `std.c.dev_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const dev_t = undefined;

  /// Use `std.c.mode_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const mode_t = undefined;

  /// Use `std.c.nlink_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const nlink_t = undefined;

  /// Use `std.c.uid_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const uid_t = undefined;

  /// Use `std.c.gid_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const gid_t = undefined;

  /// Use `std.c.blksize_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const blksize_t = undefined;

  /// Use `std.c.passwd` from `std.c`. See `c.zig` for the target-specific definition.
  pub const passwd = undefined;

  /// Use `std.c.group` from `std.c`. See `c.zig` for the target-specific definition.
  pub const group = undefined;

  /// Use `std.c.blkcnt_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const blkcnt_t = undefined;

  /// Use `std.c.fd_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const fd_t = undefined;

  /// Use `std.c.ARCH` from `std.c`. See `c.zig` for the target-specific definition.
  pub const ARCH = undefined;

  /// Use `std.c.TIMERFD_CLOCK` from `std.c`. Defined as `timerfd_clockid_t`.
  pub const TIMERFD_CLOCK = timerfd_clockid_t;

  /// Use `std.c.timerfd_clockid_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const timerfd_clockid_t = undefined;

  /// Use `std.c.CLOCK` from `std.c`. Defined as `clockid_t`.
  pub const CLOCK = clockid_t;

  /// Use `std.c.clockid_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const clockid_t = undefined;

  /// Use `std.c.CPU_COUNT` from `std.c`. See `c.zig` for the target-specific definition.
  pub const CPU_COUNT = undefined;

  /// Use `std.c.E` from `std.c`. See `c.zig` for the target-specific definition.
  pub const E = undefined;

  /// Use `std.c.Elf_Symndx` from `std.c`. See `c.zig` for the target-specific definition.
  pub const Elf_Symndx = undefined;

  /// Command flags for fcntl(2).
  pub const F = undefined;

  /// Use `std.c.FD_CLOEXEC` from `std.c`. See `c.zig` for the target-specific definition.
  pub const FD_CLOEXEC = undefined;

  /// Test for existence of file.
  pub const F_OK = undefined;

  /// Test for execute or search permission.
  pub const X_OK = undefined;

  /// Test for write permission.
  pub const W_OK = undefined;

  /// Test for read permission.
  pub const R_OK = undefined;

  /// Use `std.c.Flock` from `std.c`. See `c.zig` for the target-specific definition.
  pub const Flock = undefined;

  /// Use `std.c.HOST_NAME_MAX` from `std.c`. See `c.zig` for the target-specific definition.
  pub const HOST_NAME_MAX = undefined;

  /// Use `std.c.IOV_MAX` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IOV_MAX = undefined;

  /// Use `std.c.CTL` from `std.c`. See `c.zig` for the target-specific definition.
  pub const CTL = undefined;

  /// Use `std.c.CPU` from `std.c`. See `c.zig` for the target-specific definition.
  pub const CPU = undefined;

  /// Use `std.c.HW` from `std.c`. See `c.zig` for the target-specific definition.
  pub const HW = undefined;

  /// Use `std.c.KERN` from `std.c`. See `c.zig` for the target-specific definition.
  pub const KERN = undefined;

  /// Use `std.c.MADV` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MADV = undefined;

  /// Use `std.c.MCL` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MCL = undefined;

  /// Use `std.c.MLOCK` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MLOCK = undefined;

  /// Use `std.c.MSF` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MSF = undefined;

  /// Use `std.c.NAME_MAX` from `std.c`. See `c.zig` for the target-specific definition.
  pub const NAME_MAX = undefined;

  /// Use `std.c.PATH_MAX` from `std.c`. See `c.zig` for the target-specific definition.
  pub const PATH_MAX = undefined;

  /// Use `std.c.POLL` from `std.c`. See `c.zig` for the target-specific definition.
  pub const POLL = undefined;

  /// Basic memory protection flags
  pub const PROT = undefined;

  /// Use `std.c.RLIM` from `std.c`. See `c.zig` for the target-specific definition.
  pub const RLIM = undefined;

  /// Use `std.c.S` from `std.c`. See `c.zig` for the target-specific definition.
  pub const S = undefined;

  /// Use `std.c.SA` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SA = undefined;

  /// Use `std.c.sigval_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigval_t = undefined;

  /// Use `std.c.SC` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SC = undefined;

  /// The `std.c._SC` enum in `std.c`.
  pub const _SC = enum {

    /// Use `.PAGESIZE` when a `std.c._SC` value is expected.
    PAGESIZE,

    /// Use `.NPROCESSORS_ONLN` when a `std.c._SC` value is expected.
    NPROCESSORS_ONLN,
  };

  /// Use `std.c.SEEK` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SEEK = undefined;

  /// Use `std.c.SHUT` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SHUT = undefined;

  /// Signal types
  pub const SIG = undefined;

  /// Use `std.c.SIOCGIFINDEX` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SIOCGIFINDEX = undefined;

  /// Use `std.c.STDIN_FILENO` from `std.c`. See `c.zig` for the target-specific definition.
  pub const STDIN_FILENO = undefined;

  /// Use `std.c.STDOUT_FILENO` from `std.c`. See `c.zig` for the target-specific definition.
  pub const STDOUT_FILENO = undefined;

  /// Use `std.c.STDERR_FILENO` from `std.c`. See `c.zig` for the target-specific definition.
  pub const STDERR_FILENO = undefined;

  /// Use `std.c.SYS` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SYS = undefined;

  /// Renamed from `sigaction` to `Sigaction` to avoid conflict with function name.
  pub const Sigaction = undefined;

  /// Use `std.c.T` from `std.c`. See `c.zig` for the target-specific definition.
  pub const T = undefined;

  /// Use `std.c.IOCPARM_MASK` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IOCPARM_MASK = undefined;

  /// Use `std.c.TCSA` from `std.c`. Defined as `std.posix.TCSA`.
  pub const TCSA = std.posix.TCSA;

  /// Use `std.c.TFD` from `std.c`. See `c.zig` for the target-specific definition.
  pub const TFD = undefined;

  /// Use `std.c.VDSO` from `std.c`. See `c.zig` for the target-specific definition.
  pub const VDSO = undefined;

  /// Use `std.c.W` from `std.c`. See `c.zig` for the target-specific definition.
  pub const W = undefined;

  /// Use `std.c.accept_filter_arg` from `std.c`. See `c.zig` for the target-specific definition.
  pub const accept_filter_arg = undefined;

  /// Use `std.c.clock_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const clock_t = undefined;

  /// Use `std.c.cpu_set_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const cpu_set_t = undefined;

  /// Use `std.c.dl_phdr_info` from `std.c`. See `c.zig` for the target-specific definition.
  pub const dl_phdr_info = undefined;

  /// Use `std.c.epoll_event` from `std.c`. See `c.zig` for the target-specific definition.
  pub const epoll_event = undefined;

  /// Use `std.c.ifreq` from `std.c`. See `c.zig` for the target-specific definition.
  pub const ifreq = undefined;

  /// Use `std.c.in_pktinfo` from `std.c`. See `c.zig` for the target-specific definition.
  pub const in_pktinfo = undefined;

  /// Use `std.c.in6_pktinfo` from `std.c`. See `c.zig` for the target-specific definition.
  pub const in6_pktinfo = undefined;

  /// Use `std.c.itimerspec` from `std.c`. See `c.zig` for the target-specific definition.
  pub const itimerspec = undefined;

  /// Use `std.c.linger` from `std.c`. See `c.zig` for the target-specific definition.
  pub const linger = undefined;

  /// Use `std.c.msghdr` from `std.c`. See `c.zig` for the target-specific definition.
  pub const msghdr = undefined;

  /// Use `std.c.msghdr_const` from `std.c`. See `c.zig` for the target-specific definition.
  pub const msghdr_const = undefined;

  /// Use `std.c.mmsghdr` from `std.c`. See `c.zig` for the target-specific definition.
  pub const mmsghdr = undefined;

  /// Use `std.c.cmsghdr` from `std.c`. See `c.zig` for the target-specific definition.
  pub const cmsghdr = undefined;

  /// Use `std.c.cmsg_align` from `std.c`. See `c.zig` for the target-specific definition.
  pub const cmsg_align = undefined;

  /// Use `std.c.nfds_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const nfds_t = undefined;

  /// Use `std.c.perf_event_attr` from `std.c`. See `c.zig` for the target-specific definition.
  pub const perf_event_attr = undefined;

  /// Use `std.c.pid_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pid_t = undefined;

  /// Use `std.c.pollfd` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pollfd = undefined;

  /// Use `std.c.rlim_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const rlim_t = undefined;

  /// Use `std.c.rlimit` from `std.c`. See `c.zig` for the target-specific definition.
  pub const rlimit = undefined;

  /// Use `std.c.rlimit_resource` from `std.c`. See `c.zig` for the target-specific definition.
  pub const rlimit_resource = undefined;

  /// Use `std.c.rusage` from `std.c`. See `c.zig` for the target-specific definition.
  pub const rusage = undefined;

  /// Use `std.c.siginfo_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const siginfo_t = undefined;

  /// Use `std.c.sigset_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigset_t = undefined;

  /// Use `std.c.sigval` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigval = undefined;

  /// The `std.c.addrinfo` struct in `std.c`.
  pub const addrinfo = struct {

    /// Field of `std.c.addrinfo` with type `AI`.
    flags: AI,

    /// Field of `std.c.addrinfo` with type `i32`.
    family: i32,

    /// Field of `std.c.addrinfo` with type `i32`.
    socktype: i32,

    /// Field of `std.c.addrinfo` with type `i32`.
    protocol: i32,

    /// Field of `std.c.addrinfo` with type `socklen_t`.
    addrlen: socklen_t,

    /// Field of `std.c.addrinfo` with type `?[*:0]u8`.
    canonname: ?[*:0]u8,

    /// Field of `std.c.addrinfo` with type `?*sockaddr`.
    addr: ?*sockaddr,

    /// Field of `std.c.addrinfo` with type `?*addrinfo`.
    next: ?*addrinfo,
  };

  /// Use `std.c.sockaddr` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sockaddr = undefined;

  /// Use `std.c.socklen_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const socklen_t = undefined;

  /// Use `std.c.in_port_t` from `std.c`. Defined as `u16`.
  pub const in_port_t = u16;

  /// Use `std.c.sa_family_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sa_family_t = undefined;

  /// The `std.c.AF` struct in `std.c`.
  pub const AF = struct {

    /// Use `std.c.AF.UNSPEC` from `std.c.AF`. Defined as `0`.
    pub const UNSPEC = 0;

    /// Use `std.c.AF.UNIX` from `std.c.AF`. Defined as `1`.
    pub const UNIX = 1;

    /// Use `std.c.AF.LOCAL` from `std.c.AF`. Defined as `1`.
    pub const LOCAL = 1;

    /// Use `std.c.AF.INET` from `std.c.AF`. Defined as `2`.
    pub const INET = 2;

    /// Use `std.c.AF.AX25` from `std.c.AF`. Defined as `3`.
    pub const AX25 = 3;

    /// Use `std.c.AF.IPX` from `std.c.AF`. Defined as `4`.
    pub const IPX = 4;

    /// Use `std.c.AF.APPLETALK` from `std.c.AF`. Defined as `5`.
    pub const APPLETALK = 5;

    /// Use `std.c.AF.NETROM` from `std.c.AF`. Defined as `6`.
    pub const NETROM = 6;

    /// Use `std.c.AF.BRIDGE` from `std.c.AF`. Defined as `7`.
    pub const BRIDGE = 7;

    /// Use `std.c.AF.ATMPVC` from `std.c.AF`. Defined as `8`.
    pub const ATMPVC = 8;

    /// Use `std.c.AF.X25` from `std.c.AF`. Defined as `9`.
    pub const X25 = 9;

    /// Use `std.c.AF.INET6` from `std.c.AF`. Defined as `10`.
    pub const INET6 = 10;

    /// Use `std.c.AF.ROSE` from `std.c.AF`. Defined as `11`.
    pub const ROSE = 11;

    /// Use `std.c.AF.DECnet` from `std.c.AF`. Defined as `12`.
    pub const DECnet = 12;

    /// Use `std.c.AF.NETBEUI` from `std.c.AF`. Defined as `13`.
    pub const NETBEUI = 13;

    /// Use `std.c.AF.SECURITY` from `std.c.AF`. Defined as `14`.
    pub const SECURITY = 14;

    /// Use `std.c.AF.KEY` from `std.c.AF`. Defined as `15`.
    pub const KEY = 15;

    /// Use `std.c.AF.NETLINK` from `std.c.AF`. Defined as `16`.
    pub const NETLINK = 16;

    /// Use `std.c.AF.ROUTE` from `std.c.AF`. Defined as `NETLINK`.
    pub const ROUTE = NETLINK;

    /// Use `std.c.AF.PACKET` from `std.c.AF`. Defined as `17`.
    pub const PACKET = 17;

    /// Use `std.c.AF.ASH` from `std.c.AF`. Defined as `18`.
    pub const ASH = 18;

    /// Use `std.c.AF.ECONET` from `std.c.AF`. Defined as `19`.
    pub const ECONET = 19;

    /// Use `std.c.AF.ATMSVC` from `std.c.AF`. Defined as `20`.
    pub const ATMSVC = 20;

    /// Use `std.c.AF.RDS` from `std.c.AF`. Defined as `21`.
    pub const RDS = 21;

    /// Use `std.c.AF.SNA` from `std.c.AF`. Defined as `22`.
    pub const SNA = 22;

    /// Use `std.c.AF.IRDA` from `std.c.AF`. Defined as `23`.
    pub const IRDA = 23;

    /// Use `std.c.AF.PPPOX` from `std.c.AF`. Defined as `24`.
    pub const PPPOX = 24;

    /// Use `std.c.AF.WANPIPE` from `std.c.AF`. Defined as `25`.
    pub const WANPIPE = 25;

    /// Use `std.c.AF.LLC` from `std.c.AF`. Defined as `26`.
    pub const LLC = 26;

    /// Use `std.c.AF.CAN` from `std.c.AF`. Defined as `29`.
    pub const CAN = 29;

    /// Use `std.c.AF.TIPC` from `std.c.AF`. Defined as `30`.
    pub const TIPC = 30;

    /// Use `std.c.AF.BLUETOOTH` from `std.c.AF`. Defined as `31`.
    pub const BLUETOOTH = 31;

    /// Use `std.c.AF.IUCV` from `std.c.AF`. Defined as `32`.
    pub const IUCV = 32;

    /// Use `std.c.AF.RXRPC` from `std.c.AF`. Defined as `33`.
    pub const RXRPC = 33;

    /// Use `std.c.AF.ISDN` from `std.c.AF`. Defined as `34`.
    pub const ISDN = 34;

    /// Use `std.c.AF.PHONET` from `std.c.AF`. Defined as `35`.
    pub const PHONET = 35;

    /// Use `std.c.AF.IEEE802154` from `std.c.AF`. Defined as `36`.
    pub const IEEE802154 = 36;

    /// Use `std.c.AF.CAIF` from `std.c.AF`. Defined as `37`.
    pub const CAIF = 37;

    /// Use `std.c.AF.ALG` from `std.c.AF`. Defined as `38`.
    pub const ALG = 38;

    /// Use `std.c.AF.NFC` from `std.c.AF`. Defined as `39`.
    pub const NFC = 39;

    /// Use `std.c.AF.VSOCK` from `std.c.AF`. Defined as `40`.
    pub const VSOCK = 40;

    /// Use `std.c.AF.KCM` from `std.c.AF`. Defined as `41`.
    pub const KCM = 41;

    /// Use `std.c.AF.QIPCRTR` from `std.c.AF`. Defined as `42`.
    pub const QIPCRTR = 42;

    /// Use `std.c.AF.MAX` from `std.c.AF`. Defined as `43`.
    pub const MAX = 43;
  };

  /// The `std.c.PF` struct in `std.c`.
  pub const PF = struct {

    /// Use `std.c.PF.UNSPEC` from `std.c.PF`. Defined as `AF.UNSPEC`.
    pub const UNSPEC = AF.UNSPEC;

    /// Use `std.c.PF.UNIX` from `std.c.PF`. Defined as `AF.UNIX`.
    pub const UNIX = AF.UNIX;

    /// Use `std.c.PF.LOCAL` from `std.c.PF`. Defined as `AF.LOCAL`.
    pub const LOCAL = AF.LOCAL;

    /// Use `std.c.PF.INET` from `std.c.PF`. Defined as `AF.INET`.
    pub const INET = AF.INET;

    /// Use `std.c.PF.AX25` from `std.c.PF`. Defined as `AF.AX25`.
    pub const AX25 = AF.AX25;

    /// Use `std.c.PF.IPX` from `std.c.PF`. Defined as `AF.IPX`.
    pub const IPX = AF.IPX;

    /// Use `std.c.PF.APPLETALK` from `std.c.PF`. Defined as `AF.APPLETALK`.
    pub const APPLETALK = AF.APPLETALK;

    /// Use `std.c.PF.NETROM` from `std.c.PF`. Defined as `AF.NETROM`.
    pub const NETROM = AF.NETROM;

    /// Use `std.c.PF.BRIDGE` from `std.c.PF`. Defined as `AF.BRIDGE`.
    pub const BRIDGE = AF.BRIDGE;

    /// Use `std.c.PF.ATMPVC` from `std.c.PF`. Defined as `AF.ATMPVC`.
    pub const ATMPVC = AF.ATMPVC;

    /// Use `std.c.PF.X25` from `std.c.PF`. Defined as `AF.X25`.
    pub const X25 = AF.X25;

    /// Use `std.c.PF.PF_INET6` from `std.c.PF`. Defined as `AF.INET6`.
    pub const PF_INET6 = AF.INET6;

    /// Use `std.c.PF.PF_ROSE` from `std.c.PF`. Defined as `AF.ROSE`.
    pub const PF_ROSE = AF.ROSE;

    /// Use `std.c.PF.PF_DECnet` from `std.c.PF`. Defined as `AF.DECnet`.
    pub const PF_DECnet = AF.DECnet;

    /// Use `std.c.PF.PF_NETBEUI` from `std.c.PF`. Defined as `AF.NETBEUI`.
    pub const PF_NETBEUI = AF.NETBEUI;

    /// Use `std.c.PF.PF_SECURITY` from `std.c.PF`. Defined as `AF.SECURITY`.
    pub const PF_SECURITY = AF.SECURITY;

    /// Use `std.c.PF.PF_KEY` from `std.c.PF`. Defined as `AF.KEY`.
    pub const PF_KEY = AF.KEY;

    /// Use `std.c.PF.PF_NETLINK` from `std.c.PF`. Defined as `AF.NETLINK`.
    pub const PF_NETLINK = AF.NETLINK;

    /// Use `std.c.PF.PF_ROUTE` from `std.c.PF`. Defined as `AF.ROUTE`.
    pub const PF_ROUTE = AF.ROUTE;

    /// Use `std.c.PF.PF_PACKET` from `std.c.PF`. Defined as `AF.PACKET`.
    pub const PF_PACKET = AF.PACKET;

    /// Use `std.c.PF.PF_ASH` from `std.c.PF`. Defined as `AF.ASH`.
    pub const PF_ASH = AF.ASH;

    /// Use `std.c.PF.PF_ECONET` from `std.c.PF`. Defined as `AF.ECONET`.
    pub const PF_ECONET = AF.ECONET;

    /// Use `std.c.PF.PF_ATMSVC` from `std.c.PF`. Defined as `AF.ATMSVC`.
    pub const PF_ATMSVC = AF.ATMSVC;

    /// Use `std.c.PF.PF_RDS` from `std.c.PF`. Defined as `AF.RDS`.
    pub const PF_RDS = AF.RDS;

    /// Use `std.c.PF.PF_SNA` from `std.c.PF`. Defined as `AF.SNA`.
    pub const PF_SNA = AF.SNA;

    /// Use `std.c.PF.PF_IRDA` from `std.c.PF`. Defined as `AF.IRDA`.
    pub const PF_IRDA = AF.IRDA;

    /// Use `std.c.PF.PF_PPPOX` from `std.c.PF`. Defined as `AF.PPPOX`.
    pub const PF_PPPOX = AF.PPPOX;

    /// Use `std.c.PF.PF_WANPIPE` from `std.c.PF`. Defined as `AF.WANPIPE`.
    pub const PF_WANPIPE = AF.WANPIPE;

    /// Use `std.c.PF.PF_LLC` from `std.c.PF`. Defined as `AF.LLC`.
    pub const PF_LLC = AF.LLC;

    /// Use `std.c.PF.PF_CAN` from `std.c.PF`. Defined as `AF.CAN`.
    pub const PF_CAN = AF.CAN;

    /// Use `std.c.PF.PF_TIPC` from `std.c.PF`. Defined as `AF.TIPC`.
    pub const PF_TIPC = AF.TIPC;

    /// Use `std.c.PF.PF_BLUETOOTH` from `std.c.PF`. Defined as `AF.BLUETOOTH`.
    pub const PF_BLUETOOTH = AF.BLUETOOTH;

    /// Use `std.c.PF.PF_IUCV` from `std.c.PF`. Defined as `AF.IUCV`.
    pub const PF_IUCV = AF.IUCV;

    /// Use `std.c.PF.PF_RXRPC` from `std.c.PF`. Defined as `AF.RXRPC`.
    pub const PF_RXRPC = AF.RXRPC;

    /// Use `std.c.PF.PF_ISDN` from `std.c.PF`. Defined as `AF.ISDN`.
    pub const PF_ISDN = AF.ISDN;

    /// Use `std.c.PF.PF_PHONET` from `std.c.PF`. Defined as `AF.PHONET`.
    pub const PF_PHONET = AF.PHONET;

    /// Use `std.c.PF.PF_IEEE802154` from `std.c.PF`. Defined as `AF.IEEE802154`.
    pub const PF_IEEE802154 = AF.IEEE802154;

    /// Use `std.c.PF.PF_CAIF` from `std.c.PF`. Defined as `AF.CAIF`.
    pub const PF_CAIF = AF.CAIF;

    /// Use `std.c.PF.PF_ALG` from `std.c.PF`. Defined as `AF.ALG`.
    pub const PF_ALG = AF.ALG;

    /// Use `std.c.PF.PF_NFC` from `std.c.PF`. Defined as `AF.NFC`.
    pub const PF_NFC = AF.NFC;

    /// Use `std.c.PF.PF_VSOCK` from `std.c.PF`. Defined as `AF.VSOCK`.
    pub const PF_VSOCK = AF.VSOCK;

    /// Use `std.c.PF.PF_KCM` from `std.c.PF`. Defined as `AF.KCM`.
    pub const PF_KCM = AF.KCM;

    /// Use `std.c.PF.PF_QIPCRTR` from `std.c.PF`. Defined as `AF.QIPCRTR`.
    pub const PF_QIPCRTR = AF.QIPCRTR;

    /// Use `std.c.PF.PF_MAX` from `std.c.PF`. Defined as `AF.MAX`.
    pub const PF_MAX = AF.MAX;
  };

  /// Use `std.c.DT` from `std.c`. See `c.zig` for the target-specific definition.
  pub const DT = undefined;

  /// Use `std.c.MSG` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MSG = undefined;

  /// Use `std.c.SOCK` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SOCK = undefined;

  /// Use `std.c.TCP` from `std.c`. See `c.zig` for the target-specific definition.
  pub const TCP = undefined;

  /// Use `std.c.IPPROTO` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IPPROTO = undefined;

  /// Use `std.c.IP` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IP = undefined;

  /// Use `std.c.IPV6` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IPV6 = undefined;

  /// Use `std.c.IPTOS` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IPTOS = undefined;

  /// Use `std.c.SOL` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SOL = undefined;

  /// Use `std.c.SO` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SO = undefined;

  /// Use `std.c.SOMAXCONN` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SOMAXCONN = undefined;

  /// Use `std.c.SCM` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SCM = undefined;

  /// Use `std.c.IFNAMESIZE` from `std.c`. See `c.zig` for the target-specific definition.
  pub const IFNAMESIZE = undefined;

  /// Use `std.c.stack_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const stack_t = undefined;

  /// Use `std.c.time_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const time_t = undefined;

  /// Use `std.c.suseconds_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const suseconds_t = undefined;

  /// Use `std.c.timeval` from `std.c`. See `c.zig` for the target-specific definition.
  pub const timeval = undefined;

  /// Use `std.c.timezone` from `std.c`. See `c.zig` for the target-specific definition.
  pub const timezone = undefined;

  /// Use `std.c.user_desc` from `std.c`. See `c.zig` for the target-specific definition.
  pub const user_desc = undefined;

  /// Use `std.c.utsname` from `std.c`. See `c.zig` for the target-specific definition.
  pub const utsname = undefined;

  /// Use `std.c.PR` from `std.c`. See `c.zig` for the target-specific definition.
  pub const PR = undefined;

  /// Use `std.c._errno` from `std.c`. See `c.zig` for the target-specific definition.
  pub const _errno = undefined;

  /// Use `std.c.RTLD` from `std.c`. See `c.zig` for the target-specific definition.
  pub const RTLD = undefined;

  /// Use `std.c.dirent` from `std.c`. See `c.zig` for the target-specific definition.
  pub const dirent = undefined;

  /// Use `std.c.MAXNAMLEN` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MAXNAMLEN = undefined;

  /// Use `std.c.dirent64` from `std.c`. See `c.zig` for the target-specific definition.
  pub const dirent64 = undefined;

  /// The `std.c.AI` struct in `std.c`.
  pub const AI = struct {

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    PASSIVE: bool,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    CANONNAME: bool,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    NUMERICHOST: bool,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    NUMERICSERV: bool,

    /// Field of `std.c.AI` with type `u4`. Defaults to `0`.
    _4: u4,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    ALL: bool,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    V4MAPPED_CFG: bool,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    ADDRCONFIG: bool,

    /// Field of `std.c.AI` with type `bool`. Defaults to `false`.
    V4MAPPED: bool,

    /// Field of `std.c.AI` with type `u20`. Defaults to `0`.
    _: u20,
  };

  /// Use `std.c.NI` from `std.c`. See `c.zig` for the target-specific definition.
  pub const NI = undefined;

  /// The `std.c.EAI` enum in `std.c`.
  pub const EAI = enum {

    /// address family for hostname not supported
    ADDRFAMILY,

    /// temporary failure in name resolution
    AGAIN,

    /// invalid value for ai_flags
    BADFLAGS,

    /// non-recoverable failure in name resolution
    FAIL,

    /// ai_family not supported
    FAMILY,

    /// memory allocation failure
    MEMORY,

    /// no address associated with hostname
    NODATA,

    /// hostname nor servname provided, or not known
    NONAME,

    /// servname not supported for ai_socktype
    SERVICE,

    /// ai_socktype not supported
    SOCKTYPE,

    /// system error returned in errno
    SYSTEM,

    /// invalid value for hints
    BADHINTS,

    /// resolved protocol is unknown
    PROTOCOL,

    /// argument buffer overflow
    OVERFLOW,

    /// Use `.MAX` when a `std.c.EAI` value is expected.
    MAX,
  };

  /// Use `std.c.dl_iterate_phdr_callback` from `std.c`. Defined as `*const fn (info: *dl_phdr_info, size: usize, data: ?*anyopaque) callconv(.c) c_int`.
  pub const dl_iterate_phdr_callback = *const fn (info: *dl_phdr_info, size: usize, data: ?*anyopaque) callconv(.c) c_int;

  /// Use `std.c.Stat` from `std.c`. See `c.zig` for the target-specific definition.
  pub const Stat = undefined;

  /// Use `std.c.pthread_spinlock_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_spinlock_t = undefined;

  /// Use `std.c.pthread_mutex_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_mutex_t = undefined;

  /// Use `std.c.pthread_cond_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_cond_t = undefined;

  /// Use `std.c.pthread_rwlock_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_rwlock_t = undefined;

  /// Use `std.c.pthread_attr_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_attr_t = undefined;

  /// Use `std.c.pthread_key_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_key_t = undefined;

  /// Use `std.c.padded_pthread_spin_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const padded_pthread_spin_t = undefined;

  /// Use `std.c.pthread_spin_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_spin_t = undefined;

  /// Use `std.c.sem_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sem_t = undefined;

  /// Renamed from `kevent` to `Kevent` to avoid conflict with function name.
  pub const Kevent = undefined;

  /// Use `std.c.port_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const port_t = undefined;

  /// Use `std.c.port_event` from `std.c`. See `c.zig` for the target-specific definition.
  pub const port_event = undefined;

  /// Use `std.c.AT` from `std.c`. See `c.zig` for the target-specific definition.
  pub const AT = undefined;

  /// Use `std.c.O` from `std.c`. See `c.zig` for the target-specific definition.
  pub const O = undefined;

  /// Use `std.c.EXECVEAT` from `std.c`. See `c.zig` for the target-specific definition.
  pub const EXECVEAT = undefined;

  /// Use `std.c.MAP` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MAP = undefined;

  /// Use `std.c.MREMAP` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MREMAP = undefined;

  /// Used by libc to communicate failure. Not actually part of the underlying syscall.
  pub const MAP_FAILED: *anyopaque = @ptrFromInt(maxInt(usize));

  /// Use `std.c.cc_t` from `std.c`. Defined as `u8`.
  pub const cc_t = u8;

  /// Indices into the `cc` array in the `termios` struct.
  pub const V = undefined;

  /// Use `std.c.NCCS` from `std.c`. See `c.zig` for the target-specific definition.
  pub const NCCS = undefined;

  /// Use `std.c.termios` from `std.c`. See `c.zig` for the target-specific definition.
  pub const termios = undefined;

  /// Use `std.c.tc_iflag_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const tc_iflag_t = undefined;

  /// Use `std.c.tc_oflag_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const tc_oflag_t = undefined;

  /// Use `std.c.CSIZE` from `std.c`. See `c.zig` for the target-specific definition.
  pub const CSIZE = undefined;

  /// Use `std.c.tc_cflag_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const tc_cflag_t = undefined;

  /// Use `std.c.tc_lflag_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const tc_lflag_t = undefined;

  /// Use `std.c.speed_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const speed_t = undefined;

  /// Use `std.c.whence_t` from `std.c`. Defined as `if (native_os == .wasi) std.os.wasi.whence_t else c_int`.
  pub const whence_t = if (native_os == .wasi) std.os.wasi.whence_t else c_int;

  /// Use `std.c.sig_atomic_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sig_atomic_t = undefined;

  /// maximum signal number + 1
  pub const NSIG = undefined;

  /// Use `std.c.MINSIGSTKSZ` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MINSIGSTKSZ = undefined;

  /// Use `std.c.SIGSTKSZ` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SIGSTKSZ = undefined;

  /// Use `std.c.SS` from `std.c`. See `c.zig` for the target-specific definition.
  pub const SS = undefined;

  /// Use `std.c.EV` from `std.c`. See `c.zig` for the target-specific definition.
  pub const EV = undefined;

  /// Use `std.c.EVFILT` from `std.c`. See `c.zig` for the target-specific definition.
  pub const EVFILT = undefined;

  /// Use `std.c.NOTE` from `std.c`. See `c.zig` for the target-specific definition.
  pub const NOTE = undefined;

  /// Use `std.c.FUTEX` from `std.c`. See `c.zig` for the target-specific definition.
  pub const FUTEX = undefined;

  /// Use `std.c.MFD` from `std.c`. See `c.zig` for the target-specific definition.
  pub const MFD = undefined;

  /// Use `std.c.DIR` from `std.c`. Defined as `opaque {}`.
  pub const DIR = opaque {};

  /// Use `std.c.close` from `std.c`. See `c.zig` for the target-specific definition.
  pub const close = undefined;

  /// Use `std.c.clock_getres` from `std.c`. See `c.zig` for the target-specific definition.
  pub const clock_getres = undefined;

  /// Use `std.c.clock_gettime` from `std.c`. See `c.zig` for the target-specific definition.
  pub const clock_gettime = undefined;

  /// Use `std.c.fstat` from `std.c`. See `c.zig` for the target-specific definition.
  pub const fstat = undefined;

  /// Use `std.c.fstatat` from `std.c`. See `c.zig` for the target-specific definition.
  pub const fstatat = undefined;

  /// Use `std.c.arc4random_buf` from `std.c`. See `c.zig` for the target-specific definition.
  pub const arc4random_buf = undefined;

  /// Use `std.c.getentropy` from `std.c`. See `c.zig` for the target-specific definition.
  pub const getentropy = undefined;

  /// Use `std.c.getrandom` from `std.c`. See `c.zig` for the target-specific definition.
  pub const getrandom = undefined;

  /// Use `std.c.sendfile` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sendfile = undefined;

  /// Use `std.c.HWCAP` from `std.c`. See `c.zig` for the target-specific definition.
  pub const HWCAP = undefined;

  /// Use `std.c.sigaltstack` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigaltstack = undefined;

  /// Use `std.c.pipe2` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pipe2 = undefined;

  /// Use `std.c.copy_file_range` from `std.c`. See `c.zig` for the target-specific definition.
  pub const copy_file_range = undefined;

  /// Use `std.c.getdirentries` from `std.c`. See `c.zig` for the target-specific definition.
  pub const getdirentries = undefined;

  /// Use `std.c.getdents` from `std.c`. See `c.zig` for the target-specific definition.
  pub const getdents = undefined;

  /// Use `std.c.getrusage` from `std.c`. See `c.zig` for the target-specific definition.
  pub const getrusage = undefined;

  /// Use `std.c.gettimeofday` from `std.c`. See `c.zig` for the target-specific definition.
  pub const gettimeofday = undefined;

  /// Use `std.c.mlock` from `std.c`. See `c.zig` for the target-specific definition.
  pub const mlock = undefined;

  /// Use `std.c.mlock2` from `std.c`. See `c.zig` for the target-specific definition.
  pub const mlock2 = undefined;

  /// Use `std.c.munlock` from `std.c`. See `c.zig` for the target-specific definition.
  pub const munlock = undefined;

  /// Use `std.c.mlockall` from `std.c`. See `c.zig` for the target-specific definition.
  pub const mlockall = undefined;

  /// Use `std.c.munlockall` from `std.c`. See `c.zig` for the target-specific definition.
  pub const munlockall = undefined;

  /// Use `std.c.msync` from `std.c`. See `c.zig` for the target-specific definition.
  pub const msync = undefined;

  /// Use `std.c.nanosleep` from `std.c`. See `c.zig` for the target-specific definition.
  pub const nanosleep = undefined;

  /// Use `std.c.readdir` from `std.c`. See `c.zig` for the target-specific definition.
  pub const readdir = undefined;

  /// Use `std.c.realpath` from `std.c`. See `c.zig` for the target-specific definition.
  pub const realpath = undefined;

  /// Use `std.c.sched_yield` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sched_yield = undefined;

  /// Use `std.c.sigaction` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigaction = undefined;

  /// Zig's version of SIGRTMIN.  Actually a function.
  pub const sigrtmin = undefined;

  /// Zig's version of SIGRTMAX.  Actually a function.
  pub const sigrtmax = undefined;

  /// Use `std.c.sigfillset` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigfillset = undefined;

  /// Use `std.c.sigaddset` from `std.c`. Defined as `private.sigaddset`.
  pub const sigaddset = private.sigaddset;

  /// Use `std.c.sigemptyset` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigemptyset = undefined;

  /// Use `std.c.sigdelset` from `std.c`. Defined as `private.sigdelset`.
  pub const sigdelset = private.sigdelset;

  /// Use `std.c.sigismember` from `std.c`. Defined as `private.sigismember`.
  pub const sigismember = private.sigismember;

  /// Use `std.c.sigprocmask` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sigprocmask = undefined;

  /// Use `std.c.socket` from `std.c`. See `c.zig` for the target-specific definition.
  pub const socket = undefined;

  /// Use `std.c.socketpair` from `std.c`. See `c.zig` for the target-specific definition.
  pub const socketpair = undefined;

  /// Use `std.c.stat` from `std.c`. See `c.zig` for the target-specific definition.
  pub const stat = undefined;

  /// Use `std.c._msize` from `std.c`. See `c.zig` for the target-specific definition.
  pub const _msize = undefined;

  /// Use `std.c.malloc_size` from `std.c`. See `c.zig` for the target-specific definition.
  pub const malloc_size = undefined;

  /// Use `std.c.malloc_usable_size` from `std.c`. See `c.zig` for the target-specific definition.
  pub const malloc_usable_size = undefined;

  /// Use `std.c.posix_memalign` from `std.c`. See `c.zig` for the target-specific definition.
  pub const posix_memalign = undefined;

  /// Use `std.c.sysconf` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sysconf = undefined;

  /// Use `std.c.sf_hdtr` from `std.c`. See `c.zig` for the target-specific definition.
  pub const sf_hdtr = undefined;

  /// Use `std.c.flock` from `std.c`. See `c.zig` for the target-specific definition.
  pub const flock = undefined;

  /// Use `std.c.futex` from `std.c`. See `c.zig` for the target-specific definition.
  pub const futex = undefined;

  /// Use `std.c.wait4` from `std.c`. See `c.zig` for the target-specific definition.
  pub const wait4 = undefined;

  /// Use `std.c.fork` from `std.c`. See `c.zig` for the target-specific definition.
  pub const fork = undefined;

  /// Use `std.c.recvmsg` from `std.c`. See `c.zig` for the target-specific definition.
  pub const recvmsg = undefined;

  /// Use `std.c.pthread_cancelstate` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_cancelstate = undefined;

  /// Use `std.c.pthread_setname_np` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_setname_np = undefined;

  /// Use `std.c.pthread_threadid_np` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_threadid_np = undefined;

  /// Use `std.c.caddr_t` from `std.c`. Defined as `?[*]u8`.
  pub const caddr_t = ?[*]u8;

  /// Use `std.c.ptrace` from `std.c`. See `c.zig` for the target-specific definition.
  pub const ptrace = undefined;

  /// Use `std.c.shm_open` from `std.c`. See `c.zig` for the target-specific definition.
  pub const shm_open = undefined;

  /// Use `std.c.PTHREAD_PROCESS_PRIVATE` from `std.c`. See `c.zig` for the target-specific definition.
  pub const PTHREAD_PROCESS_PRIVATE: c_int = undefined;

  /// Use `std.c.PTHREAD_PROCESS_SHARED` from `std.c`. Defined as `1`.
  pub const PTHREAD_PROCESS_SHARED: c_int = 1;

  /// Use `std.c.PTHREAD_MUTEX_INITIALIZER` from `std.c`. Defined as `.{}`.
  pub const PTHREAD_MUTEX_INITIALIZER: pthread_mutex_t = .{};

  /// Use `std.c.PTHREAD_COND_INITIALIZER` from `std.c`. Defined as `.{}`.
  pub const PTHREAD_COND_INITIALIZER: pthread_cond_t = .{};

  /// Use `std.c.pthread_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const pthread_t = undefined;

  /// Use `std.c.FILE` from `std.c`. Defined as `opaque {}`.
  pub const FILE = opaque {};

  /// Use `std.c.dladdr` from `std.c`. Defined as `if (native_os.isDarwin()) darwin.dladdr else {}`.
  pub const dladdr = if (native_os.isDarwin()) darwin.dladdr else {};

  /// Use `std.c.dl_info` from `std.c`. Defined as `if (native_os.isDarwin()) darwin.dl_info else {}`.
  pub const dl_info = if (native_os.isDarwin()) darwin.dl_info else {};

  /// These are implementation defined but share identical values in at least musl and glibc:
  /// - https://git.musl-libc.org/cgit/musl/tree/include/locale.h?id=ab31e9d6a0fa7c5c408856c89df2dfb12c344039#n18
  /// - https://sourceware.org/git/?p=glibc.git;a=blob;f=locale/bits/locale.h;h=0fcbb66114be5fef0577dc9047256eb508c45919;hb=c90cfce849d010474e8cccf3e5bff49a2c8b141f#l26
  pub const LC = enum {

    /// Use `.CTYPE` when a `std.c.LC` value is expected.
    CTYPE,

    /// Use `.NUMERIC` when a `std.c.LC` value is expected.
    NUMERIC,

    /// Use `.TIME` when a `std.c.LC` value is expected.
    TIME,

    /// Use `.COLLATE` when a `std.c.LC` value is expected.
    COLLATE,

    /// Use `.MONETARY` when a `std.c.LC` value is expected.
    MONETARY,

    /// Use `.MESSAGES` when a `std.c.LC` value is expected.
    MESSAGES,

    /// Use `.ALL` when a `std.c.LC` value is expected.
    ALL,

    /// Use `.PAPER` when a `std.c.LC` value is expected.
    PAPER,

    /// Use `.NAME` when a `std.c.LC` value is expected.
    NAME,

    /// Use `.ADDRESS` when a `std.c.LC` value is expected.
    ADDRESS,

    /// Use `.TELEPHONE` when a `std.c.LC` value is expected.
    TELEPHONE,

    /// Use `.MEASUREMENT` when a `std.c.LC` value is expected.
    MEASUREMENT,

    /// Use `.IDENTIFICATION` when a `std.c.LC` value is expected.
    IDENTIFICATION,
  };

  /// Use `std.c.max_align_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const max_align_t = undefined;

  /// The `std.c.div_t` struct in `std.c`.
  pub const div_t = struct {

    /// Field of `std.c.div_t` with type `c_int`.
    quot: c_int,

    /// Field of `std.c.div_t` with type `c_int`.
    rem: c_int,
  };

  /// The `std.c.ldiv_t` struct in `std.c`.
  pub const ldiv_t = struct {

    /// Field of `std.c.ldiv_t` with type `c_long`.
    quot: c_long,

    /// Field of `std.c.ldiv_t` with type `c_long`.
    rem: c_long,
  };

  /// The `std.c.lldiv_t` struct in `std.c`.
  pub const lldiv_t = struct {

    /// Field of `std.c.lldiv_t` with type `c_longlong`.
    quot: c_longlong,

    /// Field of `std.c.lldiv_t` with type `c_longlong`.
    rem: c_longlong,
  };

  /// The `std.c.imaxdiv_t` struct in `std.c`.
  pub const imaxdiv_t = struct {

    /// Field of `std.c.imaxdiv_t` with type `intmax_t`.
    quot: intmax_t,

    /// Field of `std.c.imaxdiv_t` with type `intmax_t`.
    rem: intmax_t,
  };

  /// Use `std.c.intmax_t` from `std.c`. Defined as `i64`.
  pub const intmax_t = i64;

  /// Use `std.c.uintmax_t` from `std.c`. Defined as `u64`.
  pub const uintmax_t = u64;

  /// Use `std.c.wint_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const wint_t = undefined;

  /// Use `std.c.wchar_t` from `std.c`. See `c.zig` for the target-specific definition.
  pub const wchar_t = undefined;

  /// Use `std.c.TIMER` from `std.c`. See `c.zig` for the target-specific definition.
  pub const TIMER = undefined;

  /// Use `std.c.clock_nanosleep` from `std.c`. See `c.zig` for the target-specific definition.
  pub const clock_nanosleep = undefined;

  /// Use `std.c.ioctl` from `std.c`. See `c.zig` for the target-specific definition.
  pub const ioctl = undefined;

  /// Use `std.c.swab` from `std.c`. See `c.zig` for the target-specific definition.
  pub const swab = undefined;

  /// Use `std.c.strdup` from `std.c`. See `c.zig` for the target-specific definition.
  pub const strdup = undefined;

  /// Use `std.c.wcsdup` from `std.c`. See `c.zig` for the target-specific definition.
  pub const wcsdup = undefined;

  /// Use `std.c.AF_SUN` from `std.c`. Defined as `illumos.AF_SUN`.
  pub const AF_SUN = illumos.AF_SUN;

  /// Use `std.c.AT_SUN` from `std.c`. Defined as `illumos.AT_SUN`.
  pub const AT_SUN = illumos.AT_SUN;

  /// Use `std.c.FILE_EVENT` from `std.c`. Defined as `illumos.FILE_EVENT`.
  pub const FILE_EVENT = illumos.FILE_EVENT;

  /// Use `std.c.GETCONTEXT` from `std.c`. Defined as `illumos.GETCONTEXT`.
  pub const GETCONTEXT = illumos.GETCONTEXT;

  /// Use `std.c.GETUSTACK` from `std.c`. Defined as `illumos.GETUSTACK`.
  pub const GETUSTACK = illumos.GETUSTACK;

  /// Use `std.c.PORT_ALERT` from `std.c`. Defined as `illumos.PORT_ALERT`.
  pub const PORT_ALERT = illumos.PORT_ALERT;

  /// Use `std.c.PORT_SOURCE` from `std.c`. Defined as `illumos.PORT_SOURCE`.
  pub const PORT_SOURCE = illumos.PORT_SOURCE;

  /// Use `std.c.POSIX_FADV` from `std.c`. Defined as `illumos.POSIX_FADV`.
  pub const POSIX_FADV = illumos.POSIX_FADV;

  /// Use `std.c.SETCONTEXT` from `std.c`. Defined as `illumos.SETCONTEXT`.
  pub const SETCONTEXT = illumos.SETCONTEXT;

  /// Use `std.c.SETUSTACK` from `std.c`. Defined as `illumos.GETUSTACK`.
  pub const SETUSTACK = illumos.GETUSTACK;

  /// Use `std.c.SFD` from `std.c`. Defined as `illumos.SFD`.
  pub const SFD = illumos.SFD;

  /// Use `std.c.ctid_t` from `std.c`. Defined as `illumos.ctid_t`.
  pub const ctid_t = illumos.ctid_t;

  /// Use `std.c.file_obj` from `std.c`. Defined as `illumos.file_obj`.
  pub const file_obj = illumos.file_obj;

  /// Use `std.c.id_t` from `std.c`. Defined as `illumos.id_t`.
  pub const id_t = illumos.id_t;

  /// Use `std.c.lif_ifinfo_req` from `std.c`. Defined as `illumos.lif_ifinfo_req`.
  pub const lif_ifinfo_req = illumos.lif_ifinfo_req;

  /// Use `std.c.lif_nd_req` from `std.c`. Defined as `illumos.lif_nd_req`.
  pub const lif_nd_req = illumos.lif_nd_req;

  /// Use `std.c.lifreq` from `std.c`. Defined as `illumos.lifreq`.
  pub const lifreq = illumos.lifreq;

  /// Use `std.c.major_t` from `std.c`. Defined as `illumos.major_t`.
  pub const major_t = illumos.major_t;

  /// Use `std.c.minor_t` from `std.c`. Defined as `illumos.minor_t`.
  pub const minor_t = illumos.minor_t;

  /// Use `std.c.poolid_t` from `std.c`. Defined as `illumos.poolid_t`.
  pub const poolid_t = illumos.poolid_t;

  /// Use `std.c.port_notify` from `std.c`. Defined as `illumos.port_notify`.
  pub const port_notify = illumos.port_notify;

  /// Use `std.c.priority` from `std.c`. Defined as `illumos.priority`.
  pub const priority = illumos.priority;

  /// Use `std.c.procfs` from `std.c`. Defined as `illumos.procfs`.
  pub const procfs = illumos.procfs;

  /// Use `std.c.projid_t` from `std.c`. Defined as `illumos.projid_t`.
  pub const projid_t = illumos.projid_t;

  /// Use `std.c.signalfd_siginfo` from `std.c`. Defined as `illumos.signalfd_siginfo`.
  pub const signalfd_siginfo = illumos.signalfd_siginfo;

  /// Use `std.c.taskid_t` from `std.c`. Defined as `illumos.taskid_t`.
  pub const taskid_t = illumos.taskid_t;

  /// Use `std.c.zoneid_t` from `std.c`. Defined as `illumos.zoneid_t`.
  pub const zoneid_t = illumos.zoneid_t;

  /// Use `std.c.B_ABSOLUTE_TIMEOUT` from `std.c`. Defined as `haiku.B_ABSOLUTE_TIMEOUT`.
  pub const B_ABSOLUTE_TIMEOUT = haiku.B_ABSOLUTE_TIMEOUT;

  /// Use `std.c.B_OS_NAME_LENGTH` from `std.c`. Defined as `haiku.B_OS_NAME_LENGTH`.
  pub const B_OS_NAME_LENGTH = haiku.B_OS_NAME_LENGTH;

  /// Use `std.c.B_TIMEOUT_REAL_TIME_BASE` from `std.c`. Defined as `haiku.B_TIMEOUT_REAL_TIME_BASE`.
  pub const B_TIMEOUT_REAL_TIME_BASE = haiku.B_TIMEOUT_REAL_TIME_BASE;

  /// Use `std.c.DirEnt` from `std.c`. Defined as `haiku.DirEnt`.
  pub const DirEnt = haiku.DirEnt;

  /// Use `std.c._kern_acquire_sem_etc` from `std.c`. Defined as `haiku._kern_acquire_sem_etc`.
  pub const _kern_acquire_sem_etc = haiku._kern_acquire_sem_etc;

  /// Use `std.c._kern_create_sem` from `std.c`. Defined as `haiku._kern_create_sem`.
  pub const _kern_create_sem = haiku._kern_create_sem;

  /// Use `std.c._kern_delete_sem` from `std.c`. Defined as `haiku._kern_delete_sem`.
  pub const _kern_delete_sem = haiku._kern_delete_sem;

  /// Use `std.c._kern_open_dir` from `std.c`. Defined as `haiku._kern_open_dir`.
  pub const _kern_open_dir = haiku._kern_open_dir;

  /// Use `std.c._kern_read_dir` from `std.c`. Defined as `haiku._kern_read_dir`.
  pub const _kern_read_dir = haiku._kern_read_dir;

  /// Use `std.c._kern_read_stat` from `std.c`. Defined as `haiku._kern_read_stat`.
  pub const _kern_read_stat = haiku._kern_read_stat;

  /// Use `std.c._kern_release_sem_etc` from `std.c`. Defined as `haiku._kern_release_sem_etc`.
  pub const _kern_release_sem_etc = haiku._kern_release_sem_etc;

  /// Use `std.c._kern_rewind_dir` from `std.c`. Defined as `haiku._kern_rewind_dir`.
  pub const _kern_rewind_dir = haiku._kern_rewind_dir;

  /// Use `std.c.area_id` from `std.c`. Defined as `haiku.area_id`.
  pub const area_id = haiku.area_id;

  /// Use `std.c.find_thread` from `std.c`. Defined as `haiku.find_thread`.
  pub const find_thread = haiku.find_thread;

  /// Use `std.c.get_system_info` from `std.c`. Defined as `haiku.get_system_info`.
  pub const get_system_info = haiku.get_system_info;

  /// Use `std.c.on_exit_thread` from `std.c`. Defined as `haiku.on_exit_thread`.
  pub const on_exit_thread = haiku.on_exit_thread;

  /// Use `std.c.port_id` from `std.c`. Defined as `haiku.port_id`.
  pub const port_id = haiku.port_id;

  /// Use `std.c.readv_pos` from `std.c`. Defined as `haiku.readv_pos`.
  pub const readv_pos = haiku.readv_pos;

  /// Use `std.c.sem_id` from `std.c`. Defined as `haiku.sem_id`.
  pub const sem_id = haiku.sem_id;

  /// Use `std.c.status_t` from `std.c`. Defined as `haiku.status_t`.
  pub const status_t = haiku.status_t;

  /// Use `std.c.system_info` from `std.c`. Defined as `haiku.system_info`.
  pub const system_info = haiku.system_info;

  /// Use `std.c.team_id` from `std.c`. Defined as `haiku.team_id`.
  pub const team_id = haiku.team_id;

  /// Use `std.c.thread_id` from `std.c`. Defined as `haiku.thread_id`.
  pub const thread_id = haiku.thread_id;

  /// Use `std.c.writev_pos` from `std.c`. Defined as `haiku.writev_pos`.
  pub const writev_pos = haiku.writev_pos;

  /// Use `std.c.AUTH` from `std.c`. Defined as `openbsd.AUTH`.
  pub const AUTH = openbsd.AUTH;

  /// Use `std.c.BI` from `std.c`. Defined as `openbsd.BI`.
  pub const BI = openbsd.BI;

  /// Use `std.c.PTHREAD_STACK_MIN` from `std.c`. Defined as `openbsd.PTHREAD_STACK_MIN`.
  pub const PTHREAD_STACK_MIN = openbsd.PTHREAD_STACK_MIN;

  /// Use `std.c.TCFLUSH` from `std.c`. Defined as `openbsd.TCFLUSH`.
  pub const TCFLUSH = openbsd.TCFLUSH;

  /// Use `std.c.TCIO` from `std.c`. Defined as `openbsd.TCIO`.
  pub const TCIO = openbsd.TCIO;

  /// Use `std.c.auth_approval` from `std.c`. Defined as `openbsd.auth_approval`.
  pub const auth_approval = openbsd.auth_approval;

  /// Use `std.c.auth_call` from `std.c`. Defined as `openbsd.auth_call`.
  pub const auth_call = openbsd.auth_call;

  /// Use `std.c.auth_cat` from `std.c`. Defined as `openbsd.auth_cat`.
  pub const auth_cat = openbsd.auth_cat;

  /// Use `std.c.auth_challenge` from `std.c`. Defined as `openbsd.auth_challenge`.
  pub const auth_challenge = openbsd.auth_challenge;

  /// Use `std.c.auth_check_change` from `std.c`. Defined as `openbsd.auth_check_change`.
  pub const auth_check_change = openbsd.auth_check_change;

  /// Use `std.c.auth_check_expire` from `std.c`. Defined as `openbsd.auth_check_expire`.
  pub const auth_check_expire = openbsd.auth_check_expire;

  /// Use `std.c.auth_checknologin` from `std.c`. Defined as `openbsd.auth_checknologin`.
  pub const auth_checknologin = openbsd.auth_checknologin;

  /// Use `std.c.auth_clean` from `std.c`. Defined as `openbsd.auth_clean`.
  pub const auth_clean = openbsd.auth_clean;

  /// Use `std.c.auth_close` from `std.c`. Defined as `openbsd.auth_close`.
  pub const auth_close = openbsd.auth_close;

  /// Use `std.c.auth_clrenv` from `std.c`. Defined as `openbsd.auth_clrenv`.
  pub const auth_clrenv = openbsd.auth_clrenv;

  /// Use `std.c.auth_clroption` from `std.c`. Defined as `openbsd.auth_clroption`.
  pub const auth_clroption = openbsd.auth_clroption;

  /// Use `std.c.auth_clroptions` from `std.c`. Defined as `openbsd.auth_clroptions`.
  pub const auth_clroptions = openbsd.auth_clroptions;

  /// Use `std.c.auth_getitem` from `std.c`. Defined as `openbsd.auth_getitem`.
  pub const auth_getitem = openbsd.auth_getitem;

  /// Use `std.c.auth_getpwd` from `std.c`. Defined as `openbsd.auth_getpwd`.
  pub const auth_getpwd = openbsd.auth_getpwd;

  /// Use `std.c.auth_getstate` from `std.c`. Defined as `openbsd.auth_getstate`.
  pub const auth_getstate = openbsd.auth_getstate;

  /// Use `std.c.auth_getvalue` from `std.c`. Defined as `openbsd.auth_getvalue`.
  pub const auth_getvalue = openbsd.auth_getvalue;

  /// Use `std.c.auth_item_t` from `std.c`. Defined as `openbsd.auth_item_t`.
  pub const auth_item_t = openbsd.auth_item_t;

  /// Use `std.c.auth_mkvalue` from `std.c`. Defined as `openbsd.auth_mkvalue`.
  pub const auth_mkvalue = openbsd.auth_mkvalue;

  /// Use `std.c.auth_open` from `std.c`. Defined as `openbsd.auth_open`.
  pub const auth_open = openbsd.auth_open;

  /// Use `std.c.auth_session_t` from `std.c`. Defined as `openbsd.auth_session_t`.
  pub const auth_session_t = openbsd.auth_session_t;

  /// Use `std.c.auth_setdata` from `std.c`. Defined as `openbsd.auth_setdata`.
  pub const auth_setdata = openbsd.auth_setdata;

  /// Use `std.c.auth_setenv` from `std.c`. Defined as `openbsd.auth_setenv`.
  pub const auth_setenv = openbsd.auth_setenv;

  /// Use `std.c.auth_setitem` from `std.c`. Defined as `openbsd.auth_setitem`.
  pub const auth_setitem = openbsd.auth_setitem;

  /// Use `std.c.auth_setoption` from `std.c`. Defined as `openbsd.auth_setoption`.
  pub const auth_setoption = openbsd.auth_setoption;

  /// Use `std.c.auth_setpwd` from `std.c`. Defined as `openbsd.auth_setpwd`.
  pub const auth_setpwd = openbsd.auth_setpwd;

  /// Use `std.c.auth_setstate` from `std.c`. Defined as `openbsd.auth_setstate`.
  pub const auth_setstate = openbsd.auth_setstate;

  /// Use `std.c.auth_userchallenge` from `std.c`. Defined as `openbsd.auth_userchallenge`.
  pub const auth_userchallenge = openbsd.auth_userchallenge;

  /// Use `std.c.auth_usercheck` from `std.c`. Defined as `openbsd.auth_usercheck`.
  pub const auth_usercheck = openbsd.auth_usercheck;

  /// Use `std.c.auth_userokay` from `std.c`. Defined as `openbsd.auth_userokay`.
  pub const auth_userokay = openbsd.auth_userokay;

  /// Use `std.c.auth_userresponse` from `std.c`. Defined as `openbsd.auth_userresponse`.
  pub const auth_userresponse = openbsd.auth_userresponse;

  /// Use `std.c.auth_verify` from `std.c`. Defined as `openbsd.auth_verify`.
  pub const auth_verify = openbsd.auth_verify;

  /// Use `std.c.bcrypt` from `std.c`. Defined as `openbsd.bcrypt`.
  pub const bcrypt = openbsd.bcrypt;

  /// Use `std.c.bcrypt_checkpass` from `std.c`. Defined as `openbsd.bcrypt_checkpass`.
  pub const bcrypt_checkpass = openbsd.bcrypt_checkpass;

  /// Use `std.c.bcrypt_gensalt` from `std.c`. Defined as `openbsd.bcrypt_gensalt`.
  pub const bcrypt_gensalt = openbsd.bcrypt_gensalt;

  /// Use `std.c.bcrypt_newhash` from `std.c`. Defined as `openbsd.bcrypt_newhash`.
  pub const bcrypt_newhash = openbsd.bcrypt_newhash;

  /// Use `std.c.getpwnam_shadow` from `std.c`. Defined as `openbsd.getpwnam_shadow`.
  pub const getpwnam_shadow = openbsd.getpwnam_shadow;

  /// Use `std.c.getpwuid_shadow` from `std.c`. Defined as `openbsd.getpwuid_shadow`.
  pub const getpwuid_shadow = openbsd.getpwuid_shadow;

  /// Use `std.c.getthrid` from `std.c`. Defined as `openbsd.getthrid`.
  pub const getthrid = openbsd.getthrid;

  /// Use `std.c.login_cap_t` from `std.c`. Defined as `openbsd.login_cap_t`.
  pub const login_cap_t = openbsd.login_cap_t;

  /// Use `std.c.login_close` from `std.c`. Defined as `openbsd.login_close`.
  pub const login_close = openbsd.login_close;

  /// Use `std.c.login_getcapbool` from `std.c`. Defined as `openbsd.login_getcapbool`.
  pub const login_getcapbool = openbsd.login_getcapbool;

  /// Use `std.c.login_getcapnum` from `std.c`. Defined as `openbsd.login_getcapnum`.
  pub const login_getcapnum = openbsd.login_getcapnum;

  /// Use `std.c.login_getcapsize` from `std.c`. Defined as `openbsd.login_getcapsize`.
  pub const login_getcapsize = openbsd.login_getcapsize;

  /// Use `std.c.login_getcapstr` from `std.c`. Defined as `openbsd.login_getcapstr`.
  pub const login_getcapstr = openbsd.login_getcapstr;

  /// Use `std.c.login_getcaptime` from `std.c`. Defined as `openbsd.login_getcaptime`.
  pub const login_getcaptime = openbsd.login_getcaptime;

  /// Use `std.c.login_getclass` from `std.c`. Defined as `openbsd.login_getclass`.
  pub const login_getclass = openbsd.login_getclass;

  /// Use `std.c.login_getstyle` from `std.c`. Defined as `openbsd.login_getstyle`.
  pub const login_getstyle = openbsd.login_getstyle;

  /// Use `std.c.pledge` from `std.c`. Defined as `openbsd.pledge`.
  pub const pledge = openbsd.pledge;

  /// Use `std.c.pw_dup` from `std.c`. Defined as `openbsd.pw_dup`.
  pub const pw_dup = openbsd.pw_dup;

  /// Use `std.c.setclasscontext` from `std.c`. Defined as `openbsd.setclasscontext`.
  pub const setclasscontext = openbsd.setclasscontext;

  /// Use `std.c.setpassent` from `std.c`. Defined as `openbsd.setpassent`.
  pub const setpassent = openbsd.setpassent;

  /// Use `std.c.setusercontext` from `std.c`. Defined as `openbsd.setusercontext`.
  pub const setusercontext = openbsd.setusercontext;

  /// Use `std.c.uid_from_user` from `std.c`. Defined as `openbsd.uid_from_user`.
  pub const uid_from_user = openbsd.uid_from_user;

  /// Use `std.c.unveil` from `std.c`. Defined as `openbsd.unveil`.
  pub const unveil = openbsd.unveil;

  /// Use `std.c.user_from_uid` from `std.c`. Defined as `openbsd.user_from_uid`.
  pub const user_from_uid = openbsd.user_from_uid;

  /// Use `std.c.CAP_RIGHTS_VERSION` from `std.c`. Defined as `freebsd.CAP_RIGHTS_VERSION`.
  pub const CAP_RIGHTS_VERSION = freebsd.CAP_RIGHTS_VERSION;

  /// Use `std.c.KINFO_FILE_SIZE` from `std.c`. Defined as `freebsd.KINFO_FILE_SIZE`.
  pub const KINFO_FILE_SIZE = freebsd.KINFO_FILE_SIZE;

  /// Use `std.c.UMTX_ABSTIME` from `std.c`. Defined as `freebsd.UMTX_ABSTIME`.
  pub const UMTX_ABSTIME = freebsd.UMTX_ABSTIME;

  /// Use `std.c.UMTX_OP` from `std.c`. Defined as `freebsd.UMTX_OP`.
  pub const UMTX_OP = freebsd.UMTX_OP;

  /// Use `std.c._umtx_op` from `std.c`. Defined as `freebsd._umtx_op`.
  pub const _umtx_op = freebsd._umtx_op;

  /// Use `std.c._umtx_time` from `std.c`. Defined as `freebsd._umtx_time`.
  pub const _umtx_time = freebsd._umtx_time;

  /// Use `std.c.cap_rights` from `std.c`. Defined as `freebsd.cap_rights`.
  pub const cap_rights = freebsd.cap_rights;

  /// Use `std.c.fflags_t` from `std.c`. Defined as `freebsd.fflags_t`.
  pub const fflags_t = freebsd.fflags_t;

  /// Use `std.c.fsblkcnt_t` from `std.c`. Defined as `freebsd.fsblkcnt_t`.
  pub const fsblkcnt_t = freebsd.fsblkcnt_t;

  /// Use `std.c.fsfilcnt_t` from `std.c`. Defined as `freebsd.fsfilcnt_t`.
  pub const fsfilcnt_t = freebsd.fsfilcnt_t;

  /// Use `std.c.kinfo_file` from `std.c`. Defined as `freebsd.kinfo_file`.
  pub const kinfo_file = freebsd.kinfo_file;

  /// Use `std.c.kinfo_getfile` from `std.c`. Defined as `freebsd.kinfo_getfile`.
  pub const kinfo_getfile = freebsd.kinfo_getfile;

  /// Use `std.c.CALENDAR_CLOCK` from `std.c`. Defined as `darwin.CALENDAR_CLOCK`.
  pub const CALENDAR_CLOCK = darwin.CALENDAR_CLOCK;

  /// Use `std.c.COPYFILE` from `std.c`. Defined as `darwin.COPYFILE`.
  pub const COPYFILE = darwin.COPYFILE;

  /// Use `std.c.CPUFAMILY` from `std.c`. Defined as `darwin.CPUFAMILY`.
  pub const CPUFAMILY = darwin.CPUFAMILY;

  /// Use `std.c.PT` from `std.c`. Defined as `darwin.PT`.
  pub const PT = darwin.PT;

  /// Use `std.c.DB_RECORDTYPE` from `std.c`. Defined as `darwin.DB_RECORDTYPE`.
  pub const DB_RECORDTYPE = darwin.DB_RECORDTYPE;

  /// Use `std.c.EXC` from `std.c`. Defined as `darwin.EXC`.
  pub const EXC = darwin.EXC;

  /// Use `std.c.EXCEPTION` from `std.c`. Defined as `darwin.EXCEPTION`.
  pub const EXCEPTION = darwin.EXCEPTION;

  /// Use `std.c.KEVENT` from `std.c`. Defined as `darwin.KEVENT`.
  pub const KEVENT = darwin.KEVENT;

  /// Use `std.c.MACH` from `std.c`. Defined as `darwin.MACH`.
  pub const MACH = darwin.MACH;

  /// Use `std.c.MACH_MSG_TYPE` from `std.c`. Defined as `darwin.MACH_MSG_TYPE`.
  pub const MACH_MSG_TYPE = darwin.MACH_MSG_TYPE;

  /// Use `std.c.MACH_PORT_RIGHT` from `std.c`. Defined as `darwin.MACH_PORT_RIGHT`.
  pub const MACH_PORT_RIGHT = darwin.MACH_PORT_RIGHT;

  /// Use `std.c.MACH_TASK_BASIC_INFO` from `std.c`. Defined as `darwin.MACH_TASK_BASIC_INFO`.
  pub const MACH_TASK_BASIC_INFO = darwin.MACH_TASK_BASIC_INFO;

  /// Use `std.c.MACH_TASK_BASIC_INFO_COUNT` from `std.c`. Defined as `darwin.MACH_TASK_BASIC_INFO_COUNT`.
  pub const MACH_TASK_BASIC_INFO_COUNT = darwin.MACH_TASK_BASIC_INFO_COUNT;

  /// Use `std.c.MATTR` from `std.c`. Defined as `darwin.MATTR`.
  pub const MATTR = darwin.MATTR;

  /// Use `std.c.NSVersionOfRunTimeLibrary` from `std.c`. Defined as `darwin.NSVersionOfRunTimeLibrary`.
  pub const NSVersionOfRunTimeLibrary = darwin.NSVersionOfRunTimeLibrary;

  /// Use `std.c.OPEN_MAX` from `std.c`. Defined as `darwin.OPEN_MAX`.
  pub const OPEN_MAX = darwin.OPEN_MAX;

  /// Use `std.c.OS` from `std.c`. Defined as `darwin.OS`.
  pub const OS = darwin.OS;

  /// Use `std.c.POSIX_SPAWN` from `std.c`. Defined as `darwin.POSIX_SPAWN`.
  pub const POSIX_SPAWN = darwin.POSIX_SPAWN;

  /// Use `std.c.SYSPROTO_EVENT` from `std.c`. Defined as `darwin.SYSPROTO_EVENT`.
  pub const SYSPROTO_EVENT = darwin.SYSPROTO_EVENT;

  /// Use `std.c.SYSPROTO_CONTROL` from `std.c`. Defined as `darwin.SYSPROTO_CONTROL`.
  pub const SYSPROTO_CONTROL = darwin.SYSPROTO_CONTROL;

  /// Use `std.c.TASK` from `std.c`. Defined as `darwin.TASK`.
  pub const TASK = darwin.TASK;

  /// Use `std.c.TASK_NULL` from `std.c`. Defined as `darwin.TASK_NULL`.
  pub const TASK_NULL = darwin.TASK_NULL;

  /// Use `std.c.TASK_VM_INFO` from `std.c`. Defined as `darwin.TASK_VM_INFO`.
  pub const TASK_VM_INFO = darwin.TASK_VM_INFO;

  /// Use `std.c.TASK_VM_INFO_COUNT` from `std.c`. Defined as `darwin.TASK_VM_INFO_COUNT`.
  pub const TASK_VM_INFO_COUNT = darwin.TASK_VM_INFO_COUNT;

  /// Use `std.c.THREAD` from `std.c`. Defined as `darwin.THREAD`.
  pub const THREAD = darwin.THREAD;

  /// Use `std.c.THREAD_BASIC_INFO` from `std.c`. Defined as `darwin.THREAD_BASIC_INFO`.
  pub const THREAD_BASIC_INFO = darwin.THREAD_BASIC_INFO;

  /// Use `std.c.THREAD_BASIC_INFO_COUNT` from `std.c`. Defined as `darwin.THREAD_BASIC_INFO_COUNT`.
  pub const THREAD_BASIC_INFO_COUNT = darwin.THREAD_BASIC_INFO_COUNT;

  /// Use `std.c.THREAD_IDENTIFIER_INFO_COUNT` from `std.c`. Defined as `darwin.THREAD_IDENTIFIER_INFO_COUNT`.
  pub const THREAD_IDENTIFIER_INFO_COUNT = darwin.THREAD_IDENTIFIER_INFO_COUNT;

  /// Use `std.c.THREAD_NULL` from `std.c`. Defined as `darwin.THREAD_NULL`.
  pub const THREAD_NULL = darwin.THREAD_NULL;

  /// Use `std.c.THREAD_STATE_NONE` from `std.c`. Defined as `darwin.THREAD_STATE_NONE`.
  pub const THREAD_STATE_NONE = darwin.THREAD_STATE_NONE;

  /// Use `std.c.UL` from `std.c`. Defined as `darwin.UL`.
  pub const UL = darwin.UL;

  /// Use `std.c.VM` from `std.c`. Defined as `darwin.VM`.
  pub const VM = darwin.VM;

  /// Use `std.c._NSGetExecutablePath` from `std.c`. Defined as `darwin._NSGetExecutablePath`.
  pub const _NSGetExecutablePath = darwin._NSGetExecutablePath;

  /// Use `std.c.__getdirentries64` from `std.c`. Defined as `darwin.__getdirentries64`.
  pub const __getdirentries64 = darwin.__getdirentries64;

  /// Use `std.c.__ulock_wait` from `std.c`. Defined as `darwin.__ulock_wait`.
  pub const __ulock_wait = darwin.__ulock_wait;

  /// Use `std.c.__ulock_wait2` from `std.c`. Defined as `darwin.__ulock_wait2`.
  pub const __ulock_wait2 = darwin.__ulock_wait2;

  /// Use `std.c.__ulock_wake` from `std.c`. Defined as `darwin.__ulock_wake`.
  pub const __ulock_wake = darwin.__ulock_wake;

  /// Use `std.c._dyld_get_image_header` from `std.c`. Defined as `darwin._dyld_get_image_header`.
  pub const _dyld_get_image_header = darwin._dyld_get_image_header;

  /// Use `std.c._dyld_get_image_name` from `std.c`. Defined as `darwin._dyld_get_image_name`.
  pub const _dyld_get_image_name = darwin._dyld_get_image_name;

  /// Use `std.c._dyld_get_image_vmaddr_slide` from `std.c`. Defined as `darwin._dyld_get_image_vmaddr_slide`.
  pub const _dyld_get_image_vmaddr_slide = darwin._dyld_get_image_vmaddr_slide;

  /// Use `std.c._dyld_image_count` from `std.c`. Defined as `darwin._dyld_image_count`.
  pub const _dyld_image_count = darwin._dyld_image_count;

  /// Use `std.c._dyld_get_image_header_containing_address` from `std.c`. Defined as `darwin._dyld_get_image_header_containing_address`.
  pub const _dyld_get_image_header_containing_address = darwin._dyld_get_image_header_containing_address;

  /// Use `std.c.dyld_image_path_containing_address` from `std.c`. Defined as `darwin.dyld_image_path_containing_address`.
  pub const dyld_image_path_containing_address = darwin.dyld_image_path_containing_address;

  /// Use `std.c._host_page_size` from `std.c`. Defined as `darwin._host_page_size`.
  pub const _host_page_size = darwin._host_page_size;

  /// Use `std.c.boolean_t` from `std.c`. Defined as `darwin.boolean_t`.
  pub const boolean_t = darwin.boolean_t;

  /// Use `std.c.clock_get_time` from `std.c`. Defined as `darwin.clock_get_time`.
  pub const clock_get_time = darwin.clock_get_time;

  /// Use `std.c.clock_serv_t` from `std.c`. Defined as `darwin.clock_serv_t`.
  pub const clock_serv_t = darwin.clock_serv_t;

  /// Use `std.c.clock_res_t` from `std.c`. Defined as `darwin.clock_res_t`.
  pub const clock_res_t = darwin.clock_res_t;

  /// Use `std.c.dispatch` from `std.c`. Defined as `darwin.dispatch`.
  pub const dispatch = darwin.dispatch;

  /// Use `std.c.fcopyfile` from `std.c`. Defined as `darwin.fcopyfile`.
  pub const fcopyfile = darwin.fcopyfile;

  /// Use `std.c.renameatx_np` from `std.c`. Defined as `darwin.renameatx_np`.
  pub const renameatx_np = darwin.renameatx_np;

  /// Use `std.c.host_t` from `std.c`. Defined as `darwin.host_t`.
  pub const host_t = darwin.host_t;

  /// Use `std.c.integer_t` from `std.c`. Defined as `darwin.integer_t`.
  pub const integer_t = darwin.integer_t;

  /// Use `std.c.ipc_space_t` from `std.c`. Defined as `darwin.ipc_space_t`.
  pub const ipc_space_t = darwin.ipc_space_t;

  /// Use `std.c.ipc_space_port_t` from `std.c`. Defined as `darwin.ipc_space_port_t`.
  pub const ipc_space_port_t = darwin.ipc_space_port_t;

  /// Use `std.c.kern_return_t` from `std.c`. Defined as `darwin.kern_return_t`.
  pub const kern_return_t = darwin.kern_return_t;

  /// Use `std.c.vm_size_t` from `std.c`. Defined as `darwin.vm_size_t`.
  pub const vm_size_t = darwin.vm_size_t;

  /// Use `std.c.kevent64` from `std.c`. Defined as `darwin.kevent64`.
  pub const kevent64 = darwin.kevent64;

  /// Use `std.c.kevent64_s` from `std.c`. Defined as `darwin.kevent64_s`.
  pub const kevent64_s = darwin.kevent64_s;

  /// Use `std.c.mach_absolute_time` from `std.c`. Defined as `darwin.mach_absolute_time`.
  pub const mach_absolute_time = darwin.mach_absolute_time;

  /// Use `std.c.mach_continuous_time` from `std.c`. Defined as `darwin.mach_continuous_time`.
  pub const mach_continuous_time = darwin.mach_continuous_time;

  /// Use `std.c.mach_hdr` from `std.c`. Defined as `darwin.mach_hdr`.
  pub const mach_hdr = darwin.mach_hdr;

  /// Use `std.c.mach_host_self` from `std.c`. Defined as `darwin.mach_host_self`.
  pub const mach_host_self = darwin.mach_host_self;

  /// Use `std.c.mach_msg` from `std.c`. Defined as `darwin.mach_msg`.
  pub const mach_msg = darwin.mach_msg;

  /// Use `std.c.mach_msg_return_t` from `std.c`. Defined as `darwin.mach_msg_return_t`.
  pub const mach_msg_return_t = darwin.mach_msg_return_t;

  /// Use `std.c.mach_msg_type_number_t` from `std.c`. Defined as `darwin.mach_msg_type_number_t`.
  pub const mach_msg_type_number_t = darwin.mach_msg_type_number_t;

  /// Use `std.c.mach_port_allocate` from `std.c`. Defined as `darwin.mach_port_allocate`.
  pub const mach_port_allocate = darwin.mach_port_allocate;

  /// Use `std.c.mach_port_array_t` from `std.c`. Defined as `darwin.mach_port_array_t`.
  pub const mach_port_array_t = darwin.mach_port_array_t;

  /// Use `std.c.mach_port_deallocate` from `std.c`. Defined as `darwin.mach_port_deallocate`.
  pub const mach_port_deallocate = darwin.mach_port_deallocate;

  /// Use `std.c.mach_port_insert_right` from `std.c`. Defined as `darwin.mach_port_insert_right`.
  pub const mach_port_insert_right = darwin.mach_port_insert_right;

  /// Use `std.c.mach_port_name_t` from `std.c`. Defined as `darwin.mach_port_name_t`.
  pub const mach_port_name_t = darwin.mach_port_name_t;

  /// Use `std.c.mach_port_t` from `std.c`. Defined as `darwin.mach_port_t`.
  pub const mach_port_t = darwin.mach_port_t;

  /// Use `std.c.mach_task_basic_info` from `std.c`. Defined as `darwin.mach_task_basic_info`.
  pub const mach_task_basic_info = darwin.mach_task_basic_info;

  /// Use `std.c.mach_task_self` from `std.c`. Defined as `darwin.mach_task_self`.
  pub const mach_task_self = darwin.mach_task_self;

  /// Use `std.c.mach_timebase_info` from `std.c`. Defined as `darwin.mach_timebase_info`.
  pub const mach_timebase_info = darwin.mach_timebase_info;

  /// Use `std.c.mach_timebase_info_data` from `std.c`. Defined as `darwin.mach_timebase_info_data`.
  pub const mach_timebase_info_data = darwin.mach_timebase_info_data;

  /// Use `std.c.mach_timespec_t` from `std.c`. Defined as `darwin.mach_timespec_t`.
  pub const mach_timespec_t = darwin.mach_timespec_t;

  /// Use `std.c.mach_vm_address_t` from `std.c`. Defined as `darwin.mach_vm_address_t`.
  pub const mach_vm_address_t = darwin.mach_vm_address_t;

  /// Use `std.c.mach_vm_protect` from `std.c`. Defined as `darwin.mach_vm_protect`.
  pub const mach_vm_protect = darwin.mach_vm_protect;

  /// Use `std.c.mach_vm_read` from `std.c`. Defined as `darwin.mach_vm_read`.
  pub const mach_vm_read = darwin.mach_vm_read;

  /// Use `std.c.mach_vm_region` from `std.c`. Defined as `darwin.mach_vm_region`.
  pub const mach_vm_region = darwin.mach_vm_region;

  /// Use `std.c.mach_vm_region_recurse` from `std.c`. Defined as `darwin.mach_vm_region_recurse`.
  pub const mach_vm_region_recurse = darwin.mach_vm_region_recurse;

  /// Use `std.c.mach_vm_size_t` from `std.c`. Defined as `darwin.mach_vm_size_t`.
  pub const mach_vm_size_t = darwin.mach_vm_size_t;

  /// Use `std.c.mach_vm_write` from `std.c`. Defined as `darwin.mach_vm_write`.
  pub const mach_vm_write = darwin.mach_vm_write;

  /// Use `std.c.natural_t` from `std.c`. Defined as `darwin.natural_t`.
  pub const natural_t = darwin.natural_t;

  /// Use `std.c.os_log_create` from `std.c`. Defined as `darwin.os_log_create`.
  pub const os_log_create = darwin.os_log_create;

  /// Use `std.c.os_log_t` from `std.c`. Defined as `darwin.os_log_t`.
  pub const os_log_t = darwin.os_log_t;

  /// Use `std.c.os_log_type_enabled` from `std.c`. Defined as `darwin.os_log_type_enabled`.
  pub const os_log_type_enabled = darwin.os_log_type_enabled;

  /// Use `std.c.os_log_type_t` from `std.c`. Defined as `darwin.os_log_type_t`.
  pub const os_log_type_t = darwin.os_log_type_t;

  /// Use `std.c.os_signpost_enabled` from `std.c`. Defined as `darwin.os_signpost_enabled`.
  pub const os_signpost_enabled = darwin.os_signpost_enabled;

  /// Use `std.c.os_signpost_id_generate` from `std.c`. Defined as `darwin.os_signpost_id_generate`.
  pub const os_signpost_id_generate = darwin.os_signpost_id_generate;

  /// Use `std.c.os_signpost_id_make_with_pointer` from `std.c`. Defined as `darwin.os_signpost_id_make_with_pointer`.
  pub const os_signpost_id_make_with_pointer = darwin.os_signpost_id_make_with_pointer;

  /// Use `std.c.os_signpost_id_t` from `std.c`. Defined as `darwin.os_signpost_id_t`.
  pub const os_signpost_id_t = darwin.os_signpost_id_t;

  /// Use `std.c.os_signpost_interval_begin` from `std.c`. Defined as `darwin.os_signpost_interval_begin`.
  pub const os_signpost_interval_begin = darwin.os_signpost_interval_begin;

  /// Use `std.c.os_signpost_interval_end` from `std.c`. Defined as `darwin.os_signpost_interval_end`.
  pub const os_signpost_interval_end = darwin.os_signpost_interval_end;

  /// Use `std.c.os_unfair_lock` from `std.c`. Defined as `darwin.os_unfair_lock`.
  pub const os_unfair_lock = darwin.os_unfair_lock;

  /// Use `std.c.os_unfair_lock_assert_not_owner` from `std.c`. Defined as `darwin.os_unfair_lock_assert_not_owner`.
  pub const os_unfair_lock_assert_not_owner = darwin.os_unfair_lock_assert_not_owner;

  /// Use `std.c.os_unfair_lock_assert_owner` from `std.c`. Defined as `darwin.os_unfair_lock_assert_owner`.
  pub const os_unfair_lock_assert_owner = darwin.os_unfair_lock_assert_owner;

  /// Use `std.c.os_unfair_lock_lock` from `std.c`. Defined as `darwin.os_unfair_lock_lock`.
  pub const os_unfair_lock_lock = darwin.os_unfair_lock_lock;

  /// Use `std.c.os_unfair_lock_t` from `std.c`. Defined as `darwin.os_unfair_lock_t`.
  pub const os_unfair_lock_t = darwin.os_unfair_lock_t;

  /// Use `std.c.os_unfair_lock_trylock` from `std.c`. Defined as `darwin.os_unfair_lock_trylock`.
  pub const os_unfair_lock_trylock = darwin.os_unfair_lock_trylock;

  /// Use `std.c.os_unfair_lock_unlock` from `std.c`. Defined as `darwin.os_unfair_lock_unlock`.
  pub const os_unfair_lock_unlock = darwin.os_unfair_lock_unlock;

  /// Use `std.c.pid_for_task` from `std.c`. Defined as `darwin.pid_for_task`.
  pub const pid_for_task = darwin.pid_for_task;

  /// Use `std.c.posix_spawn` from `std.c`. Defined as `darwin.posix_spawn`.
  pub const posix_spawn = darwin.posix_spawn;

  /// Use `std.c.posix_spawn_file_actions_addchdir_np` from `std.c`. Defined as `darwin.posix_spawn_file_actions_addchdir_np`.
  pub const posix_spawn_file_actions_addchdir_np = darwin.posix_spawn_file_actions_addchdir_np;

  /// Use `std.c.posix_spawn_file_actions_addclose` from `std.c`. Defined as `darwin.posix_spawn_file_actions_addclose`.
  pub const posix_spawn_file_actions_addclose = darwin.posix_spawn_file_actions_addclose;

  /// Use `std.c.posix_spawn_file_actions_adddup2` from `std.c`. Defined as `darwin.posix_spawn_file_actions_adddup2`.
  pub const posix_spawn_file_actions_adddup2 = darwin.posix_spawn_file_actions_adddup2;

  /// Use `std.c.posix_spawn_file_actions_addfchdir_np` from `std.c`. Defined as `darwin.posix_spawn_file_actions_addfchdir_np`.
  pub const posix_spawn_file_actions_addfchdir_np = darwin.posix_spawn_file_actions_addfchdir_np;

  /// Use `std.c.posix_spawn_file_actions_addinherit_np` from `std.c`. Defined as `darwin.posix_spawn_file_actions_addinherit_np`.
  pub const posix_spawn_file_actions_addinherit_np = darwin.posix_spawn_file_actions_addinherit_np;

  /// Use `std.c.posix_spawn_file_actions_addopen` from `std.c`. Defined as `darwin.posix_spawn_file_actions_addopen`.
  pub const posix_spawn_file_actions_addopen = darwin.posix_spawn_file_actions_addopen;

  /// Use `std.c.posix_spawn_file_actions_destroy` from `std.c`. Defined as `darwin.posix_spawn_file_actions_destroy`.
  pub const posix_spawn_file_actions_destroy = darwin.posix_spawn_file_actions_destroy;

  /// Use `std.c.posix_spawn_file_actions_init` from `std.c`. Defined as `darwin.posix_spawn_file_actions_init`.
  pub const posix_spawn_file_actions_init = darwin.posix_spawn_file_actions_init;

  /// Use `std.c.posix_spawn_file_actions_t` from `std.c`. Defined as `darwin.posix_spawn_file_actions_t`.
  pub const posix_spawn_file_actions_t = darwin.posix_spawn_file_actions_t;

  /// Use `std.c.posix_spawnattr_destroy` from `std.c`. Defined as `darwin.posix_spawnattr_destroy`.
  pub const posix_spawnattr_destroy = darwin.posix_spawnattr_destroy;

  /// Use `std.c.posix_spawnattr_getflags` from `std.c`. Defined as `darwin.posix_spawnattr_getflags`.
  pub const posix_spawnattr_getflags = darwin.posix_spawnattr_getflags;

  /// Use `std.c.posix_spawnattr_getpgroup` from `std.c`. Defined as `darwin.posix_spawnattr_getpgroup`.
  pub const posix_spawnattr_getpgroup = darwin.posix_spawnattr_getpgroup;

  /// Use `std.c.posix_spawnattr_init` from `std.c`. Defined as `darwin.posix_spawnattr_init`.
  pub const posix_spawnattr_init = darwin.posix_spawnattr_init;

  /// Use `std.c.posix_spawnattr_setflags` from `std.c`. Defined as `darwin.posix_spawnattr_setflags`.
  pub const posix_spawnattr_setflags = darwin.posix_spawnattr_setflags;

  /// Use `std.c.posix_spawnattr_setpgroup` from `std.c`. Defined as `darwin.posix_spawnattr_setpgroup`.
  pub const posix_spawnattr_setpgroup = darwin.posix_spawnattr_setpgroup;

  /// Use `std.c.posix_spawnattr_t` from `std.c`. Defined as `darwin.posix_spawnattr_t`.
  pub const posix_spawnattr_t = darwin.posix_spawnattr_t;

  /// Use `std.c.posix_spawnp` from `std.c`. Defined as `darwin.posix_spawnp`.
  pub const posix_spawnp = darwin.posix_spawnp;

  /// Use `std.c.pthread_attr_get_qos_class_np` from `std.c`. Defined as `darwin.pthread_attr_get_qos_class_np`.
  pub const pthread_attr_get_qos_class_np = darwin.pthread_attr_get_qos_class_np;

  /// Use `std.c.pthread_attr_set_qos_class_np` from `std.c`. Defined as `darwin.pthread_attr_set_qos_class_np`.
  pub const pthread_attr_set_qos_class_np = darwin.pthread_attr_set_qos_class_np;

  /// Use `std.c.pthread_get_qos_class_np` from `std.c`. Defined as `darwin.pthread_get_qos_class_np`.
  pub const pthread_get_qos_class_np = darwin.pthread_get_qos_class_np;

  /// Use `std.c.pthread_set_qos_class_self_np` from `std.c`. Defined as `darwin.pthread_set_qos_class_self_np`.
  pub const pthread_set_qos_class_self_np = darwin.pthread_set_qos_class_self_np;

  /// Use `std.c.qos_class_t` from `std.c`. Defined as `darwin.qos_class_t`.
  pub const qos_class_t = darwin.qos_class_t;

  /// Use `std.c.task_flavor_t` from `std.c`. Defined as `darwin.task_flavor_t`.
  pub const task_flavor_t = darwin.task_flavor_t;

  /// Use `std.c.task_for_pid` from `std.c`. Defined as `darwin.task_for_pid`.
  pub const task_for_pid = darwin.task_for_pid;

  /// Use `std.c.task_get_exception_ports` from `std.c`. Defined as `darwin.task_get_exception_ports`.
  pub const task_get_exception_ports = darwin.task_get_exception_ports;

  /// Use `std.c.task_info` from `std.c`. Defined as `darwin.task_info`.
  pub const task_info = darwin.task_info;

  /// Use `std.c.task_info_t` from `std.c`. Defined as `darwin.task_info_t`.
  pub const task_info_t = darwin.task_info_t;

  /// Use `std.c.task_name_t` from `std.c`. Defined as `darwin.task_name_t`.
  pub const task_name_t = darwin.task_name_t;

  /// Use `std.c.task_resume` from `std.c`. Defined as `darwin.task_resume`.
  pub const task_resume = darwin.task_resume;

  /// Use `std.c.task_set_exception_ports` from `std.c`. Defined as `darwin.task_set_exception_ports`.
  pub const task_set_exception_ports = darwin.task_set_exception_ports;

  /// Use `std.c.task_suspend` from `std.c`. Defined as `darwin.task_suspend`.
  pub const task_suspend = darwin.task_suspend;

  /// Use `std.c.task_threads` from `std.c`. Defined as `darwin.task_threads`.
  pub const task_threads = darwin.task_threads;

  /// Use `std.c.task_vm_info_data_t` from `std.c`. Defined as `darwin.task_vm_info_data_t`.
  pub const task_vm_info_data_t = darwin.task_vm_info_data_t;

  /// Use `std.c.thread_basic_info` from `std.c`. Defined as `darwin.thread_basic_info`.
  pub const thread_basic_info = darwin.thread_basic_info;

  /// Use `std.c.thread_get_state` from `std.c`. Defined as `darwin.thread_get_state`.
  pub const thread_get_state = darwin.thread_get_state;

  /// Use `std.c.thread_identifier_info` from `std.c`. Defined as `darwin.thread_identifier_info`.
  pub const thread_identifier_info = darwin.thread_identifier_info;

  /// Use `std.c.thread_info` from `std.c`. Defined as `darwin.thread_info`.
  pub const thread_info = darwin.thread_info;

  /// Use `std.c.thread_info_t` from `std.c`. Defined as `darwin.thread_info_t`.
  pub const thread_info_t = darwin.thread_info_t;

  /// Use `std.c.thread_resume` from `std.c`. Defined as `darwin.thread_resume`.
  pub const thread_resume = darwin.thread_resume;

  /// Use `std.c.thread_set_state` from `std.c`. Defined as `darwin.thread_set_state`.
  pub const thread_set_state = darwin.thread_set_state;

  /// Use `std.c.vm_address_t` from `std.c`. Defined as `darwin.vm_address_t`.
  pub const vm_address_t = darwin.vm_address_t;

  /// Use `std.c.vm_deallocate` from `std.c`. Defined as `darwin.vm_deallocate`.
  pub const vm_deallocate = darwin.vm_deallocate;

  /// Use `std.c.vm_machine_attribute` from `std.c`. Defined as `darwin.vm_machine_attribute`.
  pub const vm_machine_attribute = darwin.vm_machine_attribute;

  /// Use `std.c.vm_machine_attribute_t` from `std.c`. Defined as `darwin.vm_machine_attribute_t`.
  pub const vm_machine_attribute_t = darwin.vm_machine_attribute_t;

  /// Use `std.c.vm_machine_attribute_val_t` from `std.c`. Defined as `darwin.vm_machine_attribute_val_t`.
  pub const vm_machine_attribute_val_t = darwin.vm_machine_attribute_val_t;

  /// Use `std.c.vm_map_t` from `std.c`. Defined as `darwin.vm_map_t`.
  pub const vm_map_t = darwin.vm_map_t;

  /// Use `std.c.vm_offset_t` from `std.c`. Defined as `darwin.vm_offset_t`.
  pub const vm_offset_t = darwin.vm_offset_t;

  /// Use `std.c.vm_prot_t` from `std.c`. Defined as `darwin.vm_prot_t`.
  pub const vm_prot_t = darwin.vm_prot_t;

  /// Use `std.c.vm_region_basic_info_64` from `std.c`. Defined as `darwin.vm_region_basic_info_64`.
  pub const vm_region_basic_info_64 = darwin.vm_region_basic_info_64;

  /// Use `std.c.vm_region_extended_info` from `std.c`. Defined as `darwin.vm_region_extended_info`.
  pub const vm_region_extended_info = darwin.vm_region_extended_info;

  /// Use `std.c.vm_region_info_t` from `std.c`. Defined as `darwin.vm_region_info_t`.
  pub const vm_region_info_t = darwin.vm_region_info_t;

  /// Use `std.c.vm_region_recurse_info_t` from `std.c`. Defined as `darwin.vm_region_recurse_info_t`.
  pub const vm_region_recurse_info_t = darwin.vm_region_recurse_info_t;

  /// Use `std.c.vm_region_submap_info_64` from `std.c`. Defined as `darwin.vm_region_submap_info_64`.
  pub const vm_region_submap_info_64 = darwin.vm_region_submap_info_64;

  /// Use `std.c.vm_region_submap_short_info_64` from `std.c`. Defined as `darwin.vm_region_submap_short_info_64`.
  pub const vm_region_submap_short_info_64 = darwin.vm_region_submap_short_info_64;

  /// Use `std.c.vm_region_top_info` from `std.c`. Defined as `darwin.vm_region_top_info`.
  pub const vm_region_top_info = darwin.vm_region_top_info;

  /// Use `std.c.exception_behavior_array_t` from `std.c`. Defined as `darwin.exception_behavior_array_t`.
  pub const exception_behavior_array_t = darwin.exception_behavior_array_t;

  /// Use `std.c.exception_behavior_t` from `std.c`. Defined as `darwin.exception_behavior_t`.
  pub const exception_behavior_t = darwin.exception_behavior_t;

  /// Use `std.c.exception_data_t` from `std.c`. Defined as `darwin.exception_data_t`.
  pub const exception_data_t = darwin.exception_data_t;

  /// Use `std.c.exception_data_type_t` from `std.c`. Defined as `darwin.exception_data_type_t`.
  pub const exception_data_type_t = darwin.exception_data_type_t;

  /// Use `std.c.exception_flavor_array_t` from `std.c`. Defined as `darwin.exception_flavor_array_t`.
  pub const exception_flavor_array_t = darwin.exception_flavor_array_t;

  /// Use `std.c.exception_handler_array_t` from `std.c`. Defined as `darwin.exception_handler_array_t`.
  pub const exception_handler_array_t = darwin.exception_handler_array_t;

  /// Use `std.c.exception_handler_t` from `std.c`. Defined as `darwin.exception_handler_t`.
  pub const exception_handler_t = darwin.exception_handler_t;

  /// Use `std.c.exception_mask_array_t` from `std.c`. Defined as `darwin.exception_mask_array_t`.
  pub const exception_mask_array_t = darwin.exception_mask_array_t;

  /// Use `std.c.exception_mask_t` from `std.c`. Defined as `darwin.exception_mask_t`.
  pub const exception_mask_t = darwin.exception_mask_t;

  /// Use `std.c.exception_port_array_t` from `std.c`. Defined as `darwin.exception_port_array_t`.
  pub const exception_port_array_t = darwin.exception_port_array_t;

  /// Use `std.c.exception_port_t` from `std.c`. Defined as `darwin.exception_port_t`.
  pub const exception_port_t = darwin.exception_port_t;

  /// Use `std.c.exception_type_t` from `std.c`. Defined as `darwin.exception_type_t`.
  pub const exception_type_t = darwin.exception_type_t;

  /// Use `std.c.mach_exception_data_t` from `std.c`. Defined as `darwin.mach_exception_data_t`.
  pub const mach_exception_data_t = darwin.mach_exception_data_t;

  /// Use `std.c.mach_exception_data_type_t` from `std.c`. Defined as `darwin.mach_exception_data_type_t`.
  pub const mach_exception_data_type_t = darwin.mach_exception_data_type_t;

  /// Use `std.c.mach_msg_bits_t` from `std.c`. Defined as `darwin.mach_msg_bits_t`.
  pub const mach_msg_bits_t = darwin.mach_msg_bits_t;

  /// Use `std.c.mach_msg_id_t` from `std.c`. Defined as `darwin.mach_msg_id_t`.
  pub const mach_msg_id_t = darwin.mach_msg_id_t;

  /// Use `std.c.mach_msg_header_t` from `std.c`. Defined as `darwin.mach_msg_header_t`.
  pub const mach_msg_header_t = darwin.mach_msg_header_t;

  /// Use `std.c.mach_msg_option_t` from `std.c`. Defined as `darwin.mach_msg_option_t`.
  pub const mach_msg_option_t = darwin.mach_msg_option_t;

  /// Use `std.c.mach_msg_size_t` from `std.c`. Defined as `darwin.mach_msg_size_t`.
  pub const mach_msg_size_t = darwin.mach_msg_size_t;

  /// Use `std.c.mach_msg_timeout_t` from `std.c`. Defined as `darwin.mach_msg_timeout_t`.
  pub const mach_msg_timeout_t = darwin.mach_msg_timeout_t;

  /// Use `std.c.mach_msg_type_name_t` from `std.c`. Defined as `darwin.mach_msg_type_name_t`.
  pub const mach_msg_type_name_t = darwin.mach_msg_type_name_t;

  /// Use `std.c.mach_port_right_t` from `std.c`. Defined as `darwin.mach_port_right_t`.
  pub const mach_port_right_t = darwin.mach_port_right_t;

  /// Use `std.c.memory_object_offset_t` from `std.c`. Defined as `darwin.memory_object_offset_t`.
  pub const memory_object_offset_t = darwin.memory_object_offset_t;

  /// Use `std.c.policy_t` from `std.c`. Defined as `darwin.policy_t`.
  pub const policy_t = darwin.policy_t;

  /// Use `std.c.task_policy_flavor_t` from `std.c`. Defined as `darwin.task_policy_flavor_t`.
  pub const task_policy_flavor_t = darwin.task_policy_flavor_t;

  /// Use `std.c.task_policy_t` from `std.c`. Defined as `darwin.task_policy_t`.
  pub const task_policy_t = darwin.task_policy_t;

  /// Use `std.c.task_read_t` from `std.c`. Defined as `darwin.task_read_t`.
  pub const task_read_t = darwin.task_read_t;

  /// Use `std.c.task_t` from `std.c`. Defined as `darwin.task_t`.
  pub const task_t = darwin.task_t;

  /// Use `std.c.thread_act_t` from `std.c`. Defined as `darwin.thread_act_t`.
  pub const thread_act_t = darwin.thread_act_t;

  /// Use `std.c.thread_flavor_t` from `std.c`. Defined as `darwin.thread_flavor_t`.
  pub const thread_flavor_t = darwin.thread_flavor_t;

  /// Use `std.c.thread_port_t` from `std.c`. Defined as `darwin.thread_port_t`.
  pub const thread_port_t = darwin.thread_port_t;

  /// Use `std.c.thread_state_flavor_t` from `std.c`. Defined as `darwin.thread_state_flavor_t`.
  pub const thread_state_flavor_t = darwin.thread_state_flavor_t;

  /// Use `std.c.thread_state_t` from `std.c`. Defined as `darwin.thread_state_t`.
  pub const thread_state_t = darwin.thread_state_t;

  /// Use `std.c.thread_t` from `std.c`. Defined as `darwin.thread_t`.
  pub const thread_t = darwin.thread_t;

  /// Use `std.c.time_value_t` from `std.c`. Defined as `darwin.time_value_t`.
  pub const time_value_t = darwin.time_value_t;

  /// Use `std.c.vm32_object_id_t` from `std.c`. Defined as `darwin.vm32_object_id_t`.
  pub const vm32_object_id_t = darwin.vm32_object_id_t;

  /// Use `std.c.vm_behavior_t` from `std.c`. Defined as `darwin.vm_behavior_t`.
  pub const vm_behavior_t = darwin.vm_behavior_t;

  /// Use `std.c.vm_inherit_t` from `std.c`. Defined as `darwin.vm_inherit_t`.
  pub const vm_inherit_t = darwin.vm_inherit_t;

  /// Use `std.c.vm_map_read_t` from `std.c`. Defined as `darwin.vm_map_read_t`.
  pub const vm_map_read_t = darwin.vm_map_read_t;

  /// Use `std.c.vm_object_id_t` from `std.c`. Defined as `darwin.vm_object_id_t`.
  pub const vm_object_id_t = darwin.vm_object_id_t;

  /// Use `std.c.vm_region_flavor_t` from `std.c`. Defined as `darwin.vm_region_flavor_t`.
  pub const vm_region_flavor_t = darwin.vm_region_flavor_t;

  /// Use `std.c._ksiginfo` from `std.c`. Defined as `netbsd._ksiginfo`.
  pub const _ksiginfo = netbsd._ksiginfo;

  /// Use `std.c._lwp_self` from `std.c`. Defined as `netbsd._lwp_self`.
  pub const _lwp_self = netbsd._lwp_self;

  /// Use `std.c._lwp_park` from `std.c`. Defined as `netbsd.___lwp_park60`.
  pub const _lwp_park = netbsd.___lwp_park60;

  /// Use `std.c._lwp_unpark` from `std.c`. Defined as `netbsd._lwp_unpark`.
  pub const _lwp_unpark = netbsd._lwp_unpark;

  /// Use `std.c._lwp_unpark_all` from `std.c`. Defined as `netbsd._lwp_unpark_all`.
  pub const _lwp_unpark_all = netbsd._lwp_unpark_all;

  /// Use `std.c.lwpid_t` from `std.c`. Defined as `netbsd.lwpid_t`.
  pub const lwpid_t = netbsd.lwpid_t;

  /// Use `std.c.lwp_gettid` from `std.c`. Defined as `dragonfly.lwp_gettid`.
  pub const lwp_gettid = dragonfly.lwp_gettid;

  /// Use `std.c.umtx_sleep` from `std.c`. Defined as `dragonfly.umtx_sleep`.
  pub const umtx_sleep = dragonfly.umtx_sleep;

  /// Use `std.c.umtx_wakeup` from `std.c`. Defined as `dragonfly.umtx_wakeup`.
  pub const umtx_wakeup = dragonfly.umtx_wakeup;

  /// Use `std.c.PERF_EVENT` from `std.c`. Defined as `serenity.PERF_EVENT`.
  pub const PERF_EVENT = serenity.PERF_EVENT;

  /// Use `std.c.disown` from `std.c`. Defined as `serenity.disown`.
  pub const disown = serenity.disown;

  /// Use `std.c.profiling_enable` from `std.c`. Defined as `serenity.profiling_enable`.
  pub const profiling_enable = serenity.profiling_enable;

  /// Use `std.c.profiling_disable` from `std.c`. Defined as `serenity.profiling_disable`.
  pub const profiling_disable = serenity.profiling_disable;

  /// Use `std.c.profiling_free_buffer` from `std.c`. Defined as `serenity.profiling_free_buffer`.
  pub const profiling_free_buffer = serenity.profiling_free_buffer;

  /// Use `std.c.purge` from `std.c`. Defined as `serenity.purge`.
  pub const purge = serenity.purge;

  /// Use `std.c.perf_event` from `std.c`. Defined as `serenity.perf_event`.
  pub const perf_event = serenity.perf_event;

  /// Use `std.c.perf_register_string` from `std.c`. Defined as `serenity.perf_register_string`.
  pub const perf_register_string = serenity.perf_register_string;

  /// Use `std.c.get_stack_bounds` from `std.c`. Defined as `serenity.get_stack_bounds`.
  pub const get_stack_bounds = serenity.get_stack_bounds;

  /// Use `std.c.anon_create` from `std.c`. Defined as `serenity.anon_create`.
  pub const anon_create = serenity.anon_create;

  /// Use `std.c.getkeymap` from `std.c`. Defined as `serenity.getkeymap`.
  pub const getkeymap = serenity.getkeymap;

  /// Use `std.c.setkeymap` from `std.c`. Defined as `serenity.setkeymap`.
  pub const setkeymap = serenity.setkeymap;
};
