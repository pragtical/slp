const std = @import("std");

/// Access `std.Io.Threaded` after `const std = @import("std");`.
pub const Threaded = struct {

  /// The `std.Io.Threaded.Csprng` struct in `std.Io.Threaded`.
  pub const Csprng = struct {

    /// Field of `std.Io.Threaded.Csprng` with type `std.Random.DefaultCsprng`.
    rng: std.Random.DefaultCsprng,

    /// Use `std.Io.Threaded.Csprng.uninitialized` from `std.Io.Threaded.Csprng`. See `Threaded.zig` for the target-specific definition.
    pub const uninitialized: Csprng = undefined;

    /// Use `std.Io.Threaded.Csprng.seed_len` from `std.Io.Threaded.Csprng`. Defined as `std.Random.DefaultCsprng.secret_seed_length`.
    pub const seed_len = std.Random.DefaultCsprng.secret_seed_length;

    /// Call `std.Io.Threaded.Csprng.isInitialized(c: *const Csprng)`. The result type is `bool`.
    pub fn isInitialized(c: *const Csprng) bool { unreachable; }
  };

  /// Use `std.Io.Threaded.Argv0` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const Argv0 = undefined;

  /// The `std.Io.Threaded.Environ` struct in `std.Io.Threaded`.
  pub const Environ = struct {

    /// Unmodified data directly from the OS.
    process_environ: process.Environ,

    /// Protected by `mutex`. Memoized based on `process_environ`. Tracks whether the
    /// environment variables are present, ignoring their value.
    exist: Exist,

    /// Protected by `mutex`. Memoized based on `process_environ`.
    string: String,

    /// ZIG_PROGRESS
    zig_progress_file: std.Progress.ParentFileError!File,

    /// Protected by `mutex`. Tracks the problem, if any, that occurred when
    /// trying to scan environment variables.
    ///
    /// Errors are only possible on WASI.
    err: ?Error,

    /// Use `std.Io.Threaded.Environ.empty` from `std.Io.Threaded.Environ`. Defined as `.{ .process_environ = .empty }`.
    pub const empty: Environ = .{ .process_environ = .empty };

    /// Use `std.Io.Threaded.Environ.Error` from `std.Io.Threaded.Environ`. Defined as `Allocator.Error || Io.UnexpectedError`.
    pub const Error = Allocator.Error || Io.UnexpectedError;

    /// The `std.Io.Threaded.Environ.Exist` struct in `std.Io.Threaded.Environ`.
    pub const Exist = struct {

      /// Field of `std.Io.Threaded.Environ.Exist` with type `bool`. Defaults to `false`.
      NO_COLOR: bool,

      /// Field of `std.Io.Threaded.Environ.Exist` with type `bool`. Defaults to `false`.
      CLICOLOR_FORCE: bool,
    };

    /// Use `std.Io.Threaded.Environ.String` from `std.Io.Threaded.Environ`. See `Threaded.zig` for the target-specific definition.
    pub const String = undefined;

    /// Call `std.Io.Threaded.Environ.scan(environ: *Environ, allocator: Allocator)`. The result type is `void`.
    pub fn scan(environ: *Environ, allocator: Allocator) void { unreachable; }
  };

  /// Use `std.Io.Threaded.NullFile` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const NullFile = undefined;

  /// Use `std.Io.Threaded.RandomFile` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const RandomFile = undefined;

  /// Use `std.Io.Threaded.PipeFile` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const PipeFile = undefined;

  /// The `std.Io.Threaded.Pid` enum in `std.Io.Threaded`.
  pub const Pid = enum {

    /// Use `.unknown` when a `std.Io.Threaded.Pid` value is expected.
    unknown,
  };

  /// The `std.Io.Threaded.UseSendfile` enum in `std.Io.Threaded`.
  pub const UseSendfile = enum {

    /// Use `.enabled` when a `std.Io.Threaded.UseSendfile` value is expected.
    enabled,

    /// Use `.disabled` when a `std.Io.Threaded.UseSendfile` value is expected.
    disabled,

    /// Use `std.Io.Threaded.UseSendfile.default` from `std.Io.Threaded.UseSendfile`. Defined as `.enabled`.
    pub const default: UseSendfile = .enabled;
  };

  /// The `std.Io.Threaded.UseCopyFileRange` enum in `std.Io.Threaded`.
  pub const UseCopyFileRange = enum {

    /// Use `.enabled` when a `std.Io.Threaded.UseCopyFileRange` value is expected.
    enabled,

    /// Use `.disabled` when a `std.Io.Threaded.UseCopyFileRange` value is expected.
    disabled,

    /// Use `std.Io.Threaded.UseCopyFileRange.default` from `std.Io.Threaded.UseCopyFileRange`. Defined as `.enabled`.
    pub const default: UseCopyFileRange = .enabled;
  };

  /// The `std.Io.Threaded.UseFcopyfile` enum in `std.Io.Threaded`.
  pub const UseFcopyfile = enum {

    /// Use `.enabled` when a `std.Io.Threaded.UseFcopyfile` value is expected.
    enabled,

    /// Use `.disabled` when a `std.Io.Threaded.UseFcopyfile` value is expected.
    disabled,

    /// Use `std.Io.Threaded.UseFcopyfile.default` from `std.Io.Threaded.UseFcopyfile`. Defined as `.enabled`.
    pub const default: UseFcopyfile = .enabled;
  };

  /// The `std.Io.Threaded.UseFchmodat2` enum in `std.Io.Threaded`.
  pub const UseFchmodat2 = enum {

    /// Use `.enabled` when a `std.Io.Threaded.UseFchmodat2` value is expected.
    enabled,

    /// Use `.disabled` when a `std.Io.Threaded.UseFchmodat2` value is expected.
    disabled,

    /// Use `std.Io.Threaded.UseFchmodat2.default` from `std.Io.Threaded.UseFchmodat2`. Defined as `.enabled`.
    pub const default: UseFchmodat2 = .enabled;
  };

  /// Use `std.Io.Threaded.apc_align` from `std.Io.Threaded`. Defined as `@max(default_fn_align, 2)`.
  pub const apc_align = @max(default_fn_align, 2);

  /// Call `std.Io.Threaded.waitForApcOrAlert()`. The result type is `void`.
  pub fn waitForApcOrAlert() void { unreachable; }

  /// Use `std.Io.Threaded.max_iovecs_len` from `std.Io.Threaded`. Defined as `8`.
  pub const max_iovecs_len = 8;

  /// Use `std.Io.Threaded.splat_buffer_size` from `std.Io.Threaded`. Defined as `64`.
  pub const splat_buffer_size = 64;

  /// Use `std.Io.Threaded.default_PATH` from `std.Io.Threaded`. Defined as `"/usr/local/bin:/bin:/usr/bin"`.
  pub const default_PATH = "/usr/local/bin:/bin:/usr/bin";

  /// The `std.Io.Threaded.InitOptions` struct in `std.Io.Threaded`.
  pub const InitOptions = struct {

    /// Affects how many bytes are memory-mapped for threads.
    stack_size: usize,

    /// Maximum thread pool size (excluding main thread) when dispatching async
    /// tasks. Until this limit, calls to `Io.async` when all threads are busy will
    /// cause a new thread to be spawned and permanently added to the pool. After
    /// this limit, calls to `Io.async` when all threads are busy run the task
    /// immediately.
    ///
    /// Defaults to one less than the number of logical CPU cores.
    ///
    /// Protected by `Threaded.mutex` once the I/O instance is already in use. See
    /// `setAsyncLimit`.
    async_limit: ?Io.Limit,

    /// Maximum thread pool size (excluding main thread) for dispatching concurrent
    /// tasks. Until this limit, calls to `Io.concurrent` will increase the thread
    /// pool size.
    ///
    /// After this number, calls to `Io.concurrent` return `error.ConcurrencyUnavailable`.
    concurrent_limit: Io.Limit,

    /// Affects the following operations:
    /// * `processExecutablePath` on OpenBSD and Haiku.
    argv0: Argv0,

    /// Affects the following operations:
    /// * `fileIsTty`
    /// * `processExecutablePath` on OpenBSD and Haiku (observes "PATH").
    /// * `processSpawn`, `processSpawnPath`, `processReplace`, `processReplacePath`
    environ: process.Environ,

    /// If set to `true`, `File.MemoryMap` APIs will always take the fallback path.
    disable_memory_mapping: bool,
  };

  /// Related:
  /// * `init_single_threaded`
  pub fn init(gpa: Allocator, options: InitOptions) Threaded { unreachable; }

  /// Statically initialize such that calls to `Io.VTable.concurrent` will fail
  /// with `error.ConcurrencyUnavailable`.
  ///
  /// When initialized this way:
  /// * cancel requests have no effect.
  /// * `deinit` is safe, but unnecessary to call.
  pub const init_single_threaded: Threaded = undefined;

  /// In general, the application is responsible for choosing the `Io`
  /// implementation and library code should accept an `Io` parameter rather than
  /// accessing this declaration. Most code should avoid referencing this
  /// declaration entirely.
  ///
  /// However, in some cases such as debugging, it is desirable to hardcode a
  /// reference to this `Io` implementation.
  ///
  /// This instance does not support concurrency or cancelation.
  pub const global_single_threaded: *Threaded = &global_single_threaded_instance;

  /// Call `std.Io.Threaded.setAsyncLimit(t: *Threaded, new_limit: Io.Limit)`. The result type is `void`.
  pub fn setAsyncLimit(t: *Threaded, new_limit: Io.Limit) void { unreachable; }

  /// Call `std.Io.Threaded.deinit(t: *Threaded)`. The result type is `void`.
  pub fn deinit(t: *Threaded) void { unreachable; }

  /// Call `std.Io.Threaded.io(t: *Threaded)`. The result type is `Io`.
  pub fn io(t: *Threaded) Io { unreachable; }

  /// Use `std.Io.Threaded.socket_flags_unsupported` from `std.Io.Threaded`. Defined as `is_darwin or native_os == .haiku`.
  pub const socket_flags_unsupported = is_darwin or native_os == .haiku;

  /// Call `std.Io.Threaded.dirOpenFileWtf16(dir_handle: ?windows.HANDLE, sub_path_w: []const u16, flags: Dir.OpenFileOptions)`. The result type is `File.OpenError!File`.
  pub fn dirOpenFileWtf16(dir_handle: ?windows.HANDLE, sub_path_w: []const u16, flags: Dir.OpenFileOptions) File.OpenError!File { unreachable; }

  /// Call `std.Io.Threaded.dirOpenDirWindows(dir: Dir, sub_path_w: []const u16, options: Dir.OpenOptions)`. The result type is `Dir.OpenError!Dir`.
  pub fn dirOpenDirWindows(dir: Dir, sub_path_w: []const u16, options: Dir.OpenOptions) Dir.OpenError!Dir { unreachable; }

  /// Specifies how to format volume path in the result of `GetFinalPathNameByHandle`.
  /// Defaults to DOS volume names.
  pub const GetFinalPathNameByHandleFormat = struct {
  };

  /// Use `std.Io.Threaded.GetFinalPathNameByHandleError` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const GetFinalPathNameByHandleError = undefined;

  /// Returns canonical (normalized) path of handle.
  /// Use `GetFinalPathNameByHandleFormat` to specify whether the path is meant to include
  /// NT or DOS volume name (e.g., `\Device\HarddiskVolume0\foo.txt` versus `C:\foo.txt`).
  /// If DOS volume name format is selected, note that this function does *not* prepend
  /// `\\?\` prefix to the resultant path.
  pub fn GetFinalPathNameByHandle(hFile: windows.HANDLE, fmt: GetFinalPathNameByHandleFormat, out_buffer: []u16) GetFinalPathNameByHandleError![]u16 { unreachable; }

  /// Use `std.Io.Threaded.QueryObjectNameError` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const QueryObjectNameError = undefined;

  /// Call `std.Io.Threaded.QueryObjectName(handle: windows.HANDLE, out_buffer: []u16)`. The result type is `QueryObjectNameError![]u16`.
  pub fn QueryObjectName(handle: windows.HANDLE, out_buffer: []u16) QueryObjectNameError![]u16 { unreachable; }

  /// Converts the `path` to WTF16, null-terminated. If the path contains any
  /// namespace prefix, or is anything but a relative path (rooted, drive relative,
  /// etc) the result will have the NT-style prefix `\??\`.
  ///
  /// Similar to RtlDosPathNameToNtPathName_U with a few differences:
  /// - Does not allocate on the heap.
  /// - Relative paths are kept as relative unless they contain too many ..
  ///   components, in which case they are resolved against the `dir` if it
  ///   is non-null, or the CWD if it is null.
  /// - Special case device names like COM1, NUL, etc are not handled specially (TODO)
  /// - . and space are not stripped from the end of relative paths (potential TODO)
  pub fn wToPrefixedFileW(dir: ?windows.HANDLE, path: [:0]const u16, options: Wtf16ToPrefixedFileWOptions) Wtf16ToPrefixedFileWError!WindowsPathSpace { unreachable; }

  /// Use `std.Io.Threaded.Wtf8ToPrefixedFileWError` from `std.Io.Threaded`. Defined as `Wtf16ToPrefixedFileWError`.
  pub const Wtf8ToPrefixedFileWError = Wtf16ToPrefixedFileWError;

  /// Same as `wToPrefixedFileW` but accepts a WTF-8 encoded path.
  /// https://wtf-8.codeberg.page/
  pub fn sliceToPrefixedFileW(dir: ?windows.HANDLE, path: []const u8, options: Wtf16ToPrefixedFileWOptions) Wtf8ToPrefixedFileWError!WindowsPathSpace { unreachable; }

  /// The `std.Io.Threaded.WindowsPathSpace` struct in `std.Io.Threaded`.
  pub const WindowsPathSpace = struct {

    /// Field of `std.Io.Threaded.WindowsPathSpace` with type `[windows.PATH_MAX_WIDE:0]u16`.
    data: [windows.PATH_MAX_WIDE:0]u16,

    /// Field of `std.Io.Threaded.WindowsPathSpace` with type `usize`.
    len: usize,

    /// Call `std.Io.Threaded.WindowsPathSpace.span(wps: *const WindowsPathSpace)`. The result type is `[:0]const u16`.
    pub fn span(wps: *const WindowsPathSpace) [:0]const u16 { unreachable; }

    /// Call `std.Io.Threaded.WindowsPathSpace.string(wps: *const WindowsPathSpace)`. The result type is `windows.UNICODE_STRING`.
    pub fn string(wps: *const WindowsPathSpace) windows.UNICODE_STRING { unreachable; }
  };

  /// The `std.Io.Threaded.PosixAddress` union in `std.Io.Threaded`.
  pub const PosixAddress = union {

    /// Use `.any` when a `std.Io.Threaded.PosixAddress` value is expected.
    any,

    /// Use `.in` when a `std.Io.Threaded.PosixAddress` value is expected.
    in,

    /// Use `.in6` when a `std.Io.Threaded.PosixAddress` value is expected.
    in6,
  };

  /// Call `std.Io.Threaded.posixAddressFamily(a: *const IpAddress)`. The result type is `posix.sa_family_t`.
  pub fn posixAddressFamily(a: *const IpAddress) posix.sa_family_t { unreachable; }

  /// Call `std.Io.Threaded.addressFromPosix(posix_address: *const PosixAddress)`. The result type is `IpAddress`.
  pub fn addressFromPosix(posix_address: *const PosixAddress) IpAddress { unreachable; }

  /// Call `std.Io.Threaded.addressToPosix(a: *const IpAddress, storage: *PosixAddress)`. The result type is `posix.socklen_t`.
  pub fn addressToPosix(a: *const IpAddress, storage: *PosixAddress) posix.socklen_t { unreachable; }

  /// Call `std.Io.Threaded.errnoBug(err: posix.E)`. The result type is `Io.UnexpectedError`.
  pub fn errnoBug(err: posix.E) Io.UnexpectedError { unreachable; }

  /// Call `std.Io.Threaded.posixSocketModeProtocol(family: posix.sa_family_t, mode: net.Socket.Mode, protocol: ?net.Protocol)`. The result type is `!struct { u32, u32 }`.
  pub fn posixSocketModeProtocol(family: posix.sa_family_t, mode: net.Socket.Mode, protocol: ?net.Protocol) !struct { u32, u32 } { unreachable; }

  /// Call `std.Io.Threaded.recoverableOsBugDetected()`. The result type is `void`.
  pub fn recoverableOsBugDetected() void { unreachable; }

  /// Call `std.Io.Threaded.clockToPosix(clock: Io.Clock)`. The result type is `posix.clockid_t`.
  pub fn clockToPosix(clock: Io.Clock) posix.clockid_t { unreachable; }

  /// Use `std.Io.Threaded.linux_statx_request` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const linux_statx_request: std.os.linux.STATX = undefined;

  /// Use `std.Io.Threaded.linux_statx_check` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const linux_statx_check: std.os.linux.STATX = undefined;

  /// Call `std.Io.Threaded.statFromLinux(stx: *const std.os.linux.Statx)`. The result type is `Io.UnexpectedError!File.Stat`.
  pub fn statFromLinux(stx: *const std.os.linux.Statx) Io.UnexpectedError!File.Stat { unreachable; }

  /// Call `std.Io.Threaded.statxKind(stx_mode: u16)`. The result type is `File.Kind`.
  pub fn statxKind(stx_mode: u16) File.Kind { unreachable; }

  /// Call `std.Io.Threaded.statFromPosix(st: *const posix.Stat)`. The result type is `File.Stat`.
  pub fn statFromPosix(st: *const posix.Stat) File.Stat { unreachable; }

  /// Call `std.Io.Threaded.timestampFromPosix(timespec: *const posix.timespec)`. The result type is `Io.Timestamp`.
  pub fn timestampFromPosix(timespec: *const posix.timespec) Io.Timestamp { unreachable; }

  /// Call `std.Io.Threaded.nanosecondsFromPosix(timespec: *const posix.timespec)`. The result type is `i96`.
  pub fn nanosecondsFromPosix(timespec: *const posix.timespec) i96 { unreachable; }

  /// Call `std.Io.Threaded.setTimestampToPosix(set_ts: File.SetTimestamp)`. The result type is `posix.timespec`.
  pub fn setTimestampToPosix(set_ts: File.SetTimestamp) posix.timespec { unreachable; }

  /// Call `std.Io.Threaded.pathToPosix(file_path: []const u8, buffer: *[posix.PATH_MAX]u8)`. The result type is `Dir.PathNameError![:0]u8`.
  pub fn pathToPosix(file_path: []const u8, buffer: *[posix.PATH_MAX]u8) Dir.PathNameError![:0]u8 { unreachable; }

  /// Call `std.Io.Threaded.statusToTerm(status: u32)`. The result type is `process.Child.Term`.
  pub fn statusToTerm(status: u32) process.Child.Term { unreachable; }

  /// This function ignores PATH environment variable.
  pub fn posixExecveat(dir: posix.fd_t, path: ?[*:0]const u8, argv: [*:null]const ?[*:0]const u8, env_block: process.Environ.PosixBlock) process.ReplaceError { unreachable; }

  /// The `std.Io.Threaded.CreatePipeOptions` struct in `std.Io.Threaded`.
  pub const CreatePipeOptions = struct {

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `End`.
    server: End,

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `End`.
    client: End,

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `bool`. Defaults to `false`.
    inbound: bool,

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `bool`. Defaults to `false`.
    outbound: bool,

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `u32`. Defaults to `1`.
    maximum_instances: u32,

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `u32`. Defaults to `4096`.
    quota: u32,

    /// Field of `std.Io.Threaded.CreatePipeOptions` with type `windows.LARGE_INTEGER`. Defaults to `-120 * std.time.ns_per_s / 100`.
    default_timeout: windows.LARGE_INTEGER,

    /// The `std.Io.Threaded.CreatePipeOptions.End` struct in `std.Io.Threaded.CreatePipeOptions`.
    pub const End = struct {

      /// Field of `std.Io.Threaded.CreatePipeOptions.End` with type `windows.OBJECT.ATTRIBUTES.Flags`. Defaults to `.{}`.
      attributes: windows.OBJECT.ATTRIBUTES.Flags,

      /// Field of `std.Io.Threaded.CreatePipeOptions.End` with type `windows.FILE.MODE`.
      mode: windows.FILE.MODE,
    };
  };

  /// Call `std.Io.Threaded.windowsCreatePipe(t: *Threaded, options: CreatePipeOptions)`. The result type is `![2]windows.HANDLE`.
  pub fn windowsCreatePipe(t: *Threaded, options: CreatePipeOptions) ![2]windows.HANDLE { unreachable; }

  /// Call `std.Io.Threaded.environString(t: *Threaded, comptime name: []const u8)`. The result type is `?[:0]const u8`.
  pub fn environString(t: *Threaded, comptime name: []const u8) ?[:0]const u8 { unreachable; }

  /// Call `std.Io.Threaded.fallbackSeed(aslr_addr: ?*anyopaque, seed: *[Csprng.seed_len]u8)`. The result type is `void`.
  pub fn fallbackSeed(aslr_addr: ?*anyopaque, seed: *[Csprng.seed_len]u8) void { unreachable; }

  /// Use `std.Io.Threaded.PipeError` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const PipeError = undefined;

  /// Call `std.Io.Threaded.pipe2(flags: posix.O)`. The result type is `PipeError![2]posix.fd_t`.
  pub fn pipe2(flags: posix.O) PipeError![2]posix.fd_t { unreachable; }

  /// Use `std.Io.Threaded.DupError` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const DupError = undefined;

  /// Call `std.Io.Threaded.dup2(old_fd: posix.fd_t, new_fd: posix.fd_t)`. The result type is `DupError!void`.
  pub fn dup2(old_fd: posix.fd_t, new_fd: posix.fd_t) DupError!void { unreachable; }

  /// Use `std.Io.Threaded.FchdirError` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const FchdirError = undefined;

  /// Call `std.Io.Threaded.fchdir(fd: posix.fd_t)`. The result type is `FchdirError!void`.
  pub fn fchdir(fd: posix.fd_t) FchdirError!void { unreachable; }

  /// Use `std.Io.Threaded.ChdirError` from `std.Io.Threaded`. See `Threaded.zig` for the target-specific definition.
  pub const ChdirError = undefined;

  /// Call `std.Io.Threaded.chdir(dir_path: []const u8)`. The result type is `ChdirError!void`.
  pub fn chdir(dir_path: []const u8) ChdirError!void { unreachable; }

  /// Same as `Io.Mutex.lock` but avoids the VTable.
  pub fn mutexLock(m: *Io.Mutex) Io.Cancelable!void { unreachable; }

  /// Same as `Io.Mutex.lockUncancelable` but avoids the VTable.
  pub fn mutexLockUncancelable(m: *Io.Mutex) void { unreachable; }

  /// Same as `Io.Mutex.unlock` but avoids the VTable.
  pub fn mutexUnlock(m: *Io.Mutex) void { unreachable; }

  /// Call `std.Io.Threaded.closeFd(fd: posix.fd_t)`. The result type is `void`.
  pub fn closeFd(fd: posix.fd_t) void { unreachable; }
};
