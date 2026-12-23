const std = @import("std");

/// Access `std.os.emscripten` after `const std = @import("std");`.
pub const emscripten = struct {

  /// Use `std.os.emscripten.FILE` from `std.os.emscripten`. Defined as `c.FILE`.
  pub const FILE = c.FILE;

  /// Use `std.os.emscripten.PF` from `std.os.emscripten`. Defined as `linux.PF`.
  pub const PF = linux.PF;

  /// Use `std.os.emscripten.AF` from `std.os.emscripten`. Defined as `linux.AF`.
  pub const AF = linux.AF;

  /// Use `std.os.emscripten.CLOCK` from `std.os.emscripten`. Defined as `linux.CLOCK`.
  pub const CLOCK = linux.CLOCK;

  /// Use `std.os.emscripten.CPU_SETSIZE` from `std.os.emscripten`. Defined as `128`.
  pub const CPU_SETSIZE = 128;

  /// Use `std.os.emscripten.cpu_set_t` from `std.os.emscripten`. Defined as `[CPU_SETSIZE / @sizeOf(usize)]usize`.
  pub const cpu_set_t = [CPU_SETSIZE / @sizeOf(usize)]usize;

  /// Use `std.os.emscripten.cpu_count_t` from `std.os.emscripten`. Defined as `@Int(.unsigned, std.math.log2(CPU_SETSIZE * 8))`.
  pub const cpu_count_t = @Int(.unsigned, std.math.log2(CPU_SETSIZE * 8));

  /// Call `std.os.emscripten.CPU_COUNT(set: cpu_set_t)`. The result type is `cpu_count_t`.
  pub fn CPU_COUNT(set: cpu_set_t) cpu_count_t { unreachable; }

  /// The `std.os.emscripten.E` enum in `std.os.emscripten`.
  pub const E = enum {

    /// Use `.SUCCESS` when a `std.os.emscripten.E` value is expected.
    SUCCESS,

    /// Use `.ACCES` when a `std.os.emscripten.E` value is expected.
    ACCES,

    /// Use `.ADDRINUSE` when a `std.os.emscripten.E` value is expected.
    ADDRINUSE,

    /// Use `.ADDRNOTAVAIL` when a `std.os.emscripten.E` value is expected.
    ADDRNOTAVAIL,

    /// Use `.AFNOSUPPORT` when a `std.os.emscripten.E` value is expected.
    AFNOSUPPORT,

    /// This is also the error code used for `WOULDBLOCK`.
    AGAIN,

    /// Use `.ALREADY` when a `std.os.emscripten.E` value is expected.
    ALREADY,

    /// Use `.BADF` when a `std.os.emscripten.E` value is expected.
    BADF,

    /// Use `.BADMSG` when a `std.os.emscripten.E` value is expected.
    BADMSG,

    /// Use `.BUSY` when a `std.os.emscripten.E` value is expected.
    BUSY,

    /// Use `.CANCELED` when a `std.os.emscripten.E` value is expected.
    CANCELED,

    /// Use `.CHILD` when a `std.os.emscripten.E` value is expected.
    CHILD,

    /// Use `.CONNABORTED` when a `std.os.emscripten.E` value is expected.
    CONNABORTED,

    /// Use `.CONNREFUSED` when a `std.os.emscripten.E` value is expected.
    CONNREFUSED,

    /// Use `.CONNRESET` when a `std.os.emscripten.E` value is expected.
    CONNRESET,

    /// Use `.DEADLK` when a `std.os.emscripten.E` value is expected.
    DEADLK,

    /// Use `.DESTADDRREQ` when a `std.os.emscripten.E` value is expected.
    DESTADDRREQ,

    /// Use `.DOM` when a `std.os.emscripten.E` value is expected.
    DOM,

    /// Use `.DQUOT` when a `std.os.emscripten.E` value is expected.
    DQUOT,

    /// Use `.EXIST` when a `std.os.emscripten.E` value is expected.
    EXIST,

    /// Use `.FAULT` when a `std.os.emscripten.E` value is expected.
    FAULT,

    /// Use `.FBIG` when a `std.os.emscripten.E` value is expected.
    FBIG,

    /// Use `.HOSTUNREACH` when a `std.os.emscripten.E` value is expected.
    HOSTUNREACH,

    /// Use `.IDRM` when a `std.os.emscripten.E` value is expected.
    IDRM,

    /// Use `.ILSEQ` when a `std.os.emscripten.E` value is expected.
    ILSEQ,

    /// Use `.INPROGRESS` when a `std.os.emscripten.E` value is expected.
    INPROGRESS,

    /// Use `.INTR` when a `std.os.emscripten.E` value is expected.
    INTR,

    /// Use `.INVAL` when a `std.os.emscripten.E` value is expected.
    INVAL,

    /// Use `.IO` when a `std.os.emscripten.E` value is expected.
    IO,

    /// Use `.ISCONN` when a `std.os.emscripten.E` value is expected.
    ISCONN,

    /// Use `.ISDIR` when a `std.os.emscripten.E` value is expected.
    ISDIR,

    /// Use `.LOOP` when a `std.os.emscripten.E` value is expected.
    LOOP,

    /// Use `.MFILE` when a `std.os.emscripten.E` value is expected.
    MFILE,

    /// Use `.MLINK` when a `std.os.emscripten.E` value is expected.
    MLINK,

    /// Use `.MSGSIZE` when a `std.os.emscripten.E` value is expected.
    MSGSIZE,

    /// Use `.MULTIHOP` when a `std.os.emscripten.E` value is expected.
    MULTIHOP,

    /// Use `.NAMETOOLONG` when a `std.os.emscripten.E` value is expected.
    NAMETOOLONG,

    /// Use `.NETDOWN` when a `std.os.emscripten.E` value is expected.
    NETDOWN,

    /// Use `.NETRESET` when a `std.os.emscripten.E` value is expected.
    NETRESET,

    /// Use `.NETUNREACH` when a `std.os.emscripten.E` value is expected.
    NETUNREACH,

    /// Use `.NFILE` when a `std.os.emscripten.E` value is expected.
    NFILE,

    /// Use `.NOBUFS` when a `std.os.emscripten.E` value is expected.
    NOBUFS,

    /// Use `.NODEV` when a `std.os.emscripten.E` value is expected.
    NODEV,

    /// Use `.NOENT` when a `std.os.emscripten.E` value is expected.
    NOENT,

    /// Use `.NOEXEC` when a `std.os.emscripten.E` value is expected.
    NOEXEC,

    /// Use `.NOLCK` when a `std.os.emscripten.E` value is expected.
    NOLCK,

    /// Use `.NOLINK` when a `std.os.emscripten.E` value is expected.
    NOLINK,

    /// Use `.NOMEM` when a `std.os.emscripten.E` value is expected.
    NOMEM,

    /// Use `.NOMSG` when a `std.os.emscripten.E` value is expected.
    NOMSG,

    /// Use `.NOPROTOOPT` when a `std.os.emscripten.E` value is expected.
    NOPROTOOPT,

    /// Use `.NOSPC` when a `std.os.emscripten.E` value is expected.
    NOSPC,

    /// Use `.NOSYS` when a `std.os.emscripten.E` value is expected.
    NOSYS,

    /// Use `.NOTCONN` when a `std.os.emscripten.E` value is expected.
    NOTCONN,

    /// Use `.NOTDIR` when a `std.os.emscripten.E` value is expected.
    NOTDIR,

    /// Use `.NOTEMPTY` when a `std.os.emscripten.E` value is expected.
    NOTEMPTY,

    /// Use `.NOTRECOVERABLE` when a `std.os.emscripten.E` value is expected.
    NOTRECOVERABLE,

    /// Use `.NOTSOCK` when a `std.os.emscripten.E` value is expected.
    NOTSOCK,

    /// This is also the code used for `NOTSUP`.
    OPNOTSUPP,

    /// Use `.NOTTY` when a `std.os.emscripten.E` value is expected.
    NOTTY,

    /// Use `.NXIO` when a `std.os.emscripten.E` value is expected.
    NXIO,

    /// Use `.OVERFLOW` when a `std.os.emscripten.E` value is expected.
    OVERFLOW,

    /// Use `.OWNERDEAD` when a `std.os.emscripten.E` value is expected.
    OWNERDEAD,

    /// Use `.PERM` when a `std.os.emscripten.E` value is expected.
    PERM,

    /// Use `.PIPE` when a `std.os.emscripten.E` value is expected.
    PIPE,

    /// Use `.PROTO` when a `std.os.emscripten.E` value is expected.
    PROTO,

    /// Use `.PROTONOSUPPORT` when a `std.os.emscripten.E` value is expected.
    PROTONOSUPPORT,

    /// Use `.PROTOTYPE` when a `std.os.emscripten.E` value is expected.
    PROTOTYPE,

    /// Use `.RANGE` when a `std.os.emscripten.E` value is expected.
    RANGE,

    /// Use `.ROFS` when a `std.os.emscripten.E` value is expected.
    ROFS,

    /// Use `.SPIPE` when a `std.os.emscripten.E` value is expected.
    SPIPE,

    /// Use `.SRCH` when a `std.os.emscripten.E` value is expected.
    SRCH,

    /// Use `.STALE` when a `std.os.emscripten.E` value is expected.
    STALE,

    /// Use `.TIMEDOUT` when a `std.os.emscripten.E` value is expected.
    TIMEDOUT,

    /// Use `.TXTBSY` when a `std.os.emscripten.E` value is expected.
    TXTBSY,

    /// Use `.XDEV` when a `std.os.emscripten.E` value is expected.
    XDEV,

    /// Use `.NOTCAPABLE` when a `std.os.emscripten.E` value is expected.
    NOTCAPABLE,

    /// Use `.ENOSTR` when a `std.os.emscripten.E` value is expected.
    ENOSTR,

    /// Use `.EBFONT` when a `std.os.emscripten.E` value is expected.
    EBFONT,

    /// Use `.EBADSLT` when a `std.os.emscripten.E` value is expected.
    EBADSLT,

    /// Use `.EBADRQC` when a `std.os.emscripten.E` value is expected.
    EBADRQC,

    /// Use `.ENOANO` when a `std.os.emscripten.E` value is expected.
    ENOANO,

    /// Use `.ENOTBLK` when a `std.os.emscripten.E` value is expected.
    ENOTBLK,

    /// Use `.ECHRNG` when a `std.os.emscripten.E` value is expected.
    ECHRNG,

    /// Use `.EL3HLT` when a `std.os.emscripten.E` value is expected.
    EL3HLT,

    /// Use `.EL3RST` when a `std.os.emscripten.E` value is expected.
    EL3RST,

    /// Use `.ELNRNG` when a `std.os.emscripten.E` value is expected.
    ELNRNG,

    /// Use `.EUNATCH` when a `std.os.emscripten.E` value is expected.
    EUNATCH,

    /// Use `.ENOCSI` when a `std.os.emscripten.E` value is expected.
    ENOCSI,

    /// Use `.EL2HLT` when a `std.os.emscripten.E` value is expected.
    EL2HLT,

    /// Use `.EBADE` when a `std.os.emscripten.E` value is expected.
    EBADE,

    /// Use `.EBADR` when a `std.os.emscripten.E` value is expected.
    EBADR,

    /// Use `.EXFULL` when a `std.os.emscripten.E` value is expected.
    EXFULL,

    /// Use `.ENODATA` when a `std.os.emscripten.E` value is expected.
    ENODATA,

    /// Use `.ETIME` when a `std.os.emscripten.E` value is expected.
    ETIME,

    /// Use `.ENOSR` when a `std.os.emscripten.E` value is expected.
    ENOSR,

    /// Use `.ENONET` when a `std.os.emscripten.E` value is expected.
    ENONET,

    /// Use `.ENOPKG` when a `std.os.emscripten.E` value is expected.
    ENOPKG,

    /// Use `.EREMOTE` when a `std.os.emscripten.E` value is expected.
    EREMOTE,

    /// Use `.EADV` when a `std.os.emscripten.E` value is expected.
    EADV,

    /// Use `.ESRMNT` when a `std.os.emscripten.E` value is expected.
    ESRMNT,

    /// Use `.ECOMM` when a `std.os.emscripten.E` value is expected.
    ECOMM,

    /// Use `.EDOTDOT` when a `std.os.emscripten.E` value is expected.
    EDOTDOT,

    /// Use `.ENOTUNIQ` when a `std.os.emscripten.E` value is expected.
    ENOTUNIQ,

    /// Use `.EBADFD` when a `std.os.emscripten.E` value is expected.
    EBADFD,

    /// Use `.EREMCHG` when a `std.os.emscripten.E` value is expected.
    EREMCHG,

    /// Use `.ELIBACC` when a `std.os.emscripten.E` value is expected.
    ELIBACC,

    /// Use `.ELIBBAD` when a `std.os.emscripten.E` value is expected.
    ELIBBAD,

    /// Use `.ELIBSCN` when a `std.os.emscripten.E` value is expected.
    ELIBSCN,

    /// Use `.ELIBMAX` when a `std.os.emscripten.E` value is expected.
    ELIBMAX,

    /// Use `.ELIBEXEC` when a `std.os.emscripten.E` value is expected.
    ELIBEXEC,

    /// Use `.ERESTART` when a `std.os.emscripten.E` value is expected.
    ERESTART,

    /// Use `.ESTRPIPE` when a `std.os.emscripten.E` value is expected.
    ESTRPIPE,

    /// Use `.EUSERS` when a `std.os.emscripten.E` value is expected.
    EUSERS,

    /// Use `.ESOCKTNOSUPPORT` when a `std.os.emscripten.E` value is expected.
    ESOCKTNOSUPPORT,

    /// Use `.EOPNOTSUPP` when a `std.os.emscripten.E` value is expected.
    EOPNOTSUPP,

    /// Use `.EPFNOSUPPORT` when a `std.os.emscripten.E` value is expected.
    EPFNOSUPPORT,

    /// Use `.ESHUTDOWN` when a `std.os.emscripten.E` value is expected.
    ESHUTDOWN,

    /// Use `.ETOOMANYREFS` when a `std.os.emscripten.E` value is expected.
    ETOOMANYREFS,

    /// Use `.EHOSTDOWN` when a `std.os.emscripten.E` value is expected.
    EHOSTDOWN,

    /// Use `.EUCLEAN` when a `std.os.emscripten.E` value is expected.
    EUCLEAN,

    /// Use `.ENOTNAM` when a `std.os.emscripten.E` value is expected.
    ENOTNAM,

    /// Use `.ENAVAIL` when a `std.os.emscripten.E` value is expected.
    ENAVAIL,

    /// Use `.EISNAM` when a `std.os.emscripten.E` value is expected.
    EISNAM,

    /// Use `.EREMOTEIO` when a `std.os.emscripten.E` value is expected.
    EREMOTEIO,

    /// Use `.ENOMEDIUM` when a `std.os.emscripten.E` value is expected.
    ENOMEDIUM,

    /// Use `.EMEDIUMTYPE` when a `std.os.emscripten.E` value is expected.
    EMEDIUMTYPE,

    /// Use `.ENOKEY` when a `std.os.emscripten.E` value is expected.
    ENOKEY,

    /// Use `.EKEYEXPIRED` when a `std.os.emscripten.E` value is expected.
    EKEYEXPIRED,

    /// Use `.EKEYREVOKED` when a `std.os.emscripten.E` value is expected.
    EKEYREVOKED,

    /// Use `.EKEYREJECTED` when a `std.os.emscripten.E` value is expected.
    EKEYREJECTED,

    /// Use `.ERFKILL` when a `std.os.emscripten.E` value is expected.
    ERFKILL,

    /// Use `.EHWPOISON` when a `std.os.emscripten.E` value is expected.
    EHWPOISON,

    /// Use `.EL2NSYNC` when a `std.os.emscripten.E` value is expected.
    EL2NSYNC,
  };

  /// The `std.os.emscripten.F` struct in `std.os.emscripten`.
  pub const F = struct {

    /// Use `std.os.emscripten.F.DUPFD` from `std.os.emscripten.F`. Defined as `0`.
    pub const DUPFD = 0;

    /// Use `std.os.emscripten.F.GETFD` from `std.os.emscripten.F`. Defined as `1`.
    pub const GETFD = 1;

    /// Use `std.os.emscripten.F.SETFD` from `std.os.emscripten.F`. Defined as `2`.
    pub const SETFD = 2;

    /// Use `std.os.emscripten.F.GETFL` from `std.os.emscripten.F`. Defined as `3`.
    pub const GETFL = 3;

    /// Use `std.os.emscripten.F.SETFL` from `std.os.emscripten.F`. Defined as `4`.
    pub const SETFL = 4;

    /// Use `std.os.emscripten.F.SETOWN` from `std.os.emscripten.F`. Defined as `8`.
    pub const SETOWN = 8;

    /// Use `std.os.emscripten.F.GETOWN` from `std.os.emscripten.F`. Defined as `9`.
    pub const GETOWN = 9;

    /// Use `std.os.emscripten.F.SETSIG` from `std.os.emscripten.F`. Defined as `10`.
    pub const SETSIG = 10;

    /// Use `std.os.emscripten.F.GETSIG` from `std.os.emscripten.F`. Defined as `11`.
    pub const GETSIG = 11;

    /// Use `std.os.emscripten.F.GETLK` from `std.os.emscripten.F`. Defined as `12`.
    pub const GETLK = 12;

    /// Use `std.os.emscripten.F.SETLK` from `std.os.emscripten.F`. Defined as `13`.
    pub const SETLK = 13;

    /// Use `std.os.emscripten.F.SETLKW` from `std.os.emscripten.F`. Defined as `14`.
    pub const SETLKW = 14;

    /// Use `std.os.emscripten.F.SETOWN_EX` from `std.os.emscripten.F`. Defined as `15`.
    pub const SETOWN_EX = 15;

    /// Use `std.os.emscripten.F.GETOWN_EX` from `std.os.emscripten.F`. Defined as `16`.
    pub const GETOWN_EX = 16;

    /// Use `std.os.emscripten.F.GETOWNER_UIDS` from `std.os.emscripten.F`. Defined as `17`.
    pub const GETOWNER_UIDS = 17;

    /// Use `std.os.emscripten.F.RDLCK` from `std.os.emscripten.F`. Defined as `0`.
    pub const RDLCK = 0;

    /// Use `std.os.emscripten.F.WRLCK` from `std.os.emscripten.F`. Defined as `1`.
    pub const WRLCK = 1;

    /// Use `std.os.emscripten.F.UNLCK` from `std.os.emscripten.F`. Defined as `2`.
    pub const UNLCK = 2;
  };

  /// Use `std.os.emscripten.FD_CLOEXEC` from `std.os.emscripten`. Defined as `1`.
  pub const FD_CLOEXEC = 1;

  /// Use `std.os.emscripten.F_OK` from `std.os.emscripten`. Defined as `0`.
  pub const F_OK = 0;

  /// Use `std.os.emscripten.X_OK` from `std.os.emscripten`. Defined as `1`.
  pub const X_OK = 1;

  /// Use `std.os.emscripten.W_OK` from `std.os.emscripten`. Defined as `2`.
  pub const W_OK = 2;

  /// Use `std.os.emscripten.R_OK` from `std.os.emscripten`. Defined as `4`.
  pub const R_OK = 4;

  /// The `std.os.emscripten.W` struct in `std.os.emscripten`.
  pub const W = struct {

    /// Use `std.os.emscripten.W.NOHANG` from `std.os.emscripten.W`. Defined as `1`.
    pub const NOHANG = 1;

    /// Use `std.os.emscripten.W.UNTRACED` from `std.os.emscripten.W`. Defined as `2`.
    pub const UNTRACED = 2;

    /// Use `std.os.emscripten.W.STOPPED` from `std.os.emscripten.W`. Defined as `2`.
    pub const STOPPED = 2;

    /// Use `std.os.emscripten.W.EXITED` from `std.os.emscripten.W`. Defined as `4`.
    pub const EXITED = 4;

    /// Use `std.os.emscripten.W.CONTINUED` from `std.os.emscripten.W`. Defined as `8`.
    pub const CONTINUED = 8;

    /// Use `std.os.emscripten.W.NOWAIT` from `std.os.emscripten.W`. Defined as `0x1000000`.
    pub const NOWAIT = 0x1000000;

    /// Call `std.os.emscripten.W.EXITSTATUS(s: u32)`. The result type is `u8`.
    pub fn EXITSTATUS(s: u32) u8 { unreachable; }

    /// Call `std.os.emscripten.W.TERMSIG(s: u32)`. The result type is `SIG`.
    pub fn TERMSIG(s: u32) SIG { unreachable; }

    /// Call `std.os.emscripten.W.STOPSIG(s: u32)`. The result type is `SIG`.
    pub fn STOPSIG(s: u32) SIG { unreachable; }

    /// Call `std.os.emscripten.W.IFEXITED(s: u32)`. The result type is `bool`.
    pub fn IFEXITED(s: u32) bool { unreachable; }

    /// Call `std.os.emscripten.W.IFSTOPPED(s: u32)`. The result type is `bool`.
    pub fn IFSTOPPED(s: u32) bool { unreachable; }

    /// Call `std.os.emscripten.W.IFSIGNALED(s: u32)`. The result type is `bool`.
    pub fn IFSIGNALED(s: u32) bool { unreachable; }
  };

  /// The `std.os.emscripten.Flock` struct in `std.os.emscripten`.
  pub const Flock = struct {

    /// Field of `std.os.emscripten.Flock` with type `i16`.
    type: i16,

    /// Field of `std.os.emscripten.Flock` with type `i16`.
    whence: i16,

    /// Field of `std.os.emscripten.Flock` with type `off_t`.
    start: off_t,

    /// Field of `std.os.emscripten.Flock` with type `off_t`.
    len: off_t,

    /// Field of `std.os.emscripten.Flock` with type `pid_t`.
    pid: pid_t,
  };

  /// Use `std.os.emscripten.IFNAMESIZE` from `std.os.emscripten`. Defined as `16`.
  pub const IFNAMESIZE = 16;

  /// Use `std.os.emscripten.NAME_MAX` from `std.os.emscripten`. Defined as `255`.
  pub const NAME_MAX = 255;

  /// Use `std.os.emscripten.PATH_MAX` from `std.os.emscripten`. Defined as `4096`.
  pub const PATH_MAX = 4096;

  /// Use `std.os.emscripten.IOV_MAX` from `std.os.emscripten`. Defined as `1024`.
  pub const IOV_MAX = 1024;

  /// Use `std.os.emscripten.IPPORT_RESERVED` from `std.os.emscripten`. Defined as `1024`.
  pub const IPPORT_RESERVED = 1024;

  /// Use `std.os.emscripten.IPPROTO` from `std.os.emscripten`. Defined as `linux.IPPROTO`.
  pub const IPPROTO = linux.IPPROTO;

  /// The `std.os.emscripten.LOCK` struct in `std.os.emscripten`.
  pub const LOCK = struct {

    /// Use `std.os.emscripten.LOCK.SH` from `std.os.emscripten.LOCK`. Defined as `1`.
    pub const SH = 1;

    /// Use `std.os.emscripten.LOCK.EX` from `std.os.emscripten.LOCK`. Defined as `2`.
    pub const EX = 2;

    /// Use `std.os.emscripten.LOCK.NB` from `std.os.emscripten.LOCK`. Defined as `4`.
    pub const NB = 4;

    /// Use `std.os.emscripten.LOCK.UN` from `std.os.emscripten.LOCK`. Defined as `8`.
    pub const UN = 8;
  };

  /// The `std.os.emscripten.MADV` struct in `std.os.emscripten`.
  pub const MADV = struct {

    /// Use `std.os.emscripten.MADV.NORMAL` from `std.os.emscripten.MADV`. Defined as `0`.
    pub const NORMAL = 0;

    /// Use `std.os.emscripten.MADV.RANDOM` from `std.os.emscripten.MADV`. Defined as `1`.
    pub const RANDOM = 1;

    /// Use `std.os.emscripten.MADV.SEQUENTIAL` from `std.os.emscripten.MADV`. Defined as `2`.
    pub const SEQUENTIAL = 2;

    /// Use `std.os.emscripten.MADV.WILLNEED` from `std.os.emscripten.MADV`. Defined as `3`.
    pub const WILLNEED = 3;

    /// Use `std.os.emscripten.MADV.DONTNEED` from `std.os.emscripten.MADV`. Defined as `4`.
    pub const DONTNEED = 4;

    /// Use `std.os.emscripten.MADV.FREE` from `std.os.emscripten.MADV`. Defined as `8`.
    pub const FREE = 8;

    /// Use `std.os.emscripten.MADV.REMOVE` from `std.os.emscripten.MADV`. Defined as `9`.
    pub const REMOVE = 9;

    /// Use `std.os.emscripten.MADV.DONTFORK` from `std.os.emscripten.MADV`. Defined as `10`.
    pub const DONTFORK = 10;

    /// Use `std.os.emscripten.MADV.DOFORK` from `std.os.emscripten.MADV`. Defined as `11`.
    pub const DOFORK = 11;

    /// Use `std.os.emscripten.MADV.MERGEABLE` from `std.os.emscripten.MADV`. Defined as `12`.
    pub const MERGEABLE = 12;

    /// Use `std.os.emscripten.MADV.UNMERGEABLE` from `std.os.emscripten.MADV`. Defined as `13`.
    pub const UNMERGEABLE = 13;

    /// Use `std.os.emscripten.MADV.HUGEPAGE` from `std.os.emscripten.MADV`. Defined as `14`.
    pub const HUGEPAGE = 14;

    /// Use `std.os.emscripten.MADV.NOHUGEPAGE` from `std.os.emscripten.MADV`. Defined as `15`.
    pub const NOHUGEPAGE = 15;

    /// Use `std.os.emscripten.MADV.DONTDUMP` from `std.os.emscripten.MADV`. Defined as `16`.
    pub const DONTDUMP = 16;

    /// Use `std.os.emscripten.MADV.DODUMP` from `std.os.emscripten.MADV`. Defined as `17`.
    pub const DODUMP = 17;

    /// Use `std.os.emscripten.MADV.WIPEONFORK` from `std.os.emscripten.MADV`. Defined as `18`.
    pub const WIPEONFORK = 18;

    /// Use `std.os.emscripten.MADV.KEEPONFORK` from `std.os.emscripten.MADV`. Defined as `19`.
    pub const KEEPONFORK = 19;

    /// Use `std.os.emscripten.MADV.COLD` from `std.os.emscripten.MADV`. Defined as `20`.
    pub const COLD = 20;

    /// Use `std.os.emscripten.MADV.PAGEOUT` from `std.os.emscripten.MADV`. Defined as `21`.
    pub const PAGEOUT = 21;

    /// Use `std.os.emscripten.MADV.HWPOISON` from `std.os.emscripten.MADV`. Defined as `100`.
    pub const HWPOISON = 100;

    /// Use `std.os.emscripten.MADV.SOFT_OFFLINE` from `std.os.emscripten.MADV`. Defined as `101`.
    pub const SOFT_OFFLINE = 101;
  };

  /// The `std.os.emscripten.MSF` struct in `std.os.emscripten`.
  pub const MSF = struct {

    /// Use `std.os.emscripten.MSF.ASYNC` from `std.os.emscripten.MSF`. Defined as `1`.
    pub const ASYNC = 1;

    /// Use `std.os.emscripten.MSF.INVALIDATE` from `std.os.emscripten.MSF`. Defined as `2`.
    pub const INVALIDATE = 2;

    /// Use `std.os.emscripten.MSF.SYNC` from `std.os.emscripten.MSF`. Defined as `4`.
    pub const SYNC = 4;
  };

  /// The `std.os.emscripten.MSG` struct in `std.os.emscripten`.
  pub const MSG = struct {

    /// Use `std.os.emscripten.MSG.OOB` from `std.os.emscripten.MSG`. Defined as `0x0001`.
    pub const OOB = 0x0001;

    /// Use `std.os.emscripten.MSG.PEEK` from `std.os.emscripten.MSG`. Defined as `0x0002`.
    pub const PEEK = 0x0002;

    /// Use `std.os.emscripten.MSG.DONTROUTE` from `std.os.emscripten.MSG`. Defined as `0x0004`.
    pub const DONTROUTE = 0x0004;

    /// Use `std.os.emscripten.MSG.CTRUNC` from `std.os.emscripten.MSG`. Defined as `0x0008`.
    pub const CTRUNC = 0x0008;

    /// Use `std.os.emscripten.MSG.PROXY` from `std.os.emscripten.MSG`. Defined as `0x0010`.
    pub const PROXY = 0x0010;

    /// Use `std.os.emscripten.MSG.TRUNC` from `std.os.emscripten.MSG`. Defined as `0x0020`.
    pub const TRUNC = 0x0020;

    /// Use `std.os.emscripten.MSG.DONTWAIT` from `std.os.emscripten.MSG`. Defined as `0x0040`.
    pub const DONTWAIT = 0x0040;

    /// Use `std.os.emscripten.MSG.EOR` from `std.os.emscripten.MSG`. Defined as `0x0080`.
    pub const EOR = 0x0080;

    /// Use `std.os.emscripten.MSG.WAITALL` from `std.os.emscripten.MSG`. Defined as `0x0100`.
    pub const WAITALL = 0x0100;

    /// Use `std.os.emscripten.MSG.FIN` from `std.os.emscripten.MSG`. Defined as `0x0200`.
    pub const FIN = 0x0200;

    /// Use `std.os.emscripten.MSG.SYN` from `std.os.emscripten.MSG`. Defined as `0x0400`.
    pub const SYN = 0x0400;

    /// Use `std.os.emscripten.MSG.CONFIRM` from `std.os.emscripten.MSG`. Defined as `0x0800`.
    pub const CONFIRM = 0x0800;

    /// Use `std.os.emscripten.MSG.RST` from `std.os.emscripten.MSG`. Defined as `0x1000`.
    pub const RST = 0x1000;

    /// Use `std.os.emscripten.MSG.ERRQUEUE` from `std.os.emscripten.MSG`. Defined as `0x2000`.
    pub const ERRQUEUE = 0x2000;

    /// Use `std.os.emscripten.MSG.NOSIGNAL` from `std.os.emscripten.MSG`. Defined as `0x4000`.
    pub const NOSIGNAL = 0x4000;

    /// Use `std.os.emscripten.MSG.MORE` from `std.os.emscripten.MSG`. Defined as `0x8000`.
    pub const MORE = 0x8000;

    /// Use `std.os.emscripten.MSG.WAITFORONE` from `std.os.emscripten.MSG`. Defined as `0x10000`.
    pub const WAITFORONE = 0x10000;

    /// Use `std.os.emscripten.MSG.BATCH` from `std.os.emscripten.MSG`. Defined as `0x40000`.
    pub const BATCH = 0x40000;

    /// Use `std.os.emscripten.MSG.ZEROCOPY` from `std.os.emscripten.MSG`. Defined as `0x4000000`.
    pub const ZEROCOPY = 0x4000000;

    /// Use `std.os.emscripten.MSG.FASTOPEN` from `std.os.emscripten.MSG`. Defined as `0x20000000`.
    pub const FASTOPEN = 0x20000000;

    /// Use `std.os.emscripten.MSG.CMSG_CLOEXEC` from `std.os.emscripten.MSG`. Defined as `0x40000000`.
    pub const CMSG_CLOEXEC = 0x40000000;
  };

  /// The `std.os.emscripten.POLL` struct in `std.os.emscripten`.
  pub const POLL = struct {

    /// Use `std.os.emscripten.POLL.IN` from `std.os.emscripten.POLL`. Defined as `0x001`.
    pub const IN = 0x001;

    /// Use `std.os.emscripten.POLL.PRI` from `std.os.emscripten.POLL`. Defined as `0x002`.
    pub const PRI = 0x002;

    /// Use `std.os.emscripten.POLL.OUT` from `std.os.emscripten.POLL`. Defined as `0x004`.
    pub const OUT = 0x004;

    /// Use `std.os.emscripten.POLL.ERR` from `std.os.emscripten.POLL`. Defined as `0x008`.
    pub const ERR = 0x008;

    /// Use `std.os.emscripten.POLL.HUP` from `std.os.emscripten.POLL`. Defined as `0x010`.
    pub const HUP = 0x010;

    /// Use `std.os.emscripten.POLL.NVAL` from `std.os.emscripten.POLL`. Defined as `0x020`.
    pub const NVAL = 0x020;

    /// Use `std.os.emscripten.POLL.RDNORM` from `std.os.emscripten.POLL`. Defined as `0x040`.
    pub const RDNORM = 0x040;

    /// Use `std.os.emscripten.POLL.RDBAND` from `std.os.emscripten.POLL`. Defined as `0x080`.
    pub const RDBAND = 0x080;
  };

  /// The `std.os.emscripten.PROT` struct in `std.os.emscripten`.
  pub const PROT = struct {

    /// Field of `std.os.emscripten.PROT` with type `bool`. Defaults to `false`.
    READ: bool,

    /// Field of `std.os.emscripten.PROT` with type `bool`. Defaults to `false`.
    WRITE: bool,

    /// Field of `std.os.emscripten.PROT` with type `bool`. Defaults to `false`.
    EXEC: bool,

    /// Field of `std.os.emscripten.PROT` with type `u21`. Defaults to `0`.
    _: u21,

    /// Field of `std.os.emscripten.PROT` with type `bool`. Defaults to `false`.
    GROWSDOWN: bool,

    /// Field of `std.os.emscripten.PROT` with type `bool`. Defaults to `false`.
    GROWSUP: bool,

    /// Field of `std.os.emscripten.PROT` with type `u6`. Defaults to `0`.
    __: u6,
  };

  /// Use `std.os.emscripten.rlim_t` from `std.os.emscripten`. Defined as `u64`.
  pub const rlim_t = u64;

  /// The `std.os.emscripten.RLIM` struct in `std.os.emscripten`.
  pub const RLIM = struct {

    /// Use `std.os.emscripten.RLIM.INFINITY` from `std.os.emscripten.RLIM`. Defined as `~@as(rlim_t, 0)`.
    pub const INFINITY = ~@as(rlim_t, 0);

    /// Use `std.os.emscripten.RLIM.SAVED_MAX` from `std.os.emscripten.RLIM`. Defined as `INFINITY`.
    pub const SAVED_MAX = INFINITY;

    /// Use `std.os.emscripten.RLIM.SAVED_CUR` from `std.os.emscripten.RLIM`. Defined as `INFINITY`.
    pub const SAVED_CUR = INFINITY;
  };

  /// Use `std.os.emscripten.rlimit` from `std.os.emscripten`. Defined as `c.rlimit`.
  pub const rlimit = c.rlimit;

  /// The `std.os.emscripten.rlimit_resource` enum in `std.os.emscripten`.
  pub const rlimit_resource = enum {

    /// Use `.CPU` when a `std.os.emscripten.rlimit_resource` value is expected.
    CPU,

    /// Use `.FSIZE` when a `std.os.emscripten.rlimit_resource` value is expected.
    FSIZE,

    /// Use `.DATA` when a `std.os.emscripten.rlimit_resource` value is expected.
    DATA,

    /// Use `.STACK` when a `std.os.emscripten.rlimit_resource` value is expected.
    STACK,

    /// Use `.CORE` when a `std.os.emscripten.rlimit_resource` value is expected.
    CORE,

    /// Use `.RSS` when a `std.os.emscripten.rlimit_resource` value is expected.
    RSS,

    /// Use `.NPROC` when a `std.os.emscripten.rlimit_resource` value is expected.
    NPROC,

    /// Use `.NOFILE` when a `std.os.emscripten.rlimit_resource` value is expected.
    NOFILE,

    /// Use `.MEMLOCK` when a `std.os.emscripten.rlimit_resource` value is expected.
    MEMLOCK,

    /// Use `.AS` when a `std.os.emscripten.rlimit_resource` value is expected.
    AS,

    /// Use `.LOCKS` when a `std.os.emscripten.rlimit_resource` value is expected.
    LOCKS,

    /// Use `.SIGPENDING` when a `std.os.emscripten.rlimit_resource` value is expected.
    SIGPENDING,

    /// Use `.MSGQUEUE` when a `std.os.emscripten.rlimit_resource` value is expected.
    MSGQUEUE,

    /// Use `.NICE` when a `std.os.emscripten.rlimit_resource` value is expected.
    NICE,

    /// Use `.RTPRIO` when a `std.os.emscripten.rlimit_resource` value is expected.
    RTPRIO,

    /// Use `.RTTIME` when a `std.os.emscripten.rlimit_resource` value is expected.
    RTTIME,
  };

  /// The `std.os.emscripten.rusage` struct in `std.os.emscripten`.
  pub const rusage = struct {

    /// Field of `std.os.emscripten.rusage` with type `timeval`.
    utime: timeval,

    /// Field of `std.os.emscripten.rusage` with type `timeval`.
    stime: timeval,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    maxrss: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    ixrss: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    idrss: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    isrss: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    minflt: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    majflt: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    nswap: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    inblock: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    oublock: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    msgsnd: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    msgrcv: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    nsignals: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    nvcsw: isize,

    /// Field of `std.os.emscripten.rusage` with type `isize`.
    nivcsw: isize,

    /// Field of `std.os.emscripten.rusage` with type `[16]isize`. Defaults to `@splat(0)`.
    __reserved: [16]isize,

    /// Use `std.os.emscripten.rusage.SELF` from `std.os.emscripten.rusage`. Defined as `0`.
    pub const SELF = 0;

    /// Use `std.os.emscripten.rusage.CHILDREN` from `std.os.emscripten.rusage`. Defined as `-1`.
    pub const CHILDREN = -1;

    /// Use `std.os.emscripten.rusage.THREAD` from `std.os.emscripten.rusage`. Defined as `1`.
    pub const THREAD = 1;
  };

  /// The `std.os.emscripten.timeval` struct in `std.os.emscripten`.
  pub const timeval = struct {

    /// Field of `std.os.emscripten.timeval` with type `i64`.
    sec: i64,

    /// Field of `std.os.emscripten.timeval` with type `i32`.
    usec: i32,
  };

  /// The `std.os.emscripten.S` struct in `std.os.emscripten`.
  pub const S = struct {

    /// Use `std.os.emscripten.S.IFMT` from `std.os.emscripten.S`. Defined as `0o170000`.
    pub const IFMT = 0o170000;

    /// Use `std.os.emscripten.S.IFDIR` from `std.os.emscripten.S`. Defined as `0o040000`.
    pub const IFDIR = 0o040000;

    /// Use `std.os.emscripten.S.IFCHR` from `std.os.emscripten.S`. Defined as `0o020000`.
    pub const IFCHR = 0o020000;

    /// Use `std.os.emscripten.S.IFBLK` from `std.os.emscripten.S`. Defined as `0o060000`.
    pub const IFBLK = 0o060000;

    /// Use `std.os.emscripten.S.IFREG` from `std.os.emscripten.S`. Defined as `0o100000`.
    pub const IFREG = 0o100000;

    /// Use `std.os.emscripten.S.IFIFO` from `std.os.emscripten.S`. Defined as `0o010000`.
    pub const IFIFO = 0o010000;

    /// Use `std.os.emscripten.S.IFLNK` from `std.os.emscripten.S`. Defined as `0o120000`.
    pub const IFLNK = 0o120000;

    /// Use `std.os.emscripten.S.IFSOCK` from `std.os.emscripten.S`. Defined as `0o140000`.
    pub const IFSOCK = 0o140000;

    /// Use `std.os.emscripten.S.ISUID` from `std.os.emscripten.S`. Defined as `0o4000`.
    pub const ISUID = 0o4000;

    /// Use `std.os.emscripten.S.ISGID` from `std.os.emscripten.S`. Defined as `0o2000`.
    pub const ISGID = 0o2000;

    /// Use `std.os.emscripten.S.ISVTX` from `std.os.emscripten.S`. Defined as `0o1000`.
    pub const ISVTX = 0o1000;

    /// Use `std.os.emscripten.S.IRUSR` from `std.os.emscripten.S`. Defined as `0o400`.
    pub const IRUSR = 0o400;

    /// Use `std.os.emscripten.S.IWUSR` from `std.os.emscripten.S`. Defined as `0o200`.
    pub const IWUSR = 0o200;

    /// Use `std.os.emscripten.S.IXUSR` from `std.os.emscripten.S`. Defined as `0o100`.
    pub const IXUSR = 0o100;

    /// Use `std.os.emscripten.S.IRWXU` from `std.os.emscripten.S`. Defined as `0o700`.
    pub const IRWXU = 0o700;

    /// Use `std.os.emscripten.S.IRGRP` from `std.os.emscripten.S`. Defined as `0o040`.
    pub const IRGRP = 0o040;

    /// Use `std.os.emscripten.S.IWGRP` from `std.os.emscripten.S`. Defined as `0o020`.
    pub const IWGRP = 0o020;

    /// Use `std.os.emscripten.S.IXGRP` from `std.os.emscripten.S`. Defined as `0o010`.
    pub const IXGRP = 0o010;

    /// Use `std.os.emscripten.S.IRWXG` from `std.os.emscripten.S`. Defined as `0o070`.
    pub const IRWXG = 0o070;

    /// Use `std.os.emscripten.S.IROTH` from `std.os.emscripten.S`. Defined as `0o004`.
    pub const IROTH = 0o004;

    /// Use `std.os.emscripten.S.IWOTH` from `std.os.emscripten.S`. Defined as `0o002`.
    pub const IWOTH = 0o002;

    /// Use `std.os.emscripten.S.IXOTH` from `std.os.emscripten.S`. Defined as `0o001`.
    pub const IXOTH = 0o001;

    /// Use `std.os.emscripten.S.IRWXO` from `std.os.emscripten.S`. Defined as `0o007`.
    pub const IRWXO = 0o007;

    /// Call `std.os.emscripten.S.ISREG(m: mode_t)`. The result type is `bool`.
    pub fn ISREG(m: mode_t) bool { unreachable; }

    /// Call `std.os.emscripten.S.ISDIR(m: mode_t)`. The result type is `bool`.
    pub fn ISDIR(m: mode_t) bool { unreachable; }

    /// Call `std.os.emscripten.S.ISCHR(m: mode_t)`. The result type is `bool`.
    pub fn ISCHR(m: mode_t) bool { unreachable; }

    /// Call `std.os.emscripten.S.ISBLK(m: mode_t)`. The result type is `bool`.
    pub fn ISBLK(m: mode_t) bool { unreachable; }

    /// Call `std.os.emscripten.S.ISFIFO(m: mode_t)`. The result type is `bool`.
    pub fn ISFIFO(m: mode_t) bool { unreachable; }

    /// Call `std.os.emscripten.S.ISLNK(m: mode_t)`. The result type is `bool`.
    pub fn ISLNK(m: mode_t) bool { unreachable; }

    /// Call `std.os.emscripten.S.ISSOCK(m: mode_t)`. The result type is `bool`.
    pub fn ISSOCK(m: mode_t) bool { unreachable; }
  };

  /// The `std.os.emscripten.SA` struct in `std.os.emscripten`.
  pub const SA = struct {

    /// Use `std.os.emscripten.SA.NOCLDSTOP` from `std.os.emscripten.SA`. Defined as `1`.
    pub const NOCLDSTOP = 1;

    /// Use `std.os.emscripten.SA.NOCLDWAIT` from `std.os.emscripten.SA`. Defined as `2`.
    pub const NOCLDWAIT = 2;

    /// Use `std.os.emscripten.SA.SIGINFO` from `std.os.emscripten.SA`. Defined as `4`.
    pub const SIGINFO = 4;

    /// Use `std.os.emscripten.SA.RESTART` from `std.os.emscripten.SA`. Defined as `0x10000000`.
    pub const RESTART = 0x10000000;

    /// Use `std.os.emscripten.SA.RESETHAND` from `std.os.emscripten.SA`. Defined as `0x80000000`.
    pub const RESETHAND = 0x80000000;

    /// Use `std.os.emscripten.SA.ONSTACK` from `std.os.emscripten.SA`. Defined as `0x08000000`.
    pub const ONSTACK = 0x08000000;

    /// Use `std.os.emscripten.SA.NODEFER` from `std.os.emscripten.SA`. Defined as `0x40000000`.
    pub const NODEFER = 0x40000000;

    /// Use `std.os.emscripten.SA.RESTORER` from `std.os.emscripten.SA`. Defined as `0x04000000`.
    pub const RESTORER = 0x04000000;
  };

  /// The `std.os.emscripten.SEEK` struct in `std.os.emscripten`.
  pub const SEEK = struct {

    /// Use `std.os.emscripten.SEEK.SET` from `std.os.emscripten.SEEK`. Defined as `0`.
    pub const SET = 0;

    /// Use `std.os.emscripten.SEEK.CUR` from `std.os.emscripten.SEEK`. Defined as `1`.
    pub const CUR = 1;

    /// Use `std.os.emscripten.SEEK.END` from `std.os.emscripten.SEEK`. Defined as `2`.
    pub const END = 2;
  };

  /// The `std.os.emscripten.SHUT` struct in `std.os.emscripten`.
  pub const SHUT = struct {

    /// Use `std.os.emscripten.SHUT.RD` from `std.os.emscripten.SHUT`. Defined as `0`.
    pub const RD = 0;

    /// Use `std.os.emscripten.SHUT.WR` from `std.os.emscripten.SHUT`. Defined as `1`.
    pub const WR = 1;

    /// Use `std.os.emscripten.SHUT.RDWR` from `std.os.emscripten.SHUT`. Defined as `2`.
    pub const RDWR = 2;
  };

  /// Use `std.os.emscripten.SIG` from `std.os.emscripten`. Defined as `linux.SIG`.
  pub const SIG = linux.SIG;

  /// The `std.os.emscripten.Sigaction` struct in `std.os.emscripten`.
  pub const Sigaction = struct {

    /// Use `std.os.emscripten.Sigaction.handler_fn` from `std.os.emscripten.Sigaction`. Defined as `*align(1) const fn (SIG) callconv(.c) void`.
    pub const handler_fn = *align(1) const fn (SIG) callconv(.c) void;

    /// Use `std.os.emscripten.Sigaction.sigaction_fn` from `std.os.emscripten.Sigaction`. Defined as `*const fn (SIG, *const siginfo_t, ?*anyopaque) callconv(.c) void`.
    pub const sigaction_fn = *const fn (SIG, *const siginfo_t, ?*anyopaque) callconv(.c) void;

    /// Field of `std.os.emscripten.Sigaction` with type `sigset_t`.
    mask: sigset_t,

    /// Field of `std.os.emscripten.Sigaction` with type `c_uint`.
    flags: c_uint,

    /// Field of `std.os.emscripten.Sigaction` with type `?*const fn () callconv(.c) void`. Defaults to `null`.
    restorer: ?*const fn () callconv(.c) void,
  };

  /// Use `std.os.emscripten.sigset_t` from `std.os.emscripten`. Defined as `[1024 / 32]u32`.
  pub const sigset_t = [1024 / 32]u32;

  /// Call `std.os.emscripten.sigemptyset()`. The result type is `sigset_t`.
  pub fn sigemptyset() sigset_t { unreachable; }

  /// The `std.os.emscripten.siginfo_t` struct in `std.os.emscripten`.
  pub const siginfo_t = struct {

    /// Field of `std.os.emscripten.siginfo_t` with type `SIG`.
    signo: SIG,

    /// Field of `std.os.emscripten.siginfo_t` with type `i32`.
    errno: i32,

    /// Field of `std.os.emscripten.siginfo_t` with type `i32`.
    code: i32,

    /// Field of `std.os.emscripten.siginfo_t` with type `siginfo_fields_union`.
    fields: siginfo_fields_union,
  };

  /// The `std.os.emscripten.sigval` union in `std.os.emscripten`.
  pub const sigval = union {

    /// Use `.int` when a `std.os.emscripten.sigval` value is expected.
    int,

    /// Use `.ptr` when a `std.os.emscripten.sigval` value is expected.
    ptr,
  };

  /// Use `std.os.emscripten.SIOCGIFINDEX` from `std.os.emscripten`. Defined as `0x8933`.
  pub const SIOCGIFINDEX = 0x8933;

  /// The `std.os.emscripten.SO` struct in `std.os.emscripten`.
  pub const SO = struct {

    /// Use `std.os.emscripten.SO.DEBUG` from `std.os.emscripten.SO`. Defined as `1`.
    pub const DEBUG = 1;

    /// Use `std.os.emscripten.SO.REUSEADDR` from `std.os.emscripten.SO`. Defined as `2`.
    pub const REUSEADDR = 2;

    /// Use `std.os.emscripten.SO.TYPE` from `std.os.emscripten.SO`. Defined as `3`.
    pub const TYPE = 3;

    /// Use `std.os.emscripten.SO.ERROR` from `std.os.emscripten.SO`. Defined as `4`.
    pub const ERROR = 4;

    /// Use `std.os.emscripten.SO.DONTROUTE` from `std.os.emscripten.SO`. Defined as `5`.
    pub const DONTROUTE = 5;

    /// Use `std.os.emscripten.SO.BROADCAST` from `std.os.emscripten.SO`. Defined as `6`.
    pub const BROADCAST = 6;

    /// Use `std.os.emscripten.SO.SNDBUF` from `std.os.emscripten.SO`. Defined as `7`.
    pub const SNDBUF = 7;

    /// Use `std.os.emscripten.SO.RCVBUF` from `std.os.emscripten.SO`. Defined as `8`.
    pub const RCVBUF = 8;

    /// Use `std.os.emscripten.SO.KEEPALIVE` from `std.os.emscripten.SO`. Defined as `9`.
    pub const KEEPALIVE = 9;

    /// Use `std.os.emscripten.SO.OOBINLINE` from `std.os.emscripten.SO`. Defined as `10`.
    pub const OOBINLINE = 10;

    /// Use `std.os.emscripten.SO.NO_CHECK` from `std.os.emscripten.SO`. Defined as `11`.
    pub const NO_CHECK = 11;

    /// Use `std.os.emscripten.SO.PRIORITY` from `std.os.emscripten.SO`. Defined as `12`.
    pub const PRIORITY = 12;

    /// Use `std.os.emscripten.SO.LINGER` from `std.os.emscripten.SO`. Defined as `13`.
    pub const LINGER = 13;

    /// Use `std.os.emscripten.SO.BSDCOMPAT` from `std.os.emscripten.SO`. Defined as `14`.
    pub const BSDCOMPAT = 14;

    /// Use `std.os.emscripten.SO.REUSEPORT` from `std.os.emscripten.SO`. Defined as `15`.
    pub const REUSEPORT = 15;

    /// Use `std.os.emscripten.SO.PASSCRED` from `std.os.emscripten.SO`. Defined as `16`.
    pub const PASSCRED = 16;

    /// Use `std.os.emscripten.SO.PEERCRED` from `std.os.emscripten.SO`. Defined as `17`.
    pub const PEERCRED = 17;

    /// Use `std.os.emscripten.SO.RCVLOWAT` from `std.os.emscripten.SO`. Defined as `18`.
    pub const RCVLOWAT = 18;

    /// Use `std.os.emscripten.SO.SNDLOWAT` from `std.os.emscripten.SO`. Defined as `19`.
    pub const SNDLOWAT = 19;

    /// Use `std.os.emscripten.SO.RCVTIMEO` from `std.os.emscripten.SO`. Defined as `20`.
    pub const RCVTIMEO = 20;

    /// Use `std.os.emscripten.SO.SNDTIMEO` from `std.os.emscripten.SO`. Defined as `21`.
    pub const SNDTIMEO = 21;

    /// Use `std.os.emscripten.SO.ACCEPTCONN` from `std.os.emscripten.SO`. Defined as `30`.
    pub const ACCEPTCONN = 30;

    /// Use `std.os.emscripten.SO.PEERSEC` from `std.os.emscripten.SO`. Defined as `31`.
    pub const PEERSEC = 31;

    /// Use `std.os.emscripten.SO.SNDBUFFORCE` from `std.os.emscripten.SO`. Defined as `32`.
    pub const SNDBUFFORCE = 32;

    /// Use `std.os.emscripten.SO.RCVBUFFORCE` from `std.os.emscripten.SO`. Defined as `33`.
    pub const RCVBUFFORCE = 33;

    /// Use `std.os.emscripten.SO.PROTOCOL` from `std.os.emscripten.SO`. Defined as `38`.
    pub const PROTOCOL = 38;

    /// Use `std.os.emscripten.SO.DOMAIN` from `std.os.emscripten.SO`. Defined as `39`.
    pub const DOMAIN = 39;

    /// Use `std.os.emscripten.SO.SECURITY_AUTHENTICATION` from `std.os.emscripten.SO`. Defined as `22`.
    pub const SECURITY_AUTHENTICATION = 22;

    /// Use `std.os.emscripten.SO.SECURITY_ENCRYPTION_TRANSPORT` from `std.os.emscripten.SO`. Defined as `23`.
    pub const SECURITY_ENCRYPTION_TRANSPORT = 23;

    /// Use `std.os.emscripten.SO.SECURITY_ENCRYPTION_NETWORK` from `std.os.emscripten.SO`. Defined as `24`.
    pub const SECURITY_ENCRYPTION_NETWORK = 24;

    /// Use `std.os.emscripten.SO.BINDTODEVICE` from `std.os.emscripten.SO`. Defined as `25`.
    pub const BINDTODEVICE = 25;

    /// Use `std.os.emscripten.SO.ATTACH_FILTER` from `std.os.emscripten.SO`. Defined as `26`.
    pub const ATTACH_FILTER = 26;

    /// Use `std.os.emscripten.SO.DETACH_FILTER` from `std.os.emscripten.SO`. Defined as `27`.
    pub const DETACH_FILTER = 27;

    /// Use `std.os.emscripten.SO.GET_FILTER` from `std.os.emscripten.SO`. Defined as `ATTACH_FILTER`.
    pub const GET_FILTER = ATTACH_FILTER;

    /// Use `std.os.emscripten.SO.PEERNAME` from `std.os.emscripten.SO`. Defined as `28`.
    pub const PEERNAME = 28;

    /// Use `std.os.emscripten.SO.TIMESTAMP_OLD` from `std.os.emscripten.SO`. Defined as `29`.
    pub const TIMESTAMP_OLD = 29;

    /// Use `std.os.emscripten.SO.PASSSEC` from `std.os.emscripten.SO`. Defined as `34`.
    pub const PASSSEC = 34;

    /// Use `std.os.emscripten.SO.TIMESTAMPNS_OLD` from `std.os.emscripten.SO`. Defined as `35`.
    pub const TIMESTAMPNS_OLD = 35;

    /// Use `std.os.emscripten.SO.MARK` from `std.os.emscripten.SO`. Defined as `36`.
    pub const MARK = 36;

    /// Use `std.os.emscripten.SO.TIMESTAMPING_OLD` from `std.os.emscripten.SO`. Defined as `37`.
    pub const TIMESTAMPING_OLD = 37;

    /// Use `std.os.emscripten.SO.RXQ_OVFL` from `std.os.emscripten.SO`. Defined as `40`.
    pub const RXQ_OVFL = 40;

    /// Use `std.os.emscripten.SO.WIFI_STATUS` from `std.os.emscripten.SO`. Defined as `41`.
    pub const WIFI_STATUS = 41;

    /// Use `std.os.emscripten.SO.PEEK_OFF` from `std.os.emscripten.SO`. Defined as `42`.
    pub const PEEK_OFF = 42;

    /// Use `std.os.emscripten.SO.NOFCS` from `std.os.emscripten.SO`. Defined as `43`.
    pub const NOFCS = 43;

    /// Use `std.os.emscripten.SO.LOCK_FILTER` from `std.os.emscripten.SO`. Defined as `44`.
    pub const LOCK_FILTER = 44;

    /// Use `std.os.emscripten.SO.SELECT_ERR_QUEUE` from `std.os.emscripten.SO`. Defined as `45`.
    pub const SELECT_ERR_QUEUE = 45;

    /// Use `std.os.emscripten.SO.BUSY_POLL` from `std.os.emscripten.SO`. Defined as `46`.
    pub const BUSY_POLL = 46;

    /// Use `std.os.emscripten.SO.MAX_PACING_RATE` from `std.os.emscripten.SO`. Defined as `47`.
    pub const MAX_PACING_RATE = 47;

    /// Use `std.os.emscripten.SO.BPF_EXTENSIONS` from `std.os.emscripten.SO`. Defined as `48`.
    pub const BPF_EXTENSIONS = 48;

    /// Use `std.os.emscripten.SO.INCOMING_CPU` from `std.os.emscripten.SO`. Defined as `49`.
    pub const INCOMING_CPU = 49;

    /// Use `std.os.emscripten.SO.ATTACH_BPF` from `std.os.emscripten.SO`. Defined as `50`.
    pub const ATTACH_BPF = 50;

    /// Use `std.os.emscripten.SO.DETACH_BPF` from `std.os.emscripten.SO`. Defined as `DETACH_FILTER`.
    pub const DETACH_BPF = DETACH_FILTER;

    /// Use `std.os.emscripten.SO.ATTACH_REUSEPORT_CBPF` from `std.os.emscripten.SO`. Defined as `51`.
    pub const ATTACH_REUSEPORT_CBPF = 51;

    /// Use `std.os.emscripten.SO.ATTACH_REUSEPORT_EBPF` from `std.os.emscripten.SO`. Defined as `52`.
    pub const ATTACH_REUSEPORT_EBPF = 52;

    /// Use `std.os.emscripten.SO.CNX_ADVICE` from `std.os.emscripten.SO`. Defined as `53`.
    pub const CNX_ADVICE = 53;

    /// Use `std.os.emscripten.SO.MEMINFO` from `std.os.emscripten.SO`. Defined as `55`.
    pub const MEMINFO = 55;

    /// Use `std.os.emscripten.SO.INCOMING_NAPI_ID` from `std.os.emscripten.SO`. Defined as `56`.
    pub const INCOMING_NAPI_ID = 56;

    /// Use `std.os.emscripten.SO.COOKIE` from `std.os.emscripten.SO`. Defined as `57`.
    pub const COOKIE = 57;

    /// Use `std.os.emscripten.SO.PEERGROUPS` from `std.os.emscripten.SO`. Defined as `59`.
    pub const PEERGROUPS = 59;

    /// Use `std.os.emscripten.SO.ZEROCOPY` from `std.os.emscripten.SO`. Defined as `60`.
    pub const ZEROCOPY = 60;

    /// Use `std.os.emscripten.SO.TXTIME` from `std.os.emscripten.SO`. Defined as `61`.
    pub const TXTIME = 61;

    /// Use `std.os.emscripten.SO.BINDTOIFINDEX` from `std.os.emscripten.SO`. Defined as `62`.
    pub const BINDTOIFINDEX = 62;

    /// Use `std.os.emscripten.SO.TIMESTAMP_NEW` from `std.os.emscripten.SO`. Defined as `63`.
    pub const TIMESTAMP_NEW = 63;

    /// Use `std.os.emscripten.SO.TIMESTAMPNS_NEW` from `std.os.emscripten.SO`. Defined as `64`.
    pub const TIMESTAMPNS_NEW = 64;

    /// Use `std.os.emscripten.SO.TIMESTAMPING_NEW` from `std.os.emscripten.SO`. Defined as `65`.
    pub const TIMESTAMPING_NEW = 65;

    /// Use `std.os.emscripten.SO.RCVTIMEO_NEW` from `std.os.emscripten.SO`. Defined as `66`.
    pub const RCVTIMEO_NEW = 66;

    /// Use `std.os.emscripten.SO.SNDTIMEO_NEW` from `std.os.emscripten.SO`. Defined as `67`.
    pub const SNDTIMEO_NEW = 67;

    /// Use `std.os.emscripten.SO.DETACH_REUSEPORT_BPF` from `std.os.emscripten.SO`. Defined as `68`.
    pub const DETACH_REUSEPORT_BPF = 68;
  };

  /// The `std.os.emscripten.SOCK` struct in `std.os.emscripten`.
  pub const SOCK = struct {

    /// Use `std.os.emscripten.SOCK.STREAM` from `std.os.emscripten.SOCK`. Defined as `1`.
    pub const STREAM = 1;

    /// Use `std.os.emscripten.SOCK.DGRAM` from `std.os.emscripten.SOCK`. Defined as `2`.
    pub const DGRAM = 2;

    /// Use `std.os.emscripten.SOCK.RAW` from `std.os.emscripten.SOCK`. Defined as `3`.
    pub const RAW = 3;

    /// Use `std.os.emscripten.SOCK.RDM` from `std.os.emscripten.SOCK`. Defined as `4`.
    pub const RDM = 4;

    /// Use `std.os.emscripten.SOCK.SEQPACKET` from `std.os.emscripten.SOCK`. Defined as `5`.
    pub const SEQPACKET = 5;

    /// Use `std.os.emscripten.SOCK.DCCP` from `std.os.emscripten.SOCK`. Defined as `6`.
    pub const DCCP = 6;

    /// Use `std.os.emscripten.SOCK.PACKET` from `std.os.emscripten.SOCK`. Defined as `10`.
    pub const PACKET = 10;

    /// Use `std.os.emscripten.SOCK.CLOEXEC` from `std.os.emscripten.SOCK`. Defined as `0o2000000`.
    pub const CLOEXEC = 0o2000000;

    /// Use `std.os.emscripten.SOCK.NONBLOCK` from `std.os.emscripten.SOCK`. Defined as `0o4000`.
    pub const NONBLOCK = 0o4000;
  };

  /// The `std.os.emscripten.SOL` struct in `std.os.emscripten`.
  pub const SOL = struct {

    /// Use `std.os.emscripten.SOL.SOCKET` from `std.os.emscripten.SOL`. Defined as `1`.
    pub const SOCKET = 1;

    /// Use `std.os.emscripten.SOL.IP` from `std.os.emscripten.SOL`. Defined as `0`.
    pub const IP = 0;

    /// Use `std.os.emscripten.SOL.IPV6` from `std.os.emscripten.SOL`. Defined as `41`.
    pub const IPV6 = 41;

    /// Use `std.os.emscripten.SOL.ICMPV6` from `std.os.emscripten.SOL`. Defined as `58`.
    pub const ICMPV6 = 58;

    /// Use `std.os.emscripten.SOL.RAW` from `std.os.emscripten.SOL`. Defined as `255`.
    pub const RAW = 255;

    /// Use `std.os.emscripten.SOL.DECNET` from `std.os.emscripten.SOL`. Defined as `261`.
    pub const DECNET = 261;

    /// Use `std.os.emscripten.SOL.X25` from `std.os.emscripten.SOL`. Defined as `262`.
    pub const X25 = 262;

    /// Use `std.os.emscripten.SOL.PACKET` from `std.os.emscripten.SOL`. Defined as `263`.
    pub const PACKET = 263;

    /// Use `std.os.emscripten.SOL.ATM` from `std.os.emscripten.SOL`. Defined as `264`.
    pub const ATM = 264;

    /// Use `std.os.emscripten.SOL.AAL` from `std.os.emscripten.SOL`. Defined as `265`.
    pub const AAL = 265;

    /// Use `std.os.emscripten.SOL.IRDA` from `std.os.emscripten.SOL`. Defined as `266`.
    pub const IRDA = 266;

    /// Use `std.os.emscripten.SOL.NETBEUI` from `std.os.emscripten.SOL`. Defined as `267`.
    pub const NETBEUI = 267;

    /// Use `std.os.emscripten.SOL.LLC` from `std.os.emscripten.SOL`. Defined as `268`.
    pub const LLC = 268;

    /// Use `std.os.emscripten.SOL.DCCP` from `std.os.emscripten.SOL`. Defined as `269`.
    pub const DCCP = 269;

    /// Use `std.os.emscripten.SOL.NETLINK` from `std.os.emscripten.SOL`. Defined as `270`.
    pub const NETLINK = 270;

    /// Use `std.os.emscripten.SOL.TIPC` from `std.os.emscripten.SOL`. Defined as `271`.
    pub const TIPC = 271;

    /// Use `std.os.emscripten.SOL.RXRPC` from `std.os.emscripten.SOL`. Defined as `272`.
    pub const RXRPC = 272;

    /// Use `std.os.emscripten.SOL.PPPOL2TP` from `std.os.emscripten.SOL`. Defined as `273`.
    pub const PPPOL2TP = 273;

    /// Use `std.os.emscripten.SOL.BLUETOOTH` from `std.os.emscripten.SOL`. Defined as `274`.
    pub const BLUETOOTH = 274;

    /// Use `std.os.emscripten.SOL.PNPIPE` from `std.os.emscripten.SOL`. Defined as `275`.
    pub const PNPIPE = 275;

    /// Use `std.os.emscripten.SOL.RDS` from `std.os.emscripten.SOL`. Defined as `276`.
    pub const RDS = 276;

    /// Use `std.os.emscripten.SOL.IUCV` from `std.os.emscripten.SOL`. Defined as `277`.
    pub const IUCV = 277;

    /// Use `std.os.emscripten.SOL.CAIF` from `std.os.emscripten.SOL`. Defined as `278`.
    pub const CAIF = 278;

    /// Use `std.os.emscripten.SOL.ALG` from `std.os.emscripten.SOL`. Defined as `279`.
    pub const ALG = 279;

    /// Use `std.os.emscripten.SOL.NFC` from `std.os.emscripten.SOL`. Defined as `280`.
    pub const NFC = 280;

    /// Use `std.os.emscripten.SOL.KCM` from `std.os.emscripten.SOL`. Defined as `281`.
    pub const KCM = 281;

    /// Use `std.os.emscripten.SOL.TLS` from `std.os.emscripten.SOL`. Defined as `282`.
    pub const TLS = 282;

    /// Use `std.os.emscripten.SOL.XDP` from `std.os.emscripten.SOL`. Defined as `283`.
    pub const XDP = 283;
  };

  /// Use `std.os.emscripten.STDIN_FILENO` from `std.os.emscripten`. Defined as `0`.
  pub const STDIN_FILENO = 0;

  /// Use `std.os.emscripten.STDOUT_FILENO` from `std.os.emscripten`. Defined as `1`.
  pub const STDOUT_FILENO = 1;

  /// Use `std.os.emscripten.STDERR_FILENO` from `std.os.emscripten`. Defined as `2`.
  pub const STDERR_FILENO = 2;

  /// The `std.os.emscripten.TCP` struct in `std.os.emscripten`.
  pub const TCP = struct {

    /// Use `std.os.emscripten.TCP.NODELAY` from `std.os.emscripten.TCP`. Defined as `1`.
    pub const NODELAY = 1;

    /// Use `std.os.emscripten.TCP.MAXSEG` from `std.os.emscripten.TCP`. Defined as `2`.
    pub const MAXSEG = 2;

    /// Use `std.os.emscripten.TCP.CORK` from `std.os.emscripten.TCP`. Defined as `3`.
    pub const CORK = 3;

    /// Use `std.os.emscripten.TCP.KEEPIDLE` from `std.os.emscripten.TCP`. Defined as `4`.
    pub const KEEPIDLE = 4;

    /// Use `std.os.emscripten.TCP.KEEPINTVL` from `std.os.emscripten.TCP`. Defined as `5`.
    pub const KEEPINTVL = 5;

    /// Use `std.os.emscripten.TCP.KEEPCNT` from `std.os.emscripten.TCP`. Defined as `6`.
    pub const KEEPCNT = 6;

    /// Use `std.os.emscripten.TCP.SYNCNT` from `std.os.emscripten.TCP`. Defined as `7`.
    pub const SYNCNT = 7;

    /// Use `std.os.emscripten.TCP.LINGER2` from `std.os.emscripten.TCP`. Defined as `8`.
    pub const LINGER2 = 8;

    /// Use `std.os.emscripten.TCP.DEFER_ACCEPT` from `std.os.emscripten.TCP`. Defined as `9`.
    pub const DEFER_ACCEPT = 9;

    /// Use `std.os.emscripten.TCP.WINDOW_CLAMP` from `std.os.emscripten.TCP`. Defined as `10`.
    pub const WINDOW_CLAMP = 10;

    /// Use `std.os.emscripten.TCP.INFO` from `std.os.emscripten.TCP`. Defined as `11`.
    pub const INFO = 11;

    /// Use `std.os.emscripten.TCP.QUICKACK` from `std.os.emscripten.TCP`. Defined as `12`.
    pub const QUICKACK = 12;

    /// Use `std.os.emscripten.TCP.CONGESTION` from `std.os.emscripten.TCP`. Defined as `13`.
    pub const CONGESTION = 13;

    /// Use `std.os.emscripten.TCP.MD5SIG` from `std.os.emscripten.TCP`. Defined as `14`.
    pub const MD5SIG = 14;

    /// Use `std.os.emscripten.TCP.THIN_LINEAR_TIMEOUTS` from `std.os.emscripten.TCP`. Defined as `16`.
    pub const THIN_LINEAR_TIMEOUTS = 16;

    /// Use `std.os.emscripten.TCP.THIN_DUPACK` from `std.os.emscripten.TCP`. Defined as `17`.
    pub const THIN_DUPACK = 17;

    /// Use `std.os.emscripten.TCP.USER_TIMEOUT` from `std.os.emscripten.TCP`. Defined as `18`.
    pub const USER_TIMEOUT = 18;

    /// Use `std.os.emscripten.TCP.REPAIR` from `std.os.emscripten.TCP`. Defined as `19`.
    pub const REPAIR = 19;

    /// Use `std.os.emscripten.TCP.REPAIR_QUEUE` from `std.os.emscripten.TCP`. Defined as `20`.
    pub const REPAIR_QUEUE = 20;

    /// Use `std.os.emscripten.TCP.QUEUE_SEQ` from `std.os.emscripten.TCP`. Defined as `21`.
    pub const QUEUE_SEQ = 21;

    /// Use `std.os.emscripten.TCP.REPAIR_OPTIONS` from `std.os.emscripten.TCP`. Defined as `22`.
    pub const REPAIR_OPTIONS = 22;

    /// Use `std.os.emscripten.TCP.FASTOPEN` from `std.os.emscripten.TCP`. Defined as `23`.
    pub const FASTOPEN = 23;

    /// Use `std.os.emscripten.TCP.TIMESTAMP` from `std.os.emscripten.TCP`. Defined as `24`.
    pub const TIMESTAMP = 24;

    /// Use `std.os.emscripten.TCP.NOTSENT_LOWAT` from `std.os.emscripten.TCP`. Defined as `25`.
    pub const NOTSENT_LOWAT = 25;

    /// Use `std.os.emscripten.TCP.CC_INFO` from `std.os.emscripten.TCP`. Defined as `26`.
    pub const CC_INFO = 26;

    /// Use `std.os.emscripten.TCP.SAVE_SYN` from `std.os.emscripten.TCP`. Defined as `27`.
    pub const SAVE_SYN = 27;

    /// Use `std.os.emscripten.TCP.SAVED_SYN` from `std.os.emscripten.TCP`. Defined as `28`.
    pub const SAVED_SYN = 28;

    /// Use `std.os.emscripten.TCP.REPAIR_WINDOW` from `std.os.emscripten.TCP`. Defined as `29`.
    pub const REPAIR_WINDOW = 29;

    /// Use `std.os.emscripten.TCP.FASTOPEN_CONNECT` from `std.os.emscripten.TCP`. Defined as `30`.
    pub const FASTOPEN_CONNECT = 30;

    /// Use `std.os.emscripten.TCP.ULP` from `std.os.emscripten.TCP`. Defined as `31`.
    pub const ULP = 31;

    /// Use `std.os.emscripten.TCP.MD5SIG_EXT` from `std.os.emscripten.TCP`. Defined as `32`.
    pub const MD5SIG_EXT = 32;

    /// Use `std.os.emscripten.TCP.FASTOPEN_KEY` from `std.os.emscripten.TCP`. Defined as `33`.
    pub const FASTOPEN_KEY = 33;

    /// Use `std.os.emscripten.TCP.FASTOPEN_NO_COOKIE` from `std.os.emscripten.TCP`. Defined as `34`.
    pub const FASTOPEN_NO_COOKIE = 34;

    /// Use `std.os.emscripten.TCP.ZEROCOPY_RECEIVE` from `std.os.emscripten.TCP`. Defined as `35`.
    pub const ZEROCOPY_RECEIVE = 35;

    /// Use `std.os.emscripten.TCP.INQ` from `std.os.emscripten.TCP`. Defined as `36`.
    pub const INQ = 36;

    /// Use `std.os.emscripten.TCP.CM_INQ` from `std.os.emscripten.TCP`. Defined as `INQ`.
    pub const CM_INQ = INQ;

    /// Use `std.os.emscripten.TCP.TX_DELAY` from `std.os.emscripten.TCP`. Defined as `37`.
    pub const TX_DELAY = 37;

    /// Use `std.os.emscripten.TCP.REPAIR_ON` from `std.os.emscripten.TCP`. Defined as `1`.
    pub const REPAIR_ON = 1;

    /// Use `std.os.emscripten.TCP.REPAIR_OFF` from `std.os.emscripten.TCP`. Defined as `0`.
    pub const REPAIR_OFF = 0;

    /// Use `std.os.emscripten.TCP.REPAIR_OFF_NO_WP` from `std.os.emscripten.TCP`. Defined as `-1`.
    pub const REPAIR_OFF_NO_WP = -1;
  };

  /// Use `std.os.emscripten.TCSA` from `std.os.emscripten`. Defined as `std.posix.TCSA`.
  pub const TCSA = std.posix.TCSA;

  /// Use `std.os.emscripten.addrinfo` from `std.os.emscripten`. Defined as `c.addrinfo`.
  pub const addrinfo = c.addrinfo;

  /// Use `std.os.emscripten.in_port_t` from `std.os.emscripten`. Defined as `c.in_port_t`.
  pub const in_port_t = c.in_port_t;

  /// Use `std.os.emscripten.sa_family_t` from `std.os.emscripten`. Defined as `c.sa_family_t`.
  pub const sa_family_t = c.sa_family_t;

  /// Use `std.os.emscripten.socklen_t` from `std.os.emscripten`. Defined as `c.socklen_t`.
  pub const socklen_t = c.socklen_t;

  /// Use `std.os.emscripten.sockaddr` from `std.os.emscripten`. Defined as `c.sockaddr`.
  pub const sockaddr = c.sockaddr;

  /// Use `std.os.emscripten.blksize_t` from `std.os.emscripten`. Defined as `i32`.
  pub const blksize_t = i32;

  /// Use `std.os.emscripten.nlink_t` from `std.os.emscripten`. Defined as `u32`.
  pub const nlink_t = u32;

  /// Use `std.os.emscripten.time_t` from `std.os.emscripten`. Defined as `c_longlong`.
  pub const time_t = c_longlong;

  /// Use `std.os.emscripten.mode_t` from `std.os.emscripten`. Defined as `u32`.
  pub const mode_t = u32;

  /// Use `std.os.emscripten.off_t` from `std.os.emscripten`. Defined as `i64`.
  pub const off_t = i64;

  /// Use `std.os.emscripten.ino_t` from `std.os.emscripten`. Defined as `u64`.
  pub const ino_t = u64;

  /// Use `std.os.emscripten.dev_t` from `std.os.emscripten`. Defined as `u32`.
  pub const dev_t = u32;

  /// Use `std.os.emscripten.blkcnt_t` from `std.os.emscripten`. Defined as `i32`.
  pub const blkcnt_t = i32;

  /// Use `std.os.emscripten.pid_t` from `std.os.emscripten`. Defined as `i32`.
  pub const pid_t = i32;

  /// Use `std.os.emscripten.fd_t` from `std.os.emscripten`. Defined as `c.fd_t`.
  pub const fd_t = c.fd_t;

  /// Use `std.os.emscripten.uid_t` from `std.os.emscripten`. Defined as `u32`.
  pub const uid_t = u32;

  /// Use `std.os.emscripten.gid_t` from `std.os.emscripten`. Defined as `u32`.
  pub const gid_t = u32;

  /// Use `std.os.emscripten.clock_t` from `std.os.emscripten`. Defined as `i32`.
  pub const clock_t = i32;

  /// The `std.os.emscripten.dl_phdr_info` struct in `std.os.emscripten`.
  pub const dl_phdr_info = struct {

    /// Field of `std.os.emscripten.dl_phdr_info` with type `usize`.
    addr: usize,

    /// Field of `std.os.emscripten.dl_phdr_info` with type `?[*:0]const u8`.
    name: ?[*:0]const u8,

    /// Field of `std.os.emscripten.dl_phdr_info` with type `[*]std.elf.ElfN.Phdr`.
    phdr: [*]std.elf.ElfN.Phdr,

    /// Field of `std.os.emscripten.dl_phdr_info` with type `u16`.
    phnum: u16,
  };

  /// Use `std.os.emscripten.msghdr` from `std.os.emscripten`. Defined as `std.c.msghdr`.
  pub const msghdr = std.c.msghdr;

  /// Use `std.os.emscripten.msghdr_const` from `std.os.emscripten`. Defined as `std.c.msghdr`.
  pub const msghdr_const = std.c.msghdr;

  /// Use `std.os.emscripten.nfds_t` from `std.os.emscripten`. Defined as `usize`.
  pub const nfds_t = usize;

  /// The `std.os.emscripten.pollfd` struct in `std.os.emscripten`.
  pub const pollfd = struct {

    /// Field of `std.os.emscripten.pollfd` with type `fd_t`.
    fd: fd_t,

    /// Field of `std.os.emscripten.pollfd` with type `i16`.
    events: i16,

    /// Field of `std.os.emscripten.pollfd` with type `i16`. Defaults to `undefined`.
    revents: i16,
  };

  /// The `std.os.emscripten.stack_t` struct in `std.os.emscripten`.
  pub const stack_t = struct {

    /// Field of `std.os.emscripten.stack_t` with type `[*]u8`.
    sp: [*]u8,

    /// Field of `std.os.emscripten.stack_t` with type `i32`.
    flags: i32,

    /// Field of `std.os.emscripten.stack_t` with type `usize`.
    size: usize,
  };

  /// The `std.os.emscripten.UTIME` struct in `std.os.emscripten`.
  pub const UTIME = struct {

    /// Use `std.os.emscripten.UTIME.NOW` from `std.os.emscripten.UTIME`. Defined as `.{ .sec = 0, .nsec = 0x3fffffff }`.
    pub const NOW: timespec = .{ .sec = 0, .nsec = 0x3fffffff };

    /// Use `std.os.emscripten.UTIME.OMIT` from `std.os.emscripten.UTIME`. Defined as `.{ .sec = 0, .nsec = 0x3ffffffe }`.
    pub const OMIT: timespec = .{ .sec = 0, .nsec = 0x3ffffffe };
  };

  /// The `std.os.emscripten.timespec` struct in `std.os.emscripten`.
  pub const timespec = struct {

    /// Field of `std.os.emscripten.timespec` with type `time_t`.
    sec: time_t,

    /// Field of `std.os.emscripten.timespec` with type `c_long`.
    nsec: c_long,
  };

  /// The `std.os.emscripten.timezone` struct in `std.os.emscripten`.
  pub const timezone = struct {

    /// Field of `std.os.emscripten.timezone` with type `c_int`.
    minuteswest: c_int,

    /// Field of `std.os.emscripten.timezone` with type `c_int`.
    dsttime: c_int,
  };

  /// The `std.os.emscripten.utsname` struct in `std.os.emscripten`.
  pub const utsname = struct {

    /// Field of `std.os.emscripten.utsname` with type `[64:0]u8`.
    sysname: [64:0]u8,

    /// Field of `std.os.emscripten.utsname` with type `[64:0]u8`.
    nodename: [64:0]u8,

    /// Field of `std.os.emscripten.utsname` with type `[64:0]u8`.
    release: [64:0]u8,

    /// Field of `std.os.emscripten.utsname` with type `[64:0]u8`.
    version: [64:0]u8,

    /// Field of `std.os.emscripten.utsname` with type `[64:0]u8`.
    machine: [64:0]u8,

    /// Field of `std.os.emscripten.utsname` with type `[64:0]u8`.
    domainname: [64:0]u8,
  };

  /// The `std.os.emscripten.Stat` struct in `std.os.emscripten`.
  pub const Stat = struct {

    /// Field of `std.os.emscripten.Stat` with type `dev_t`.
    dev: dev_t,

    /// Field of `std.os.emscripten.Stat` with type `mode_t`.
    mode: mode_t,

    /// Field of `std.os.emscripten.Stat` with type `nlink_t`.
    nlink: nlink_t,

    /// Field of `std.os.emscripten.Stat` with type `uid_t`.
    uid: uid_t,

    /// Field of `std.os.emscripten.Stat` with type `gid_t`.
    gid: gid_t,

    /// Field of `std.os.emscripten.Stat` with type `dev_t`.
    rdev: dev_t,

    /// Field of `std.os.emscripten.Stat` with type `off_t`.
    size: off_t,

    /// Field of `std.os.emscripten.Stat` with type `blksize_t`.
    blksize: blksize_t,

    /// Field of `std.os.emscripten.Stat` with type `blkcnt_t`.
    blocks: blkcnt_t,

    /// Field of `std.os.emscripten.Stat` with type `timespec`.
    atim: timespec,

    /// Field of `std.os.emscripten.Stat` with type `timespec`.
    mtim: timespec,

    /// Field of `std.os.emscripten.Stat` with type `timespec`.
    ctim: timespec,

    /// Field of `std.os.emscripten.Stat` with type `ino_t`.
    ino: ino_t,

    /// Call `std.os.emscripten.Stat.atime(self: @This())`. The result type is `timespec`.
    pub fn atime(self: @This()) timespec { unreachable; }

    /// Call `std.os.emscripten.Stat.mtime(self: @This())`. The result type is `timespec`.
    pub fn mtime(self: @This()) timespec { unreachable; }

    /// Call `std.os.emscripten.Stat.ctime(self: @This())`. The result type is `timespec`.
    pub fn ctime(self: @This()) timespec { unreachable; }
  };

  /// The `std.os.emscripten.TIMING` struct in `std.os.emscripten`.
  pub const TIMING = struct {

    /// Use `std.os.emscripten.TIMING.SETTIMEOUT` from `std.os.emscripten.TIMING`. Defined as `0`.
    pub const SETTIMEOUT = 0;

    /// Use `std.os.emscripten.TIMING.RAF` from `std.os.emscripten.TIMING`. Defined as `1`.
    pub const RAF = 1;

    /// Use `std.os.emscripten.TIMING.SETIMMEDIATE` from `std.os.emscripten.TIMING`. Defined as `2`.
    pub const SETIMMEDIATE = 2;
  };

  /// The `std.os.emscripten.LOG` struct in `std.os.emscripten`.
  pub const LOG = struct {

    /// Use `std.os.emscripten.LOG.CONSOLE` from `std.os.emscripten.LOG`. Defined as `1`.
    pub const CONSOLE = 1;

    /// Use `std.os.emscripten.LOG.WARN` from `std.os.emscripten.LOG`. Defined as `2`.
    pub const WARN = 2;

    /// Use `std.os.emscripten.LOG.ERROR` from `std.os.emscripten.LOG`. Defined as `4`.
    pub const ERROR = 4;

    /// Use `std.os.emscripten.LOG.C_STACK` from `std.os.emscripten.LOG`. Defined as `8`.
    pub const C_STACK = 8;

    /// Use `std.os.emscripten.LOG.JS_STACK` from `std.os.emscripten.LOG`. Defined as `16`.
    pub const JS_STACK = 16;

    /// Use `std.os.emscripten.LOG.DEMANGLE` from `std.os.emscripten.LOG`. Defined as `32`.
    pub const DEMANGLE = 32;

    /// Use `std.os.emscripten.LOG.NO_PATHS` from `std.os.emscripten.LOG`. Defined as `64`.
    pub const NO_PATHS = 64;

    /// Use `std.os.emscripten.LOG.FUNC_PARAMS` from `std.os.emscripten.LOG`. Defined as `128`.
    pub const FUNC_PARAMS = 128;

    /// Use `std.os.emscripten.LOG.DEBUG` from `std.os.emscripten.LOG`. Defined as `256`.
    pub const DEBUG = 256;

    /// Use `std.os.emscripten.LOG.INFO` from `std.os.emscripten.LOG`. Defined as `512`.
    pub const INFO = 512;
  };

  /// Use `std.os.emscripten.em_callback_func` from `std.os.emscripten`. Defined as `?*const fn () callconv(.c) void`.
  pub const em_callback_func = ?*const fn () callconv(.c) void;

  /// Use `std.os.emscripten.em_arg_callback_func` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque) callconv(.c) void`.
  pub const em_arg_callback_func = ?*const fn (?*anyopaque) callconv(.c) void;

  /// Use `std.os.emscripten.em_str_callback_func` from `std.os.emscripten`. Defined as `?*const fn ([*:0]const u8) callconv(.c) void`.
  pub const em_str_callback_func = ?*const fn ([*:0]const u8) callconv(.c) void;

  /// Use `std.os.emscripten.em_async_wget_onload_func` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque, ?*anyopaque, c_int) callconv(.c) void`.
  pub const em_async_wget_onload_func = ?*const fn (?*anyopaque, ?*anyopaque, c_int) callconv(.c) void;

  /// Use `std.os.emscripten.em_async_wget2_onload_func` from `std.os.emscripten`. Defined as `?*const fn (c_uint, ?*anyopaque, [*:0]const u8) callconv(.c) void`.
  pub const em_async_wget2_onload_func = ?*const fn (c_uint, ?*anyopaque, [*:0]const u8) callconv(.c) void;

  /// Use `std.os.emscripten.em_async_wget2_onstatus_func` from `std.os.emscripten`. Defined as `?*const fn (c_uint, ?*anyopaque, c_int) callconv(.c) void`.
  pub const em_async_wget2_onstatus_func = ?*const fn (c_uint, ?*anyopaque, c_int) callconv(.c) void;

  /// Use `std.os.emscripten.em_async_wget2_data_onload_func` from `std.os.emscripten`. Defined as `?*const fn (c_uint, ?*anyopaque, ?*anyopaque, c_uint) callconv(.c) void`.
  pub const em_async_wget2_data_onload_func = ?*const fn (c_uint, ?*anyopaque, ?*anyopaque, c_uint) callconv(.c) void;

  /// Use `std.os.emscripten.em_async_wget2_data_onerror_func` from `std.os.emscripten`. Defined as `?*const fn (c_uint, ?*anyopaque, c_int, [*:0]const u8) callconv(.c) void`.
  pub const em_async_wget2_data_onerror_func = ?*const fn (c_uint, ?*anyopaque, c_int, [*:0]const u8) callconv(.c) void;

  /// Use `std.os.emscripten.em_async_wget2_data_onprogress_func` from `std.os.emscripten`. Defined as `?*const fn (c_uint, ?*anyopaque, c_int, c_int) callconv(.c) void`.
  pub const em_async_wget2_data_onprogress_func = ?*const fn (c_uint, ?*anyopaque, c_int, c_int) callconv(.c) void;

  /// Use `std.os.emscripten.em_socket_callback` from `std.os.emscripten`. Defined as `?*const fn (c_int, ?*anyopaque) callconv(.c) void`.
  pub const em_socket_callback = ?*const fn (c_int, ?*anyopaque) callconv(.c) void;

  /// Use `std.os.emscripten.em_socket_error_callback` from `std.os.emscripten`. Defined as `?*const fn (c_int, c_int, [*:0]const u8, ?*anyopaque) callconv(.c) void`.
  pub const em_socket_error_callback = ?*const fn (c_int, c_int, [*:0]const u8, ?*anyopaque) callconv(.c) void;

  /// Use `std.os.emscripten.em_idb_onload_func` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque, ?*anyopaque, c_int) callconv(.c) void`.
  pub const em_idb_onload_func = ?*const fn (?*anyopaque, ?*anyopaque, c_int) callconv(.c) void;

  /// Use `std.os.emscripten.em_idb_exists_func` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque, c_int) callconv(.c) void`.
  pub const em_idb_exists_func = ?*const fn (?*anyopaque, c_int) callconv(.c) void;

  /// Use `std.os.emscripten.em_run_preload_plugins_data_onload_func` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque, [*:0]const u8) callconv(.c) void`.
  pub const em_run_preload_plugins_data_onload_func = ?*const fn (?*anyopaque, [*:0]const u8) callconv(.c) void;

  /// Use `std.os.emscripten.worker_handle` from `std.os.emscripten`. Defined as `c_int`.
  pub const worker_handle = c_int;

  /// Use `std.os.emscripten.em_worker_callback_func` from `std.os.emscripten`. Defined as `?*const fn ([*]u8, c_int, ?*anyopaque) callconv(.c) void`.
  pub const em_worker_callback_func = ?*const fn ([*]u8, c_int, ?*anyopaque) callconv(.c) void;

  /// Use `std.os.emscripten.em_scan_func` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque, ?*anyopaque) callconv(.c) void`.
  pub const em_scan_func = ?*const fn (?*anyopaque, ?*anyopaque) callconv(.c) void;

  /// Use `std.os.emscripten.em_dlopen_callback` from `std.os.emscripten`. Defined as `?*const fn (?*anyopaque, ?*anyopaque) callconv(.c) void`.
  pub const em_dlopen_callback = ?*const fn (?*anyopaque, ?*anyopaque) callconv(.c) void;

  /// The `std.os.emscripten.PROMISE` struct in `std.os.emscripten`.
  pub const PROMISE = struct {

    /// Use `std.os.emscripten.PROMISE.FULFILL` from `std.os.emscripten.PROMISE`. Defined as `0`.
    pub const FULFILL = 0;

    /// Use `std.os.emscripten.PROMISE.MATCH` from `std.os.emscripten.PROMISE`. Defined as `1`.
    pub const MATCH = 1;

    /// Use `std.os.emscripten.PROMISE.MATCH_RELEASE` from `std.os.emscripten.PROMISE`. Defined as `2`.
    pub const MATCH_RELEASE = 2;

    /// Use `std.os.emscripten.PROMISE.REJECT` from `std.os.emscripten.PROMISE`. Defined as `3`.
    pub const REJECT = 3;
  };

  /// Use `std.os.emscripten.struct__em_promise` from `std.os.emscripten`. Defined as `opaque {}`.
  pub const struct__em_promise = opaque {};

  /// Use `std.os.emscripten.em_promise_t` from `std.os.emscripten`. Defined as `?*struct__em_promise`.
  pub const em_promise_t = ?*struct__em_promise;

  /// Use `std.os.emscripten.enum_em_promise_result_t` from `std.os.emscripten`. Defined as `c_uint`.
  pub const enum_em_promise_result_t = c_uint;

  /// Use `std.os.emscripten.em_promise_result_t` from `std.os.emscripten`. Defined as `enum_em_promise_result_t`.
  pub const em_promise_result_t = enum_em_promise_result_t;

  /// Use `std.os.emscripten.em_promise_callback_t` from `std.os.emscripten`. Defined as `?*const fn (?*?*anyopaque, ?*anyopaque, ?*anyopaque) callconv(.c) em_promise_result_t`.
  pub const em_promise_callback_t = ?*const fn (?*?*anyopaque, ?*anyopaque, ?*anyopaque) callconv(.c) em_promise_result_t;

  /// The `std.os.emscripten.struct_em_settled_result_t` struct in `std.os.emscripten`.
  pub const struct_em_settled_result_t = struct {

    /// Field of `std.os.emscripten.struct_em_settled_result_t` with type `em_promise_result_t`.
    result: em_promise_result_t,

    /// Field of `std.os.emscripten.struct_em_settled_result_t` with type `?*anyopaque`.
    value: ?*anyopaque,
  };

  /// Use `std.os.emscripten.em_settled_result_t` from `std.os.emscripten`. Defined as `struct_em_settled_result_t`.
  pub const em_settled_result_t = struct_em_settled_result_t;
};
