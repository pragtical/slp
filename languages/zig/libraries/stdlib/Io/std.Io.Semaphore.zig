const std = @import("std");

/// An unsigned integer that blocks the kernel thread if the number would
/// become negative.
///
/// This API supports static initialization and does not require deinitialization.
pub const Semaphore = struct {

  /// Blocks until a `permit` is available and consumes a single one.
  /// Unblocks without consuming a `permit` when canceled.
  ///
  /// See also:
  /// * `waitTimeout`
  /// * `waitUncancelable`
  pub fn wait(s: *Semaphore, io: Io) Io.Cancelable!void { unreachable; }

  /// Use `std.Io.Semaphore.WaitTimeoutError` from `std.Io.Semaphore`. Defined as `Io.Cancelable || Io.Timeout.Error`.
  pub const WaitTimeoutError = Io.Cancelable || Io.Timeout.Error;

  /// Blocks until a `permit` is available and consumes a single one.
  /// Unblocks without consuming a `permit` when canceled or when the provided
  /// timeout expires before a `permit` is available.
  ///
  /// See also:
  /// * `wait`
  /// * `waitUncancelable`
  pub fn waitTimeout(s: *Semaphore, io: Io, timeout: Io.Timeout) WaitTimeoutError!void { unreachable; }

  /// Blocks until a `permit` is available and consumes a single one.
  ///
  /// See also:
  /// * `wait`
  /// * `waitTimeout`
  pub fn waitUncancelable(s: *Semaphore, io: Io) void { unreachable; }

  /// Makes an additional `permit` available.
  pub fn post(s: *Semaphore, io: Io) void { unreachable; }
};
