const std = @import("std");

/// Access `std.Io.Uring` after `const std = @import("std");`.
pub const Uring = struct {

  /// Call `std.Io.Uring.allocator(ev: *Evented)`. The result type is `std.mem.Allocator`.
  pub fn allocator(ev: *Evented) std.mem.Allocator { unreachable; }

  /// Call `std.Io.Uring.io(ev: *Evented)`. The result type is `Io`.
  pub fn io(ev: *Evented) Io { unreachable; }

  /// The `std.Io.Uring.InitOptions` struct in `std.Io.Uring`.
  pub const InitOptions = struct {

    /// Field of `std.Io.Uring.InitOptions` with type `bool`. Defaults to `true`.
    backing_allocator_needs_mutex: bool,

    /// Maximum thread pool size (excluding the main thread).
    /// Defaults to one less than the number of logical CPU cores.
    thread_limit: ?usize,

    /// Maximum number of threads that may perform synchronous syscalls.
    sync_limit: Io.Limit,

    /// Field of `std.Io.Uring.InitOptions` with type `u4`. Defaults to `3`.
    log2_ring_entries: u4,

    /// Affects the following operations:
    /// * `processExecutablePath` on OpenBSD and Haiku.
    argv0: Argv0,

    /// Affects the following operations:
    /// * `fileIsTty`
    /// * `processSpawn`, `processReplace`
    environ: process.Environ,
  };

  /// Call `std.Io.Uring.init(ev: *Evented, backing_allocator: Allocator, options: InitOptions)`. The result type is `!void`.
  pub fn init(ev: *Evented, backing_allocator: Allocator, options: InitOptions) !void { unreachable; }

  /// Call `std.Io.Uring.deinit(ev: *Evented)`. The result type is `void`.
  pub fn deinit(ev: *Evented) void { unreachable; }

  /// Use `std.Io.Uring.PipeError` from `std.Io.Uring`. See `Uring.zig` for the target-specific definition.
  pub const PipeError = undefined;

  /// Call `std.Io.Uring.pipe2(flags: linux.O)`. The result type is `PipeError![2]fd_t`.
  pub fn pipe2(flags: linux.O) PipeError![2]fd_t { unreachable; }

  /// Use `std.Io.Uring.DupError` from `std.Io.Uring`. See `Uring.zig` for the target-specific definition.
  pub const DupError = undefined;

  /// Call `std.Io.Uring.dup2(sync: *CancelRegion.Sync, old_fd: fd_t, new_fd: fd_t)`. The result type is `DupError!void`.
  pub fn dup2(sync: *CancelRegion.Sync, old_fd: fd_t, new_fd: fd_t) DupError!void { unreachable; }
};
