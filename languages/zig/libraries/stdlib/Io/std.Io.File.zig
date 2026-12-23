const std = @import("std");

/// Access `std.Io.File` after `const std = @import("std");`.
pub const File = struct {

  /// The `std.Io.File.Flags` struct in `std.Io.File`.
  pub const Flags = struct {

    /// * true:
    ///   - windows: opened with MODE.IO.ASYNCHRONOUS
    ///   - POSIX: O_NONBLOCK is set
    /// * false:
    ///   - windows: opened with SYNCHRONOUS_ALERT or SYNCHRONOUS_NONALERT, or
    ///     not a file.
    ///   - POSIX: O_NONBLOCK is unset
    nonblocking: bool,
  };

  /// Use `std.Io.File.Handle` from `std.Io.File`. Defined as `std.posix.fd_t`.
  pub const Handle = std.posix.fd_t;

  /// Use `std.Io.File.INode` from `std.Io.File`. Defined as `std.posix.ino_t`.
  pub const INode = std.posix.ino_t;

  /// Use `std.Io.File.NLink` from `std.Io.File`. Defined as `std.posix.nlink_t`.
  pub const NLink = std.posix.nlink_t;

  /// Use `std.Io.File.Uid` from `std.Io.File`. Defined as `std.posix.uid_t`.
  pub const Uid = std.posix.uid_t;

  /// Use `std.Io.File.Gid` from `std.Io.File`. Defined as `std.posix.gid_t`.
  pub const Gid = std.posix.gid_t;

  /// Use `std.Io.File.BlockSize` from `std.Io.File`. Defined as `u32`.
  pub const BlockSize = u32;

  /// The `std.Io.File.Kind` enum in `std.Io.File`.
  pub const Kind = enum {

    /// Use `.block_device` when a `std.Io.File.Kind` value is expected.
    block_device,

    /// Use `.character_device` when a `std.Io.File.Kind` value is expected.
    character_device,

    /// Use `.directory` when a `std.Io.File.Kind` value is expected.
    directory,

    /// Use `.named_pipe` when a `std.Io.File.Kind` value is expected.
    named_pipe,

    /// Use `.sym_link` when a `std.Io.File.Kind` value is expected.
    sym_link,

    /// Use `.file` when a `std.Io.File.Kind` value is expected.
    file,

    /// Use `.unix_domain_socket` when a `std.Io.File.Kind` value is expected.
    unix_domain_socket,

    /// Use `.whiteout` when a `std.Io.File.Kind` value is expected.
    whiteout,

    /// Use `.door` when a `std.Io.File.Kind` value is expected.
    door,

    /// Use `.event_port` when a `std.Io.File.Kind` value is expected.
    event_port,

    /// Use `.unknown` when a `std.Io.File.Kind` value is expected.
    unknown,
  };

  /// The `std.Io.File.Stat` struct in `std.Io.File`.
  pub const Stat = struct {

    /// A number that the system uses to point to the file metadata. This
    /// number is not guaranteed to be unique across time, as some file
    /// systems may reuse an inode after its file has been deleted. Some
    /// systems may change the inode of a file over time.
    ///
    /// On Linux, the inode is a structure that stores the metadata, and
    /// the inode _number_ is what you see here: the index number of the
    /// inode.
    ///
    /// The FileIndex on Windows is similar. It is a number for a file that
    /// is unique to each filesystem.
    inode: INode,

    /// Field of `std.Io.File.Stat` with type `NLink`.
    nlink: NLink,

    /// Field of `std.Io.File.Stat` with type `u64`.
    size: u64,

    /// Field of `std.Io.File.Stat` with type `Permissions`.
    permissions: Permissions,

    /// Field of `std.Io.File.Stat` with type `Kind`.
    kind: Kind,

    /// Last access time in nanoseconds, relative to UTC 1970-01-01.
    ///
    /// Filesystems generally find this value problematic to keep updated since
    /// it turns read-only file system accesses into file system mutations.
    /// Some systems report stale values, and some systems explicitly refuse to
    /// report this value. The latter case is handled by `null`.
    atime: ?Io.Timestamp,

    /// Last modification time in nanoseconds, relative to UTC 1970-01-01.
    mtime: Io.Timestamp,

    /// Last status/metadata change time in nanoseconds, relative to UTC 1970-01-01.
    ctime: Io.Timestamp,

    /// Smallest chunk length in bytes appropriate for optimal I/O. This will
    /// be set to `1` for operating systems or file systems that do not
    /// recognize this concept. Not always a power of two.
    block_size: BlockSize,
  };

  /// Call `std.Io.File.stdout()`. The result type is `File`.
  pub fn stdout() File { unreachable; }

  /// Call `std.Io.File.stderr()`. The result type is `File`.
  pub fn stderr() File { unreachable; }

  /// Call `std.Io.File.stdin()`. The result type is `File`.
  pub fn stdin() File { unreachable; }

  /// Use `std.Io.File.StatError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const StatError = undefined;

  /// Returns `Stat` containing basic information about the `File`.
  pub fn stat(file: File, io: Io) StatError!Stat { unreachable; }

  /// The `std.Io.File.Lock` enum in `std.Io.File`.
  pub const Lock = enum {

    /// Use `.none` when a `std.Io.File.Lock` value is expected.
    none,

    /// Use `.shared` when a `std.Io.File.Lock` value is expected.
    shared,

    /// Use `.exclusive` when a `std.Io.File.Lock` value is expected.
    exclusive,
  };

  /// Use `std.Io.File.OpenError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const OpenError = undefined;

  /// Call `std.Io.File.close(file: File, io: Io)`. The result type is `void`.
  pub fn close(file: File, io: Io) void { unreachable; }

  /// Call `std.Io.File.closeMany(io: Io, files: []const File)`. The result type is `void`.
  pub fn closeMany(io: Io, files: []const File) void { unreachable; }

  /// Use `std.Io.File.SyncError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const SyncError = undefined;

  /// Blocks until all pending file contents and metadata modifications for the
  /// file have been synchronized with the underlying filesystem.
  ///
  /// This does not ensure that metadata for the directory containing the file
  /// has also reached disk.
  pub fn sync(file: File, io: Io) SyncError!void { unreachable; }

  /// Test whether the file refers to a terminal (similar to libc "isatty").
  ///
  /// See also:
  /// * `enableAnsiEscapeCodes`
  /// * `supportsAnsiEscapeCodes`.
  pub fn isTty(file: File, io: Io) Io.Cancelable!bool { unreachable; }

  /// Use `std.Io.File.EnableAnsiEscapeCodesError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const EnableAnsiEscapeCodesError = undefined;

  /// Call `std.Io.File.enableAnsiEscapeCodes(file: File, io: Io)`. The result type is `EnableAnsiEscapeCodesError!void`.
  pub fn enableAnsiEscapeCodes(file: File, io: Io) EnableAnsiEscapeCodesError!void { unreachable; }

  /// Test whether ANSI escape codes will be treated as such without
  /// attempting to enable support for ANSI escape codes.
  pub fn supportsAnsiEscapeCodes(file: File, io: Io) Io.Cancelable!bool { unreachable; }

  /// Use `std.Io.File.SetLengthError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const SetLengthError = undefined;

  /// Truncates or expands the file, populating any new data with zeroes.
  ///
  /// The file offset after this call is left unchanged.
  ///
  /// This function operates on an open file handle. There is not an equivalent
  /// function in `Dir` which operates on paths because generally, such
  /// functionality will introduce Time-Of-Check, Time-Of-Use (TOCTOU) bugs. In
  /// the rare case when those semantics are actually needed, it is reasonable to
  /// open the file with the truncate flag.
  pub fn setLength(file: File, io: Io, new_length: u64) SetLengthError!void { unreachable; }

  /// Use `std.Io.File.LengthError` from `std.Io.File`. Defined as `StatError`.
  pub const LengthError = StatError;

  /// Retrieve the ending byte index of the file.
  ///
  /// Sometimes cheaper than `stat` if only the length is needed.
  pub fn length(file: File, io: Io) LengthError!u64 { unreachable; }

  /// Use `std.Io.File.SetPermissionsError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const SetPermissionsError = undefined;

  /// Also known as "chmod".
  ///
  /// The process must have the correct privileges in order to do this
  /// successfully, or must have the effective user ID matching the owner of the
  /// file.
  pub fn setPermissions(file: File, io: Io, new_permissions: Permissions) SetPermissionsError!void { unreachable; }

  /// Use `std.Io.File.SetOwnerError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const SetOwnerError = undefined;

  /// Also known as "chown".
  ///
  /// The process must have the correct privileges in order to do this
  /// successfully. The group may be changed by the owner of the file to any
  /// group of which the owner is a member. If the owner or group is specified as
  /// `null`, the ID is not changed.
  pub fn setOwner(file: File, io: Io, owner: ?Uid, group: ?Gid) SetOwnerError!void { unreachable; }

  /// Cross-platform representation of permissions on a file.
  ///
  /// On POSIX systems this corresponds to "mode" and on Windows this corresponds to "attributes".
  pub const Permissions = enum {

    /// Use `.default_file` when a `std.Io.File.Permissions` value is expected.
    default_file,

    /// Use `std.Io.File.Permissions.default_dir` from `std.Io.File.Permissions`. Defined as `.default_file`.
    pub const default_dir: @This() = .default_file;

    /// Use `std.Io.File.Permissions.executable_file` from `std.Io.File.Permissions`. Defined as `.default_file`.
    pub const executable_file: @This() = .default_file;

    /// Use `std.Io.File.Permissions.has_executable_bit` from `std.Io.File.Permissions`. Defined as `false`.
    pub const has_executable_bit = false;

    /// Call `std.Io.File.Permissions.toAttributes(self: @This())`. The result type is `windows.FILE.ATTRIBUTE`.
    pub fn toAttributes(self: @This()) windows.FILE.ATTRIBUTE { unreachable; }

    /// Call `std.Io.File.Permissions.readOnly(self: @This())`. The result type is `bool`.
    pub fn readOnly(self: @This()) bool { unreachable; }

    /// Call `std.Io.File.Permissions.setReadOnly(self: @This(), read_only: bool)`. The result type is `@This()`.
    pub fn setReadOnly(self: @This(), read_only: bool) @This() { unreachable; }
  };

  /// Use `std.Io.File.SetTimestampsError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const SetTimestampsError = undefined;

  /// The `std.Io.File.SetTimestampsOptions` struct in `std.Io.File`.
  pub const SetTimestampsOptions = struct {

    /// Field of `std.Io.File.SetTimestampsOptions` with type `SetTimestamp`. Defaults to `.unchanged`.
    access_timestamp: SetTimestamp,

    /// Field of `std.Io.File.SetTimestampsOptions` with type `SetTimestamp`. Defaults to `.unchanged`.
    modify_timestamp: SetTimestamp,
  };

  /// The `std.Io.File.SetTimestamp` union in `std.Io.File`.
  pub const SetTimestamp = union {

    /// Leave the existing timestamp unmodified.
    unchanged,

    /// Set to current time using `Io.Clock.real`.
    now,

    /// Set to provided timestamp using `Io.Clock.real`.
    new,

    /// Convenience for interacting with `Stat`, in which `null` indicates `unchanged`.
    pub fn init(optional: ?Io.Timestamp) SetTimestamp { unreachable; }
  };

  /// The granularity that ultimately is stored depends on the combination of
  /// operating system and file system. When a value as provided that exceeds
  /// this range, the value is clamped to the maximum.
  pub fn setTimestamps(file: File, io: Io, options: SetTimestampsOptions) SetTimestampsError!void { unreachable; }

  /// Sets the accessed and modification timestamps of `file` to the current wall
  /// clock time.
  ///
  /// The granularity that ultimately is stored depends on the combination of
  /// operating system and file system.
  pub fn setTimestampsNow(file: File, io: Io) SetTimestampsError!void { unreachable; }

  /// Use `std.Io.File.ReadStreamingError` from `std.Io.File`. Defined as `error{EndOfStream} || Reader.Error`.
  pub const ReadStreamingError = error{EndOfStream} || Reader.Error;

  /// May return fewer bytes than buffer space available, including 0.
  /// End-of-stream is indicated by `error.EndOfStream`.
  ///
  /// See also:
  /// * `reader`
  pub fn readStreaming(file: File, io: Io, buffer: []const []u8) ReadStreamingError!usize { unreachable; }

  /// Use `std.Io.File.ReadPositionalError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const ReadPositionalError = undefined;

  /// Returns 0 on stream end or if `buffer` has no space available for data.
  ///
  /// See also:
  /// * `reader`
  pub fn readPositional(file: File, io: Io, buffer: []const []u8, offset: u64) ReadPositionalError!usize { unreachable; }

  /// Use `std.Io.File.WritePositionalError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const WritePositionalError = undefined;

  /// See also:
  /// * `writer`
  pub fn writePositional(file: File, io: Io, buffer: []const []const u8, offset: u64) WritePositionalError!usize { unreachable; }

  /// Equivalent to creating a positional writer, writing `bytes`, and then flushing.
  pub fn writePositionalAll(file: File, io: Io, bytes: []const u8, offset: u64) WritePositionalError!void { unreachable; }

  /// Use `std.Io.File.SeekError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const SeekError = undefined;

  /// Use `std.Io.File.WriteFilePositionalError` from `std.Io.File`. Defined as `Writer.WriteFileError || error{Unseekable}`.
  pub const WriteFilePositionalError = Writer.WriteFileError || error{Unseekable};

  /// Defaults to positional reading; falls back to streaming.
  ///
  /// Positional is more threadsafe, since the global seek position is not
  /// affected.
  ///
  /// See also:
  /// * `readerStreaming`
  pub fn reader(file: File, io: Io, buffer: []u8) Reader { unreachable; }

  /// Equivalent to creating a positional reader and reading multiple times to fill `buffer`.
  ///
  /// Returns number of bytes read into `buffer`. If less than `buffer.len`, end of file occurred.
  ///
  /// See also:
  /// * `reader`
  pub fn readPositionalAll(file: File, io: Io, buffer: []u8, offset: u64) ReadPositionalError!usize { unreachable; }

  /// Positional is more threadsafe, since the global seek position is not
  /// affected, but when such syscalls are not available, preemptively
  /// initializing in streaming mode skips a failed syscall.
  ///
  /// See also:
  /// * `reader`
  pub fn readerStreaming(file: File, io: Io, buffer: []u8) Reader { unreachable; }

  /// Defaults to positional reading; falls back to streaming.
  ///
  /// Positional is more threadsafe, since the global seek position is not
  /// affected.
  pub fn writer(file: File, io: Io, buffer: []u8) Writer { unreachable; }

  /// Positional is more threadsafe, since the global seek position is not
  /// affected, but when such syscalls are not available, preemptively
  /// initializing in streaming mode will skip a failed syscall.
  pub fn writerStreaming(file: File, io: Io, buffer: []u8) Writer { unreachable; }

  /// This is a low-level API that calls the `Io` interface function directly.
  /// For a higher level API, see `writerStreaming`.
  pub fn writeStreaming(file: File, io: Io, header: []const u8, data: []const []const u8, splat: usize) Writer.Error!usize { unreachable; }

  /// Equivalent to creating a streaming writer, writing `bytes`, and then flushing.
  pub fn writeStreamingAll(file: File, io: Io, bytes: []const u8) Writer.Error!void { unreachable; }

  /// Use `std.Io.File.LockError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const LockError = undefined;

  /// Blocks when an incompatible lock is held by another process. A process may
  /// hold only one type of lock (shared or exclusive) on a file. When a process
  /// terminates in any way, the lock is released.
  ///
  /// Assumes the file is unlocked.
  pub fn lock(file: File, io: Io, l: Lock) LockError!void { unreachable; }

  /// Assumes the file is locked.
  pub fn unlock(file: File, io: Io) void { unreachable; }

  /// Attempts to obtain a lock, returning `true` if the lock is obtained, and
  /// `false` if there was an existing incompatible lock held. A process may hold
  /// only one type of lock (shared or exclusive) on a file. When a process
  /// terminates in any way, the lock is released.
  ///
  /// Assumes the file is unlocked.
  pub fn tryLock(file: File, io: Io, l: Lock) LockError!bool { unreachable; }

  /// Use `std.Io.File.DowngradeLockError` from `std.Io.File`. Defined as `Io.Cancelable || Io.UnexpectedError`.
  pub const DowngradeLockError = Io.Cancelable || Io.UnexpectedError;

  /// Assumes the file is already locked in exclusive mode.
  /// Atomically modifies the lock to be in shared mode, without releasing it.
  pub fn downgradeLock(file: File, io: Io) LockError!void { unreachable; }

  /// Use `std.Io.File.RealPathError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const RealPathError = undefined;

  /// Obtains the canonicalized absolute path name corresponding to an open file
  /// handle.
  ///
  /// This function has limited platform support, and using it can lead to
  /// unnecessary failures and race conditions. It is generally advisable to
  /// avoid this function entirely.
  pub fn realPath(file: File, io: Io, out_buffer: []u8) RealPathError!usize { unreachable; }

  /// The `std.Io.File.HardLinkOptions` struct in `std.Io.File`.
  pub const HardLinkOptions = struct {

    /// Field of `std.Io.File.HardLinkOptions` with type `bool`. Defaults to `false`.
    follow_symlinks: bool,
  };

  /// Use `std.Io.File.HardLinkError` from `std.Io.File`. See `File.zig` for the target-specific definition.
  pub const HardLinkError = undefined;

  /// Call `std.Io.File.hardLink(file: File, io: Io, new_dir: Dir, new_sub_path: []const u8, options: HardLinkOptions)`. The result type is `HardLinkError!void`.
  pub fn hardLink(file: File, io: Io, new_dir: Dir, new_sub_path: []const u8, options: HardLinkOptions) HardLinkError!void { unreachable; }

  /// Call `std.Io.File.createMemoryMap(file: File, io: Io, options: MemoryMap.CreateOptions)`. The result type is `MemoryMap.CreateError!MemoryMap`.
  pub fn createMemoryMap(file: File, io: Io, options: MemoryMap.CreateOptions) MemoryMap.CreateError!MemoryMap { unreachable; }
};
