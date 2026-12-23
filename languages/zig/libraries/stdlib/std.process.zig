const std = @import("std");

/// Access `std.process` after `const std = @import("std");`.
pub const process = struct {

  /// A standard set of pre-initialized useful APIs for programs to take
  /// advantage of. This is the type of the first parameter of the main function.
  /// Applications wanting more flexibility can accept `Init.Minimal` instead.
  ///
  /// Completion of https://github.com/ziglang/zig/issues/24510 will also allow
  /// the second parameter of the main function to be a custom struct that
  /// contain auto-parsed CLI arguments.
  pub const Init = struct {

    /// `Init` is a superset of `Minimal`; the latter is included here.
    minimal: Minimal,

    /// Permanent storage for the entire process, cleaned automatically on
    /// exit. Threadsafe.
    arena: *std.heap.ArenaAllocator,

    /// A default-selected general purpose allocator for temporary heap
    /// allocations. Debug mode will set up leak checking if possible.
    /// Threadsafe.
    gpa: Allocator,

    /// An appropriate default Io implementation based on the target
    /// configuration. Debug mode will set up leak checking if possible.
    io: Io,

    /// Environment variables, initialized with `gpa`. Not threadsafe.
    environ_map: *Environ.Map,

    /// Named files that have been provided by the parent process. This is
    /// mainly useful on WASI, but can be used on other systems to mimic the
    /// behavior with respect to stdio.
    preopens: Preopens,

    /// Alternative to `Init` as the first parameter of the main function.
    pub const Minimal = struct {

      /// Environment variables.
      environ: Environ,

      /// Command line arguments.
      args: Args,
    };
  };

  /// Use `std.process.CurrentPathError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const CurrentPathError = undefined;

  /// On Windows, the result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On other platforms, the result is an opaque sequence of bytes with no
  /// particular encoding.
  pub fn currentPath(io: Io, buffer: []u8) CurrentPathError!usize { unreachable; }

  /// Use `std.process.CurrentPathAllocError` from `std.process`. Defined as `Allocator.Error || CurrentPathError`.
  pub const CurrentPathAllocError = Allocator.Error || CurrentPathError;

  /// Shortcut for calling `currentPath` with a buffer of size `max_path_bytes`.
  ///
  /// On Windows, the result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On other platforms, the result is an opaque sequence of bytes with no
  /// particular encoding.
  ///
  /// Caller owns returned memory.
  pub fn currentPathAlloc(io: Io, allocator: Allocator) CurrentPathAllocError![:0]u8 { unreachable; }

  /// The `std.process.UserInfo` struct in `std.process`.
  pub const UserInfo = struct {

    /// Field of `std.process.UserInfo` with type `posix.uid_t`.
    uid: posix.uid_t,

    /// Field of `std.process.UserInfo` with type `posix.gid_t`.
    gid: posix.gid_t,
  };

  /// POSIX function which gets a uid from username.
  pub fn getUserInfo(io: Io, name: []const u8) !UserInfo { unreachable; }

  /// TODO this reads /etc/passwd. But sometimes the user/id mapping is in something else
  /// like NIS, AD, etc. See `man nss` or look at an strace for `id myuser`.
  pub fn posixGetUserInfo(io: Io, name: []const u8) !UserInfo { unreachable; }

  /// Call `std.process.getBaseAddress()`. The result type is `usize`.
  pub fn getBaseAddress() usize { unreachable; }

  /// Tells whether the target operating system supports replacing the current
  /// process image. If this is `false` then calling `replace` or `replaceFile`
  /// functions will return `error.OperationUnsupported`.
  pub const can_replace = undefined;

  /// Tells whether spawning child processes is supported.
  pub const can_spawn = undefined;

  /// Use `std.process.ReplaceError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const ReplaceError = undefined;

  /// The `std.process.ReplaceOptions` struct in `std.process`.
  pub const ReplaceOptions = struct {

    /// Field of `std.process.ReplaceOptions` with type `Exe`. Defaults to `.detect`.
    exe: Exe,

    /// Field of `std.process.ReplaceOptions` with type `[]const []const u8`.
    argv: []const []const u8,

    /// Set to change the current working directory when spawning the child process.
    cwd: Child.Cwd,

    /// Replaces the environment when provided. The PATH value from here is
    /// never used to resolve `argv[0]`.
    environ_map: ?*const Environ.Map,

    /// Field of `std.process.ReplaceOptions` with type `ArgExpansion`. Defaults to `.no_expand`.
    expand_arg0: ArgExpansion,

    /// Field of `std.process.ReplaceOptions` with type `[]const Dir`. Defaults to `&.{}`.
    inherit_dirs: []const Dir,

    /// Field of `std.process.ReplaceOptions` with type `[]const File`. Defaults to `&.{}`.
    inherit_files: []const File,

    /// Start child process in suspended state.
    /// For Posix systems it's started as if SIGSTOP was sent.
    start_suspended: bool,

    /// The `std.process.ReplaceOptions.Exe` union in `std.process.ReplaceOptions`.
    pub const Exe = union {

      /// `argv[0]` is the name of the program to execute. If it is not already a
      /// file path (i.e. it contains '/'), it is resolved into a file path based on
      /// PATH from the parent environment.
      detect,

      /// `argv[0]` is the name of the program to execute, resolved into a file path
      /// based on PATH from the parent environment.
      search,

      /// `argv[0]` is the file path of the program to execute, relative to `Dir` payload.
      /// It is *always* treated as a file path, even if it does not contain '/'.
      path,

      /// `File` payload is the program to execute.
      file,

      /// `path` is the file path of the program to execute, relative to `dir`.
      /// It is *always* treated as a file path, even if it does not contain '/'.
      explicit,
    };
  };

  /// Replaces the current process image with the executed process. If this
  /// function succeeds, it does not return.
  ///
  /// It is illegal to call this function in a fork() child.
  pub fn replace(io: Io, options: ReplaceOptions) ReplaceError { unreachable; }

  /// Use `std.process.ArgExpansion` from `std.process`. Defined as `enum { expand, no_expand }`.
  pub const ArgExpansion = enum { expand, no_expand };

  /// File name extensions supported natively by `CreateProcess()` on Windows.
  pub const WindowsExtension = enum {

    /// Use `.bat` when a `std.process.WindowsExtension` value is expected.
    bat,

    /// Use `.cmd` when a `std.process.WindowsExtension` value is expected.
    cmd,

    /// Use `.com` when a `std.process.WindowsExtension` value is expected.
    com,

    /// Use `.exe` when a `std.process.WindowsExtension` value is expected.
    exe,

    /// Length of the longest supported extension (in ASCII characters)
    pub const max_len = 3;
  };

  /// Use `std.process.SpawnError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const SpawnError = undefined;

  /// The `std.process.SpawnOptions` struct in `std.process`.
  pub const SpawnOptions = struct {

    /// Field of `std.process.SpawnOptions` with type `ReplaceOptions.Exe`. Defaults to `.detect`.
    exe: ReplaceOptions.Exe,

    /// Field of `std.process.SpawnOptions` with type `[]const []const u8`.
    argv: []const []const u8,

    /// Set to change the current working directory when spawning the child process.
    cwd: Child.Cwd,

    /// Replaces the child environment when provided. The PATH value from here
    /// is not used to resolve `argv[0]`; that resolution always uses parent
    /// environment.
    environ_map: ?*const Environ.Map,

    /// Field of `std.process.SpawnOptions` with type `ArgExpansion`. Defaults to `.no_expand`.
    expand_arg0: ArgExpansion,

    /// When populated, a pipe will be created for the child process to
    /// communicate progress back to the parent. The file descriptor of the
    /// write end of the pipe will be specified in the `ZIG_PROGRESS`
    /// environment variable inside the child process. The progress reported by
    /// the child will be attached to this progress node in the parent process.
    ///
    /// The child's progress tree will be grafted into the parent's progress tree,
    /// by substituting this node with the child's root node.
    progress_node: std.Progress.Node,

    /// Field of `std.process.SpawnOptions` with type `StdIo`. Defaults to `.inherit`.
    stdin: StdIo,

    /// Field of `std.process.SpawnOptions` with type `StdIo`. Defaults to `.inherit`.
    stdout: StdIo,

    /// Field of `std.process.SpawnOptions` with type `StdIo`. Defaults to `.inherit`.
    stderr: StdIo,

    /// Field of `std.process.SpawnOptions` with type `[]const Dir`. Defaults to `&.{}`.
    inherit_dirs: []const Dir,

    /// Field of `std.process.SpawnOptions` with type `[]const File`. Defaults to `&.{}`.
    inherit_files: []const File,

    /// Set to true to obtain rusage information for the child process.
    /// Depending on the target platform and implementation status, the
    /// requested statistics may or may not be available. If they are
    /// available, then the `resource_usage_statistics` field will be populated
    /// after calling `wait`.
    /// On Linux and Darwin, this obtains rusage statistics from wait4().
    request_resource_usage_statistics: bool,

    /// Set to change the user id when spawning the child process.
    uid: ?posix.uid_t,

    /// Set to change the group id when spawning the child process.
    gid: ?posix.gid_t,

    /// Set to change the process group id when spawning the child process.
    pgid: ?posix.pid_t,

    /// Start child process in suspended state.
    /// For Posix systems it's started as if SIGSTOP was sent.
    start_suspended: bool,

    /// Windows-only. Sets the CREATE_NO_WINDOW flag in CreateProcess.
    create_no_window: bool,

    /// Behavior of the child process's standard input, output, and error streams.
    pub const StdIo = union {

      /// Inherit the corresponding stream from the parent process.
      inherit,

      /// Pass an already open file from the parent to the child.
      ///
      /// Nonblocking mode will be kept in the child process if present. This is
      /// likely not supported by the child process. For example:
      /// - Zig's std.Io.File.stdout() assumes blocking mode
      /// - Rust explicity documents that nonblocking stdio may cause panics
      /// - C++ standard streams do not support nonblocking file descriptors
      file,

      /// Pass a null stream to the child process by opening "/dev/null" on POSIX
      /// and "NUL" on Windows.
      ignore,

      /// Create a new pipe for the stream.
      ///
      /// The corresponding field (`stdout`, `stderr`, or `stdin`) will be
      /// assigned a `File` object that can be used to read from or write to the
      /// pipe.
      pipe,

      /// Spawn the child process with the corresponding stream missing. This
      /// will likely result in the child encountering EBADF if it tries to use
      /// stdin, stdout, or stderr, or if only one stream is closed, it will
      /// result in them getting mixed up. Generally, this option is for advanced
      /// use cases only.
      close,
    };
  };

  /// Creates a child process.
  pub fn spawn(io: Io, options: SpawnOptions) SpawnError!Child { unreachable; }

  /// Use `std.process.RunError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const RunError = undefined;

  /// The `std.process.RunOptions` struct in `std.process`.
  pub const RunOptions = struct {

    /// Field of `std.process.RunOptions` with type `ReplaceOptions.Exe`. Defaults to `.detect`.
    exe: ReplaceOptions.Exe,

    /// Field of `std.process.RunOptions` with type `[]const []const u8`.
    argv: []const []const u8,

    /// Field of `std.process.RunOptions` with type `Io.Limit`. Defaults to `.unlimited`.
    stderr_limit: Io.Limit,

    /// Field of `std.process.RunOptions` with type `Io.Limit`. Defaults to `.unlimited`.
    stdout_limit: Io.Limit,

    /// How many bytes to initially allocate for stderr and stdout.
    reserve_amount: usize,

    /// Set to change the current working directory when spawning the child process.
    cwd: Child.Cwd,

    /// Replaces the child environment when provided. The PATH value from here
    /// is not used to resolve `argv[0]`; that resolution always uses parent
    /// environment.
    environ_map: ?*const Environ.Map,

    /// Field of `std.process.RunOptions` with type `ArgExpansion`. Defaults to `.no_expand`.
    expand_arg0: ArgExpansion,

    /// When populated, a pipe will be created for the child process to
    /// communicate progress back to the parent. The file descriptor of the
    /// write end of the pipe will be specified in the `ZIG_PROGRESS`
    /// environment variable inside the child process. The progress reported by
    /// the child will be attached to this progress node in the parent process.
    ///
    /// The child's progress tree will be grafted into the parent's progress tree,
    /// by substituting this node with the child's root node.
    progress_node: std.Progress.Node,

    /// Windows-only. Sets the CREATE_NO_WINDOW flag in CreateProcess.
    create_no_window: bool,

    /// Field of `std.process.RunOptions` with type `Io.Timeout`. Defaults to `.none`.
    timeout: Io.Timeout,
  };

  /// The `std.process.RunResult` struct in `std.process`.
  pub const RunResult = struct {

    /// Field of `std.process.RunResult` with type `Child.Term`.
    term: Child.Term,

    /// Field of `std.process.RunResult` with type `[]u8`.
    stdout: []u8,

    /// Field of `std.process.RunResult` with type `[]u8`.
    stderr: []u8,
  };

  /// Spawns a child process, waits for it, collecting stdout and stderr, and then returns.
  /// If it succeeds, the caller owns result.stdout and result.stderr memory.
  pub fn run(gpa: Allocator, io: Io, options: RunOptions) RunError!RunResult { unreachable; }

  /// Use `std.process.TotalSystemMemoryError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const TotalSystemMemoryError = undefined;

  /// Returns the total system memory, in bytes as a u64.
  /// We return a u64 instead of usize due to PAE on ARM
  /// and Linux's /proc/meminfo reporting more memory when
  /// using QEMU user mode emulation.
  pub fn totalSystemMemory() TotalSystemMemoryError!u64 { unreachable; }

  /// Indicate intent to terminate with a successful exit code.
  ///
  /// In debug builds, this is a no-op, so that the calling code's cleanup
  /// mechanisms are tested and so that external tools checking for resource
  /// leaks can be accurate. In release builds, this calls `exit` with code zero,
  /// and does not return.
  pub fn cleanExit(io: Io) void { unreachable; }

  /// Request ability to have more open file descriptors simultaneously.
  ///
  /// On some systems, this raises the limit before seeing ProcessFdQuotaExceeded
  /// errors. On other systems, this does nothing.
  pub fn raiseFileDescriptorLimit() void { unreachable; }

  /// Logs an error and then terminates the process with exit code 1.
  pub fn fatal(comptime format: []const u8, format_arguments: anytype) noreturn { unreachable; }

  /// Use `std.process.ExecutablePathBaseError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const ExecutablePathBaseError = undefined;

  /// Use `std.process.ExecutablePathAllocError` from `std.process`. Defined as `ExecutablePathBaseError || Allocator.Error`.
  pub const ExecutablePathAllocError = ExecutablePathBaseError || Allocator.Error;

  /// Call `std.process.executablePathAlloc(io: Io, allocator: Allocator)`. The result type is `ExecutablePathAllocError![:0]u8`.
  pub fn executablePathAlloc(io: Io, allocator: Allocator) ExecutablePathAllocError![:0]u8 { unreachable; }

  /// Use `std.process.ExecutablePathError` from `std.process`. Defined as `ExecutablePathBaseError || error{NameTooLong}`.
  pub const ExecutablePathError = ExecutablePathBaseError || error{NameTooLong};

  /// Get the path to the current executable, following symlinks.
  ///
  /// This function may return an error if the current executable
  /// was deleted after spawning.
  ///
  /// Returned value is a slice of out_buffer.
  ///
  /// On Windows, the result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On other platforms, the result is an opaque sequence of bytes with no particular encoding.
  ///
  /// On Linux, depends on procfs being mounted. If the currently executing binary has
  /// been deleted, the file path looks something like "/a/b/c/exe (deleted)".
  ///
  /// See also:
  /// * `executableDirPath` - to obtain only the directory
  /// * `openExecutable` - to obtain only an open file handle
  pub fn executablePath(io: Io, out_buffer: []u8) ExecutablePathError!usize { unreachable; }

  /// Get the directory path that contains the current executable.
  ///
  /// Returns index into `out_buffer`.
  ///
  /// On Windows, the result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On other platforms, the result is an opaque sequence of bytes with no particular encoding.
  pub fn executableDirPath(io: Io, out_buffer: []u8) ExecutablePathError!usize { unreachable; }

  /// Same as `executableDirPath` except allocates the result.
  pub fn executableDirPathAlloc(io: Io, allocator: Allocator) ExecutablePathAllocError![]u8 { unreachable; }

  /// Use `std.process.OpenExecutableError` from `std.process`. Defined as `File.OpenError || ExecutablePathError || File.LockError`.
  pub const OpenExecutableError = File.OpenError || ExecutablePathError || File.LockError;

  /// Call `std.process.openExecutable(io: Io, flags: Dir.OpenFileOptions)`. The result type is `OpenExecutableError!File`.
  pub fn openExecutable(io: Io, flags: Dir.OpenFileOptions) OpenExecutableError!File { unreachable; }

  /// Causes abnormal process termination.
  ///
  /// If linking against libc, this calls `std.c.abort`. Otherwise it raises
  /// SIGABRT followed by SIGKILL.
  ///
  /// Invokes the current signal handler for SIGABRT, if any.
  pub fn abort() noreturn { unreachable; }

  /// Exits all threads of the program with the specified status code.
  pub fn exit(status: u8) noreturn { unreachable; }

  /// Use `std.process.SetCurrentDirError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const SetCurrentDirError = undefined;

  /// Changes the current working directory to the open directory handle.
  /// Corresponds to "fchdir" in libc.
  ///
  /// This modifies global process state and can have surprising effects in
  /// multithreaded applications. Most applications and especially libraries
  /// should not call this function as a general rule, however it can have use
  /// cases in, for example, implementing a shell, or child process execution.
  ///
  /// Calling this function makes code less portable and less reusable.
  pub fn setCurrentDir(io: Io, dir: Io.Dir) !void { unreachable; }

  /// Use `std.process.SetCurrentPathError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const SetCurrentPathError = undefined;

  /// Changes the current working directory to the given path.
  /// Corresponds to "chdir" in libc.
  ///
  /// This modifies global process state and can have surprising effects in
  /// multithreaded applications. Most applications and especially libraries
  /// should not call this function as a general rule, however it can have use
  /// cases in, for example, implementing a shell, or child process execution.
  ///
  /// Calling this function makes code less portable and less reusable.
  pub fn setCurrentPath(io: Io, path: []const u8) !void { unreachable; }

  /// Use `std.process.LockMemoryError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const LockMemoryError = undefined;

  /// The `std.process.LockMemoryOptions` struct in `std.process`.
  pub const LockMemoryOptions = struct {

    /// Lock pages that are currently resident and mark the entire range so
    /// that the remaining nonresident pages are locked when they are populated
    /// by a page fault.
    on_fault: bool,
  };

  /// Request part of the calling process's virtual address space to be in RAM,
  /// preventing that memory from being paged to the swap area.
  ///
  /// Corresponds to "mlock" or "mlock2" in libc.
  ///
  /// See also:
  /// * unlockMemory
  pub fn lockMemory(memory: []align(std.heap.page_size_min) const u8, options: LockMemoryOptions) LockMemoryError!void { unreachable; }

  /// Use `std.process.UnlockMemoryError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const UnlockMemoryError = undefined;

  /// Withdraw request for process's virtual address space to be in RAM.
  ///
  /// Corresponds to "munlock" in libc.
  ///
  /// See also:
  /// * `lockMemory`
  pub fn unlockMemory(memory: []align(std.heap.page_size_min) const u8) UnlockMemoryError!void { unreachable; }

  /// The `std.process.LockMemoryAllOptions` struct in `std.process`.
  pub const LockMemoryAllOptions = struct {

    /// Field of `std.process.LockMemoryAllOptions` with type `bool`. Defaults to `false`.
    current: bool,

    /// Field of `std.process.LockMemoryAllOptions` with type `bool`. Defaults to `false`.
    future: bool,

    /// Asserted to be used together with `current` or `future`, or both.
    on_fault: bool,
  };

  /// Call `std.process.lockMemoryAll(options: LockMemoryAllOptions)`. The result type is `LockMemoryError!void`.
  pub fn lockMemoryAll(options: LockMemoryAllOptions) LockMemoryError!void { unreachable; }

  /// Call `std.process.unlockMemoryAll()`. The result type is `UnlockMemoryError!void`.
  pub fn unlockMemoryAll() UnlockMemoryError!void { unreachable; }

  /// Use `std.process.ProtectMemoryError` from `std.process`. See `process.zig` for the target-specific definition.
  pub const ProtectMemoryError = undefined;

  /// The `std.process.MemoryProtection` struct in `std.process`.
  pub const MemoryProtection = struct {

    /// Field of `std.process.MemoryProtection` with type `bool`. Defaults to `false`.
    read: bool,

    /// Field of `std.process.MemoryProtection` with type `bool`. Defaults to `false`.
    write: bool,

    /// Field of `std.process.MemoryProtection` with type `bool`. Defaults to `false`.
    execute: bool,
  };

  /// Call `std.process.protectMemory(memory: []align(std.heap.page_size_min) u8, protection: MemoryProtection)`. The result type is `ProtectMemoryError!void`.
  pub fn protectMemory(memory: []align(std.heap.page_size_min) u8, protection: MemoryProtection) ProtectMemoryError!void { unreachable; }
};
