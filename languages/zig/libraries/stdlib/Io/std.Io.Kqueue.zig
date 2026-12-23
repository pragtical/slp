const std = @import("std");

/// Access `std.Io.Kqueue` after `const std = @import("std");`.
pub const Kqueue = struct {

  /// The `std.Io.Kqueue.InitOptions` struct in `std.Io.Kqueue`.
  pub const InitOptions = struct {

    /// Field of `std.Io.Kqueue.InitOptions` with type `?usize`. Defaults to `null`.
    n_threads: ?usize,
  };

  /// Use `std.Io.Kqueue.InitError` from `std.Io.Kqueue`. Defined as `Allocator.Error || CreateFileDescriptorError`.
  pub const InitError = Allocator.Error || CreateFileDescriptorError;

  /// Call `std.Io.Kqueue.init(k: *Kqueue, gpa: Allocator, options: InitOptions)`. The result type is `!void`.
  pub fn init(k: *Kqueue, gpa: Allocator, options: InitOptions) !void { unreachable; }

  /// Call `std.Io.Kqueue.deinit(k: *Kqueue)`. The result type is `void`.
  pub fn deinit(k: *Kqueue) void { unreachable; }

  /// Use `std.Io.Kqueue.CreateFileDescriptorError` from `std.Io.Kqueue`. See `Kqueue.zig` for the target-specific definition.
  pub const CreateFileDescriptorError = undefined;

  /// Call `std.Io.Kqueue.createFileDescriptor()`. The result type is `CreateFileDescriptorError!posix.fd_t`.
  pub fn createFileDescriptor() CreateFileDescriptorError!posix.fd_t { unreachable; }

  /// Call `std.Io.Kqueue.io(k: *Kqueue)`. The result type is `Io`.
  pub fn io(k: *Kqueue) Io { unreachable; }

  /// Use `std.Io.Kqueue.KEventError` from `std.Io.Kqueue`. See `Kqueue.zig` for the target-specific definition.
  pub const KEventError = undefined;

  /// Call `std.Io.Kqueue.kevent(kq: i32, changelist: []const posix.Kevent, eventlist: []posix.Kevent, timeout: ?*const posix.timespec)`. The result type is `KEventError!usize`.
  pub fn kevent(kq: i32, changelist: []const posix.Kevent, eventlist: []posix.Kevent, timeout: ?*const posix.timespec) KEventError!usize { unreachable; }
};
