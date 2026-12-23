const std = @import("std");

/// A lock that supports one writer or many readers.
pub const RwLock = struct {

  /// Use `std.Io.RwLock.init` from `std.Io.RwLock`. See `RwLock.zig` for the target-specific definition.
  pub const init: RwLock = undefined;

  /// Call `std.Io.RwLock.tryLock(rl: *RwLock, io: Io)`. The result type is `bool`.
  pub fn tryLock(rl: *RwLock, io: Io) bool { unreachable; }

  /// Call `std.Io.RwLock.lockUncancelable(rl: *RwLock, io: Io)`. The result type is `void`.
  pub fn lockUncancelable(rl: *RwLock, io: Io) void { unreachable; }

  /// Call `std.Io.RwLock.lock(rl: *RwLock, io: Io)`. The result type is `Io.Cancelable!void`.
  pub fn lock(rl: *RwLock, io: Io) Io.Cancelable!void { unreachable; }

  /// Call `std.Io.RwLock.unlock(rl: *RwLock, io: Io)`. The result type is `void`.
  pub fn unlock(rl: *RwLock, io: Io) void { unreachable; }

  /// Call `std.Io.RwLock.tryLockShared(rl: *RwLock, io: Io)`. The result type is `bool`.
  pub fn tryLockShared(rl: *RwLock, io: Io) bool { unreachable; }

  /// Call `std.Io.RwLock.lockSharedUncancelable(rl: *RwLock, io: Io)`. The result type is `void`.
  pub fn lockSharedUncancelable(rl: *RwLock, io: Io) void { unreachable; }

  /// Call `std.Io.RwLock.lockShared(rl: *RwLock, io: Io)`. The result type is `Io.Cancelable!void`.
  pub fn lockShared(rl: *RwLock, io: Io) Io.Cancelable!void { unreachable; }

  /// Call `std.Io.RwLock.unlockShared(rl: *RwLock, io: Io)`. The result type is `void`.
  pub fn unlockShared(rl: *RwLock, io: Io) void { unreachable; }
};
