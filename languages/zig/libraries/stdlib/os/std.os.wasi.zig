const std = @import("std");

/// wasi_snapshot_preview1 spec available (in witx format) here:
/// * typenames -- https://github.com/WebAssembly/WASI/blob/main/legacy/preview1/witx/typenames.witx
/// * module -- https://github.com/WebAssembly/WASI/blob/main/legacy/preview1/witx/wasi_snapshot_preview1.witx
/// Note that libc API does *not* go in this file. wasi libc API goes into std/c.zig instead.
pub const wasi = struct {

  /// Use `std.os.wasi.iovec_t` from `std.os.wasi`. Defined as `std.posix.iovec`.
  pub const iovec_t = std.posix.iovec;

  /// Use `std.os.wasi.ciovec_t` from `std.os.wasi`. Defined as `std.posix.iovec_const`.
  pub const ciovec_t = std.posix.iovec_const;

  /// The `std.os.wasi.advice_t` enum in `std.os.wasi`.
  pub const advice_t = enum {

    /// Use `.NORMAL` when a `std.os.wasi.advice_t` value is expected.
    NORMAL,

    /// Use `.SEQUENTIAL` when a `std.os.wasi.advice_t` value is expected.
    SEQUENTIAL,

    /// Use `.RANDOM` when a `std.os.wasi.advice_t` value is expected.
    RANDOM,

    /// Use `.WILLNEED` when a `std.os.wasi.advice_t` value is expected.
    WILLNEED,

    /// Use `.DONTNEED` when a `std.os.wasi.advice_t` value is expected.
    DONTNEED,

    /// Use `.NOREUSE` when a `std.os.wasi.advice_t` value is expected.
    NOREUSE,
  };

  /// The `std.os.wasi.clockid_t` enum in `std.os.wasi`.
  pub const clockid_t = enum {

    /// Use `.REALTIME` when a `std.os.wasi.clockid_t` value is expected.
    REALTIME,

    /// Use `.MONOTONIC` when a `std.os.wasi.clockid_t` value is expected.
    MONOTONIC,

    /// Use `.PROCESS_CPUTIME_ID` when a `std.os.wasi.clockid_t` value is expected.
    PROCESS_CPUTIME_ID,

    /// Use `.THREAD_CPUTIME_ID` when a `std.os.wasi.clockid_t` value is expected.
    THREAD_CPUTIME_ID,
  };

  /// Use `std.os.wasi.device_t` from `std.os.wasi`. Defined as `u64`.
  pub const device_t = u64;

  /// Use `std.os.wasi.dircookie_t` from `std.os.wasi`. Defined as `u64`.
  pub const dircookie_t = u64;

  /// Use `std.os.wasi.DIRCOOKIE_START` from `std.os.wasi`. Defined as `0`.
  pub const DIRCOOKIE_START: dircookie_t = 0;

  /// Use `std.os.wasi.dirnamlen_t` from `std.os.wasi`. Defined as `u32`.
  pub const dirnamlen_t = u32;

  /// The `std.os.wasi.dirent_t` struct in `std.os.wasi`.
  pub const dirent_t = struct {

    /// Field of `std.os.wasi.dirent_t` with type `dircookie_t`.
    next: dircookie_t,

    /// Field of `std.os.wasi.dirent_t` with type `inode_t`.
    ino: inode_t,

    /// Field of `std.os.wasi.dirent_t` with type `dirnamlen_t`.
    namlen: dirnamlen_t,

    /// Field of `std.os.wasi.dirent_t` with type `filetype_t`.
    type: filetype_t,
  };

  /// The `std.os.wasi.errno_t` enum in `std.os.wasi`.
  pub const errno_t = enum {

    /// Use `.SUCCESS` when a `std.os.wasi.errno_t` value is expected.
    SUCCESS,

    /// Use `.ACCES` when a `std.os.wasi.errno_t` value is expected.
    ACCES,

    /// Use `.ADDRINUSE` when a `std.os.wasi.errno_t` value is expected.
    ADDRINUSE,

    /// Use `.ADDRNOTAVAIL` when a `std.os.wasi.errno_t` value is expected.
    ADDRNOTAVAIL,

    /// Use `.AFNOSUPPORT` when a `std.os.wasi.errno_t` value is expected.
    AFNOSUPPORT,

    /// This is also the error code used for `WOULDBLOCK`.
    AGAIN,

    /// Use `.ALREADY` when a `std.os.wasi.errno_t` value is expected.
    ALREADY,

    /// Use `.BADF` when a `std.os.wasi.errno_t` value is expected.
    BADF,

    /// Use `.BADMSG` when a `std.os.wasi.errno_t` value is expected.
    BADMSG,

    /// Use `.BUSY` when a `std.os.wasi.errno_t` value is expected.
    BUSY,

    /// Use `.CANCELED` when a `std.os.wasi.errno_t` value is expected.
    CANCELED,

    /// Use `.CHILD` when a `std.os.wasi.errno_t` value is expected.
    CHILD,

    /// Use `.CONNABORTED` when a `std.os.wasi.errno_t` value is expected.
    CONNABORTED,

    /// Use `.CONNREFUSED` when a `std.os.wasi.errno_t` value is expected.
    CONNREFUSED,

    /// Use `.CONNRESET` when a `std.os.wasi.errno_t` value is expected.
    CONNRESET,

    /// Use `.DEADLK` when a `std.os.wasi.errno_t` value is expected.
    DEADLK,

    /// Use `.DESTADDRREQ` when a `std.os.wasi.errno_t` value is expected.
    DESTADDRREQ,

    /// Use `.DOM` when a `std.os.wasi.errno_t` value is expected.
    DOM,

    /// Use `.DQUOT` when a `std.os.wasi.errno_t` value is expected.
    DQUOT,

    /// Use `.EXIST` when a `std.os.wasi.errno_t` value is expected.
    EXIST,

    /// Use `.FAULT` when a `std.os.wasi.errno_t` value is expected.
    FAULT,

    /// Use `.FBIG` when a `std.os.wasi.errno_t` value is expected.
    FBIG,

    /// Use `.HOSTUNREACH` when a `std.os.wasi.errno_t` value is expected.
    HOSTUNREACH,

    /// Use `.IDRM` when a `std.os.wasi.errno_t` value is expected.
    IDRM,

    /// Use `.ILSEQ` when a `std.os.wasi.errno_t` value is expected.
    ILSEQ,

    /// Use `.INPROGRESS` when a `std.os.wasi.errno_t` value is expected.
    INPROGRESS,

    /// Use `.INTR` when a `std.os.wasi.errno_t` value is expected.
    INTR,

    /// Use `.INVAL` when a `std.os.wasi.errno_t` value is expected.
    INVAL,

    /// Use `.IO` when a `std.os.wasi.errno_t` value is expected.
    IO,

    /// Use `.ISCONN` when a `std.os.wasi.errno_t` value is expected.
    ISCONN,

    /// Use `.ISDIR` when a `std.os.wasi.errno_t` value is expected.
    ISDIR,

    /// Use `.LOOP` when a `std.os.wasi.errno_t` value is expected.
    LOOP,

    /// Use `.MFILE` when a `std.os.wasi.errno_t` value is expected.
    MFILE,

    /// Use `.MLINK` when a `std.os.wasi.errno_t` value is expected.
    MLINK,

    /// Use `.MSGSIZE` when a `std.os.wasi.errno_t` value is expected.
    MSGSIZE,

    /// Use `.MULTIHOP` when a `std.os.wasi.errno_t` value is expected.
    MULTIHOP,

    /// Use `.NAMETOOLONG` when a `std.os.wasi.errno_t` value is expected.
    NAMETOOLONG,

    /// Use `.NETDOWN` when a `std.os.wasi.errno_t` value is expected.
    NETDOWN,

    /// Use `.NETRESET` when a `std.os.wasi.errno_t` value is expected.
    NETRESET,

    /// Use `.NETUNREACH` when a `std.os.wasi.errno_t` value is expected.
    NETUNREACH,

    /// Use `.NFILE` when a `std.os.wasi.errno_t` value is expected.
    NFILE,

    /// Use `.NOBUFS` when a `std.os.wasi.errno_t` value is expected.
    NOBUFS,

    /// Use `.NODEV` when a `std.os.wasi.errno_t` value is expected.
    NODEV,

    /// Use `.NOENT` when a `std.os.wasi.errno_t` value is expected.
    NOENT,

    /// Use `.NOEXEC` when a `std.os.wasi.errno_t` value is expected.
    NOEXEC,

    /// Use `.NOLCK` when a `std.os.wasi.errno_t` value is expected.
    NOLCK,

    /// Use `.NOLINK` when a `std.os.wasi.errno_t` value is expected.
    NOLINK,

    /// Use `.NOMEM` when a `std.os.wasi.errno_t` value is expected.
    NOMEM,

    /// Use `.NOMSG` when a `std.os.wasi.errno_t` value is expected.
    NOMSG,

    /// Use `.NOPROTOOPT` when a `std.os.wasi.errno_t` value is expected.
    NOPROTOOPT,

    /// Use `.NOSPC` when a `std.os.wasi.errno_t` value is expected.
    NOSPC,

    /// Use `.NOSYS` when a `std.os.wasi.errno_t` value is expected.
    NOSYS,

    /// Use `.NOTCONN` when a `std.os.wasi.errno_t` value is expected.
    NOTCONN,

    /// Use `.NOTDIR` when a `std.os.wasi.errno_t` value is expected.
    NOTDIR,

    /// Use `.NOTEMPTY` when a `std.os.wasi.errno_t` value is expected.
    NOTEMPTY,

    /// Use `.NOTRECOVERABLE` when a `std.os.wasi.errno_t` value is expected.
    NOTRECOVERABLE,

    /// Use `.NOTSOCK` when a `std.os.wasi.errno_t` value is expected.
    NOTSOCK,

    /// This is also the code used for `NOTSUP`.
    OPNOTSUPP,

    /// Use `.NOTTY` when a `std.os.wasi.errno_t` value is expected.
    NOTTY,

    /// Use `.NXIO` when a `std.os.wasi.errno_t` value is expected.
    NXIO,

    /// Use `.OVERFLOW` when a `std.os.wasi.errno_t` value is expected.
    OVERFLOW,

    /// Use `.OWNERDEAD` when a `std.os.wasi.errno_t` value is expected.
    OWNERDEAD,

    /// Use `.PERM` when a `std.os.wasi.errno_t` value is expected.
    PERM,

    /// Use `.PIPE` when a `std.os.wasi.errno_t` value is expected.
    PIPE,

    /// Use `.PROTO` when a `std.os.wasi.errno_t` value is expected.
    PROTO,

    /// Use `.PROTONOSUPPORT` when a `std.os.wasi.errno_t` value is expected.
    PROTONOSUPPORT,

    /// Use `.PROTOTYPE` when a `std.os.wasi.errno_t` value is expected.
    PROTOTYPE,

    /// Use `.RANGE` when a `std.os.wasi.errno_t` value is expected.
    RANGE,

    /// Use `.ROFS` when a `std.os.wasi.errno_t` value is expected.
    ROFS,

    /// Use `.SPIPE` when a `std.os.wasi.errno_t` value is expected.
    SPIPE,

    /// Use `.SRCH` when a `std.os.wasi.errno_t` value is expected.
    SRCH,

    /// Use `.STALE` when a `std.os.wasi.errno_t` value is expected.
    STALE,

    /// Use `.TIMEDOUT` when a `std.os.wasi.errno_t` value is expected.
    TIMEDOUT,

    /// Use `.TXTBSY` when a `std.os.wasi.errno_t` value is expected.
    TXTBSY,

    /// Use `.XDEV` when a `std.os.wasi.errno_t` value is expected.
    XDEV,

    /// Use `.NOTCAPABLE` when a `std.os.wasi.errno_t` value is expected.
    NOTCAPABLE,
  };

  /// The `std.os.wasi.event_t` struct in `std.os.wasi`.
  pub const event_t = struct {

    /// Field of `std.os.wasi.event_t` with type `userdata_t`.
    userdata: userdata_t,

    /// Field of `std.os.wasi.event_t` with type `eventtype_t`.
    type: eventtype_t,

    /// Field of `std.os.wasi.event_t` with type `eventfdreadwrite_t`.
    fd_readwrite: eventfdreadwrite_t,
  };

  /// The `std.os.wasi.eventfdreadwrite_t` struct in `std.os.wasi`.
  pub const eventfdreadwrite_t = struct {

    /// Field of `std.os.wasi.eventfdreadwrite_t` with type `filesize_t`.
    nbytes: filesize_t,

    /// Field of `std.os.wasi.eventfdreadwrite_t` with type `eventrwflags_t`.
    flags: eventrwflags_t,
  };

  /// Use `std.os.wasi.eventrwflags_t` from `std.os.wasi`. Defined as `u16`.
  pub const eventrwflags_t = u16;

  /// Use `std.os.wasi.EVENT_FD_READWRITE_HANGUP` from `std.os.wasi`. Defined as `0x0001`.
  pub const EVENT_FD_READWRITE_HANGUP: eventrwflags_t = 0x0001;

  /// The `std.os.wasi.eventtype_t` enum in `std.os.wasi`.
  pub const eventtype_t = enum {

    /// Use `.CLOCK` when a `std.os.wasi.eventtype_t` value is expected.
    CLOCK,

    /// Use `.FD_READ` when a `std.os.wasi.eventtype_t` value is expected.
    FD_READ,

    /// Use `.FD_WRITE` when a `std.os.wasi.eventtype_t` value is expected.
    FD_WRITE,
  };

  /// Use `std.os.wasi.exitcode_t` from `std.os.wasi`. Defined as `u32`.
  pub const exitcode_t = u32;

  /// Use `std.os.wasi.fd_t` from `std.os.wasi`. Defined as `i32`.
  pub const fd_t = i32;

  /// The `std.os.wasi.fdflags_t` struct in `std.os.wasi`.
  pub const fdflags_t = struct {

    /// Field of `std.os.wasi.fdflags_t` with type `bool`. Defaults to `false`.
    APPEND: bool,

    /// Field of `std.os.wasi.fdflags_t` with type `bool`. Defaults to `false`.
    DSYNC: bool,

    /// Field of `std.os.wasi.fdflags_t` with type `bool`. Defaults to `false`.
    NONBLOCK: bool,

    /// Field of `std.os.wasi.fdflags_t` with type `bool`. Defaults to `false`.
    RSYNC: bool,

    /// Field of `std.os.wasi.fdflags_t` with type `bool`. Defaults to `false`.
    SYNC: bool,

    /// Field of `std.os.wasi.fdflags_t` with type `u11`. Defaults to `0`.
    _: u11,
  };

  /// The `std.os.wasi.fdstat_t` struct in `std.os.wasi`.
  pub const fdstat_t = struct {

    /// Field of `std.os.wasi.fdstat_t` with type `filetype_t`.
    fs_filetype: filetype_t,

    /// Field of `std.os.wasi.fdstat_t` with type `fdflags_t`.
    fs_flags: fdflags_t,

    /// Field of `std.os.wasi.fdstat_t` with type `rights_t`.
    fs_rights_base: rights_t,

    /// Field of `std.os.wasi.fdstat_t` with type `rights_t`.
    fs_rights_inheriting: rights_t,
  };

  /// Use `std.os.wasi.filedelta_t` from `std.os.wasi`. Defined as `i64`.
  pub const filedelta_t = i64;

  /// Use `std.os.wasi.filesize_t` from `std.os.wasi`. Defined as `u64`.
  pub const filesize_t = u64;

  /// The `std.os.wasi.filestat_t` struct in `std.os.wasi`.
  pub const filestat_t = struct {

    /// Field of `std.os.wasi.filestat_t` with type `device_t`.
    dev: device_t,

    /// Field of `std.os.wasi.filestat_t` with type `inode_t`.
    ino: inode_t,

    /// Field of `std.os.wasi.filestat_t` with type `filetype_t`.
    filetype: filetype_t,

    /// Field of `std.os.wasi.filestat_t` with type `linkcount_t`.
    nlink: linkcount_t,

    /// Field of `std.os.wasi.filestat_t` with type `filesize_t`.
    size: filesize_t,

    /// Field of `std.os.wasi.filestat_t` with type `timestamp_t`.
    atim: timestamp_t,

    /// Field of `std.os.wasi.filestat_t` with type `timestamp_t`.
    mtim: timestamp_t,

    /// Field of `std.os.wasi.filestat_t` with type `timestamp_t`.
    ctim: timestamp_t,
  };

  /// The `std.os.wasi.filetype_t` enum in `std.os.wasi`.
  pub const filetype_t = enum {

    /// Use `.UNKNOWN` when a `std.os.wasi.filetype_t` value is expected.
    UNKNOWN,

    /// Use `.BLOCK_DEVICE` when a `std.os.wasi.filetype_t` value is expected.
    BLOCK_DEVICE,

    /// Use `.CHARACTER_DEVICE` when a `std.os.wasi.filetype_t` value is expected.
    CHARACTER_DEVICE,

    /// Use `.DIRECTORY` when a `std.os.wasi.filetype_t` value is expected.
    DIRECTORY,

    /// Use `.REGULAR_FILE` when a `std.os.wasi.filetype_t` value is expected.
    REGULAR_FILE,

    /// Use `.SOCKET_DGRAM` when a `std.os.wasi.filetype_t` value is expected.
    SOCKET_DGRAM,

    /// Use `.SOCKET_STREAM` when a `std.os.wasi.filetype_t` value is expected.
    SOCKET_STREAM,

    /// Use `.SYMBOLIC_LINK` when a `std.os.wasi.filetype_t` value is expected.
    SYMBOLIC_LINK,
  };

  /// The `std.os.wasi.fstflags_t` struct in `std.os.wasi`.
  pub const fstflags_t = struct {

    /// Field of `std.os.wasi.fstflags_t` with type `bool`. Defaults to `false`.
    ATIM: bool,

    /// Field of `std.os.wasi.fstflags_t` with type `bool`. Defaults to `false`.
    ATIM_NOW: bool,

    /// Field of `std.os.wasi.fstflags_t` with type `bool`. Defaults to `false`.
    MTIM: bool,

    /// Field of `std.os.wasi.fstflags_t` with type `bool`. Defaults to `false`.
    MTIM_NOW: bool,

    /// Field of `std.os.wasi.fstflags_t` with type `u12`. Defaults to `0`.
    _: u12,
  };

  /// Use `std.os.wasi.inode_t` from `std.os.wasi`. Defined as `u64`.
  pub const inode_t = u64;

  /// Use `std.os.wasi.linkcount_t` from `std.os.wasi`. Defined as `u64`.
  pub const linkcount_t = u64;

  /// The `std.os.wasi.lookupflags_t` struct in `std.os.wasi`.
  pub const lookupflags_t = struct {

    /// Field of `std.os.wasi.lookupflags_t` with type `bool`. Defaults to `false`.
    SYMLINK_FOLLOW: bool,

    /// Field of `std.os.wasi.lookupflags_t` with type `u31`. Defaults to `0`.
    _: u31,
  };

  /// The `std.os.wasi.oflags_t` struct in `std.os.wasi`.
  pub const oflags_t = struct {

    /// Field of `std.os.wasi.oflags_t` with type `bool`. Defaults to `false`.
    CREAT: bool,

    /// Field of `std.os.wasi.oflags_t` with type `bool`. Defaults to `false`.
    DIRECTORY: bool,

    /// Field of `std.os.wasi.oflags_t` with type `bool`. Defaults to `false`.
    EXCL: bool,

    /// Field of `std.os.wasi.oflags_t` with type `bool`. Defaults to `false`.
    TRUNC: bool,

    /// Field of `std.os.wasi.oflags_t` with type `u12`. Defaults to `0`.
    _: u12,
  };

  /// The `std.os.wasi.preopentype_t` enum in `std.os.wasi`.
  pub const preopentype_t = enum {

    /// Use `.DIR` when a `std.os.wasi.preopentype_t` value is expected.
    DIR,
  };

  /// The `std.os.wasi.prestat_t` struct in `std.os.wasi`.
  pub const prestat_t = struct {

    /// Field of `std.os.wasi.prestat_t` with type `preopentype_t`.
    pr_type: preopentype_t,

    /// Field of `std.os.wasi.prestat_t` with type `prestat_u_t`.
    u: prestat_u_t,
  };

  /// The `std.os.wasi.prestat_dir_t` struct in `std.os.wasi`.
  pub const prestat_dir_t = struct {

    /// Field of `std.os.wasi.prestat_dir_t` with type `usize`.
    pr_name_len: usize,
  };

  /// The `std.os.wasi.prestat_u_t` union in `std.os.wasi`.
  pub const prestat_u_t = union {

    /// Use `.dir` when a `std.os.wasi.prestat_u_t` value is expected.
    dir,
  };

  /// Use `std.os.wasi.riflags_t` from `std.os.wasi`. Defined as `u16`.
  pub const riflags_t = u16;

  /// Use `std.os.wasi.roflags_t` from `std.os.wasi`. Defined as `u16`.
  pub const roflags_t = u16;

  /// The `std.os.wasi.SOCK` struct in `std.os.wasi`.
  pub const SOCK = struct {

    /// Use `std.os.wasi.SOCK.RECV_PEEK` from `std.os.wasi.SOCK`. Defined as `0x0001`.
    pub const RECV_PEEK: riflags_t = 0x0001;

    /// Use `std.os.wasi.SOCK.RECV_WAITALL` from `std.os.wasi.SOCK`. Defined as `0x0002`.
    pub const RECV_WAITALL: riflags_t = 0x0002;

    /// Use `std.os.wasi.SOCK.RECV_DATA_TRUNCATED` from `std.os.wasi.SOCK`. Defined as `0x0001`.
    pub const RECV_DATA_TRUNCATED: roflags_t = 0x0001;
  };

  /// The `std.os.wasi.rights_t` struct in `std.os.wasi`.
  pub const rights_t = struct {

    /// The right to invoke fd_datasync. If PATH_OPEN is set, includes the right to invoke
    /// path_open with fdflags_t.dsync.
    FD_DATASYNC: bool,

    /// The right to invoke fd_read and sock_recv. If FD_SEEK is set, includes the right to invoke
    /// fd_pread.
    FD_READ: bool,

    /// The right to invoke fd_seek. This flag implies FD_TELL.
    FD_SEEK: bool,

    /// The right to invoke fd_fdstat_set_flags.
    FD_FDSTAT_SET_FLAGS: bool,

    /// The right to invoke fd_sync. If PATH_OPEN is set, includes the right to invoke path_open
    /// with fdflags_t.RSYNC and fdflags_t.DSYNC.
    FD_SYNC: bool,

    /// The right to invoke fd_seek in such a way that the file offset remains unaltered (i.e.
    /// whence_t.CUR with offset zero), or to invoke fd_tell.
    FD_TELL: bool,

    /// The right to invoke fd_write and sock_send. If FD_SEEK is set, includes the right to invoke
    /// fd_pwrite.
    FD_WRITE: bool,

    /// The right to invoke fd_advise.
    FD_ADVISE: bool,

    /// The right to invoke fd_allocate.
    FD_ALLOCATE: bool,

    /// The right to invoke path_create_directory.
    PATH_CREATE_DIRECTORY: bool,

    /// If PATH_OPEN is set, the right to invoke path_open with oflags_t.CREAT.
    PATH_CREATE_FILE: bool,

    /// The right to invoke path_link with the file descriptor as the source directory.
    PATH_LINK_SOURCE: bool,

    /// The right to invoke path_link with the file descriptor as the target directory.
    PATH_LINK_TARGET: bool,

    /// The right to invoke path_open.
    PATH_OPEN: bool,

    /// The right to invoke fd_readdir.
    FD_READDIR: bool,

    /// The right to invoke path_readlink.
    PATH_READLINK: bool,

    /// The right to invoke path_rename with the file descriptor as the source directory.
    PATH_RENAME_SOURCE: bool,

    /// The right to invoke path_rename with the file descriptor as the target directory.
    PATH_RENAME_TARGET: bool,

    /// The right to invoke path_filestat_get.
    PATH_FILESTAT_GET: bool,

    /// The right to change a file's size. If PATH_OPEN is set, includes the right to invoke
    /// path_open with oflags_t.TRUNC. Note: there is no function named path_filestat_set_size.
    /// This follows POSIX design, which only has ftruncate and does not provide ftruncateat. While
    /// such function would be desirable from the API design perspective, there are virtually no
    /// use cases for it since no code written for POSIX systems would use it. Moreover,
    /// implementing it would require multiple syscalls, leading to inferior performance.
    PATH_FILESTAT_SET_SIZE: bool,

    /// The right to invoke path_filestat_set_times.
    PATH_FILESTAT_SET_TIMES: bool,

    /// The right to invoke fd_filestat_get.
    FD_FILESTAT_GET: bool,

    /// The right to invoke fd_filestat_set_size.
    FD_FILESTAT_SET_SIZE: bool,

    /// The right to invoke fd_filestat_set_times.
    FD_FILESTAT_SET_TIMES: bool,

    /// The right to invoke path_symlink.
    PATH_SYMLINK: bool,

    /// The right to invoke path_remove_directory.
    PATH_REMOVE_DIRECTORY: bool,

    /// The right to invoke path_unlink_file.
    PATH_UNLINK_FILE: bool,

    /// If FD_READ is set, includes the right to invoke poll_oneoff to subscribe to
    /// eventtype_t.FD_READ. If FD_WRITE is set, includes the right to invoke poll_oneoff to
    /// subscribe to eventtype_t.FD_WRITE.
    POLL_FD_READWRITE: bool,

    /// The right to invoke sock_shutdown.
    SOCK_SHUTDOWN: bool,

    /// The right to invoke sock_accept.
    SOCK_ACCEPT: bool,

    /// Field of `std.os.wasi.rights_t` with type `u34`. Defaults to `0`.
    _: u34,
  };

  /// The `std.os.wasi.sdflags_t` struct in `std.os.wasi`.
  pub const sdflags_t = struct {

    /// Field of `std.os.wasi.sdflags_t` with type `bool`. Defaults to `false`.
    RD: bool,

    /// Field of `std.os.wasi.sdflags_t` with type `bool`. Defaults to `false`.
    WR: bool,

    /// Field of `std.os.wasi.sdflags_t` with type `u6`. Defaults to `0`.
    _: u6,
  };

  /// Use `std.os.wasi.siflags_t` from `std.os.wasi`. Defined as `u16`.
  pub const siflags_t = u16;

  /// The `std.os.wasi.signal_t` enum in `std.os.wasi`.
  pub const signal_t = enum {

    /// Use `.NONE` when a `std.os.wasi.signal_t` value is expected.
    NONE,

    /// Use `.HUP` when a `std.os.wasi.signal_t` value is expected.
    HUP,

    /// Use `.INT` when a `std.os.wasi.signal_t` value is expected.
    INT,

    /// Use `.QUIT` when a `std.os.wasi.signal_t` value is expected.
    QUIT,

    /// Use `.ILL` when a `std.os.wasi.signal_t` value is expected.
    ILL,

    /// Use `.TRAP` when a `std.os.wasi.signal_t` value is expected.
    TRAP,

    /// Use `.ABRT` when a `std.os.wasi.signal_t` value is expected.
    ABRT,

    /// Use `.BUS` when a `std.os.wasi.signal_t` value is expected.
    BUS,

    /// Use `.FPE` when a `std.os.wasi.signal_t` value is expected.
    FPE,

    /// Use `.KILL` when a `std.os.wasi.signal_t` value is expected.
    KILL,

    /// Use `.USR1` when a `std.os.wasi.signal_t` value is expected.
    USR1,

    /// Use `.SEGV` when a `std.os.wasi.signal_t` value is expected.
    SEGV,

    /// Use `.USR2` when a `std.os.wasi.signal_t` value is expected.
    USR2,

    /// Use `.PIPE` when a `std.os.wasi.signal_t` value is expected.
    PIPE,

    /// Use `.ALRM` when a `std.os.wasi.signal_t` value is expected.
    ALRM,

    /// Use `.TERM` when a `std.os.wasi.signal_t` value is expected.
    TERM,

    /// Use `.CHLD` when a `std.os.wasi.signal_t` value is expected.
    CHLD,

    /// Use `.CONT` when a `std.os.wasi.signal_t` value is expected.
    CONT,

    /// Use `.STOP` when a `std.os.wasi.signal_t` value is expected.
    STOP,

    /// Use `.TSTP` when a `std.os.wasi.signal_t` value is expected.
    TSTP,

    /// Use `.TTIN` when a `std.os.wasi.signal_t` value is expected.
    TTIN,

    /// Use `.TTOU` when a `std.os.wasi.signal_t` value is expected.
    TTOU,

    /// Use `.URG` when a `std.os.wasi.signal_t` value is expected.
    URG,

    /// Use `.XCPU` when a `std.os.wasi.signal_t` value is expected.
    XCPU,

    /// Use `.XFSZ` when a `std.os.wasi.signal_t` value is expected.
    XFSZ,

    /// Use `.VTALRM` when a `std.os.wasi.signal_t` value is expected.
    VTALRM,

    /// Use `.PROF` when a `std.os.wasi.signal_t` value is expected.
    PROF,

    /// Use `.WINCH` when a `std.os.wasi.signal_t` value is expected.
    WINCH,

    /// Use `.POLL` when a `std.os.wasi.signal_t` value is expected.
    POLL,

    /// Use `.PWR` when a `std.os.wasi.signal_t` value is expected.
    PWR,

    /// Use `.SYS` when a `std.os.wasi.signal_t` value is expected.
    SYS,
  };

  /// Use `std.os.wasi.subclockflags_t` from `std.os.wasi`. Defined as `u16`.
  pub const subclockflags_t = u16;

  /// Use `std.os.wasi.SUBSCRIPTION_CLOCK_ABSTIME` from `std.os.wasi`. Defined as `0x0001`.
  pub const SUBSCRIPTION_CLOCK_ABSTIME: subclockflags_t = 0x0001;

  /// The `std.os.wasi.subscription_t` struct in `std.os.wasi`.
  pub const subscription_t = struct {

    /// Field of `std.os.wasi.subscription_t` with type `userdata_t`.
    userdata: userdata_t,

    /// Field of `std.os.wasi.subscription_t` with type `subscription_u_t`.
    u: subscription_u_t,
  };

  /// The `std.os.wasi.subscription_clock_t` struct in `std.os.wasi`.
  pub const subscription_clock_t = struct {

    /// Field of `std.os.wasi.subscription_clock_t` with type `clockid_t`.
    id: clockid_t,

    /// Field of `std.os.wasi.subscription_clock_t` with type `timestamp_t`.
    timeout: timestamp_t,

    /// Field of `std.os.wasi.subscription_clock_t` with type `timestamp_t`.
    precision: timestamp_t,

    /// Field of `std.os.wasi.subscription_clock_t` with type `subclockflags_t`.
    flags: subclockflags_t,
  };

  /// The `std.os.wasi.subscription_fd_readwrite_t` struct in `std.os.wasi`.
  pub const subscription_fd_readwrite_t = struct {

    /// Field of `std.os.wasi.subscription_fd_readwrite_t` with type `fd_t`.
    fd: fd_t,
  };

  /// The `std.os.wasi.subscription_u_t` struct in `std.os.wasi`.
  pub const subscription_u_t = struct {

    /// Field of `std.os.wasi.subscription_u_t` with type `eventtype_t`.
    tag: eventtype_t,

    /// Field of `std.os.wasi.subscription_u_t` with type `subscription_u_u_t`.
    u: subscription_u_u_t,
  };

  /// The `std.os.wasi.subscription_u_u_t` union in `std.os.wasi`.
  pub const subscription_u_u_t = union {

    /// Use `.clock` when a `std.os.wasi.subscription_u_u_t` value is expected.
    clock,

    /// Use `.fd_read` when a `std.os.wasi.subscription_u_u_t` value is expected.
    fd_read,

    /// Use `.fd_write` when a `std.os.wasi.subscription_u_u_t` value is expected.
    fd_write,
  };

  /// Nanoseconds.
  pub const timestamp_t = u64;

  /// Use `std.os.wasi.userdata_t` from `std.os.wasi`. Defined as `u64`.
  pub const userdata_t = u64;

  /// Use `std.os.wasi.whence_t` from `std.os.wasi`. Defined as `enum(u8) { SET, CUR, END }`.
  pub const whence_t = enum(u8) { SET, CUR, END };
};
