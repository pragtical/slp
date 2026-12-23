const std = @import("std");

/// Access `std.Io.Dispatch` after `const std = @import("std");`.
pub const Dispatch = struct {

  /// Call `std.Io.Dispatch.allocator(ev: *Evented)`. The result type is `std.mem.Allocator`.
  pub fn allocator(ev: *Evented) std.mem.Allocator { unreachable; }

  /// Call `std.Io.Dispatch.io(ev: *Evented)`. The result type is `Io`.
  pub fn io(ev: *Evented) Io { unreachable; }

  /// The `std.Io.Dispatch.InitOptions` struct in `std.Io.Dispatch`.
  pub const InitOptions = struct {

    /// Field of `std.Io.Dispatch.InitOptions` with type `bool`. Defaults to `true`.
    backing_allocator_needs_mutex: bool,

    /// Field of `std.Io.Dispatch.InitOptions` with type `?c.dispatch.queue_t`. Defaults to `.TARGET_DEFAULT`.
    target_queue: ?c.dispatch.queue_t,

    /// Upper limit on the allowable delay in processing timeouts in order to improve power
    /// consumption and system performance.
    leeway: Io.Duration,

    /// Affects the following operations:
    /// * `processExecutablePath` on OpenBSD and Haiku.
    argv0: Argv0,

    /// Affects the following operations:
    /// * `fileIsTty`
    /// * `processSpawn`, `processSpawnPath`, `processReplace`, `processReplacePath`
    environ: process.Environ,
  };

  /// Call `std.Io.Dispatch.init(ev: *Evented, backing_allocator: Allocator, options: InitOptions)`. The result type is `!void`.
  pub fn init(ev: *Evented, backing_allocator: Allocator, options: InitOptions) !void { unreachable; }

  /// Call `std.Io.Dispatch.deinit(ev: *Evented)`. The result type is `void`.
  pub fn deinit(ev: *Evented) void { unreachable; }
};
