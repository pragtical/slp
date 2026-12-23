const std = @import("std");

/// This namespace can be used with `pub const panic = std.debug.no_panic;` in the root file.
/// It emits as little code as possible, for testing purposes.
///
/// For a functional alternative, see `std.debug.FullPanic`.
pub const no_panic = struct {

  /// Call `std.debug.no_panic.call(_: []const u8, _: ?usize)`. The result type is `noreturn`.
  pub fn call(_: []const u8, _: ?usize) noreturn { unreachable; }

  /// Call `std.debug.no_panic.sentinelMismatch(_: anytype, _: anytype)`. The result type is `noreturn`.
  pub fn sentinelMismatch(_: anytype, _: anytype) noreturn { unreachable; }

  /// Call `std.debug.no_panic.unwrapError(_: anyerror)`. The result type is `noreturn`.
  pub fn unwrapError(_: anyerror) noreturn { unreachable; }

  /// Call `std.debug.no_panic.outOfBounds(_: usize, _: usize)`. The result type is `noreturn`.
  pub fn outOfBounds(_: usize, _: usize) noreturn { unreachable; }

  /// Call `std.debug.no_panic.startGreaterThanEnd(_: usize, _: usize)`. The result type is `noreturn`.
  pub fn startGreaterThanEnd(_: usize, _: usize) noreturn { unreachable; }

  /// Call `std.debug.no_panic.inactiveUnionField(_: anytype, _: anytype)`. The result type is `noreturn`.
  pub fn inactiveUnionField(_: anytype, _: anytype) noreturn { unreachable; }

  /// Call `std.debug.no_panic.sliceCastLenRemainder(_: usize)`. The result type is `noreturn`.
  pub fn sliceCastLenRemainder(_: usize) noreturn { unreachable; }

  /// Call `std.debug.no_panic.reachedUnreachable()`. The result type is `noreturn`.
  pub fn reachedUnreachable() noreturn { unreachable; }

  /// Call `std.debug.no_panic.unwrapNull()`. The result type is `noreturn`.
  pub fn unwrapNull() noreturn { unreachable; }

  /// Call `std.debug.no_panic.castToNull()`. The result type is `noreturn`.
  pub fn castToNull() noreturn { unreachable; }

  /// Call `std.debug.no_panic.incorrectAlignment()`. The result type is `noreturn`.
  pub fn incorrectAlignment() noreturn { unreachable; }

  /// Call `std.debug.no_panic.invalidErrorCode()`. The result type is `noreturn`.
  pub fn invalidErrorCode() noreturn { unreachable; }

  /// Call `std.debug.no_panic.unexpectedErrorCode(_: anyerror)`. The result type is `noreturn`.
  pub fn unexpectedErrorCode(_: anyerror) noreturn { unreachable; }

  /// Call `std.debug.no_panic.integerOutOfBounds()`. The result type is `noreturn`.
  pub fn integerOutOfBounds() noreturn { unreachable; }

  /// Call `std.debug.no_panic.integerOverflow()`. The result type is `noreturn`.
  pub fn integerOverflow() noreturn { unreachable; }

  /// Call `std.debug.no_panic.shlOverflow()`. The result type is `noreturn`.
  pub fn shlOverflow() noreturn { unreachable; }

  /// Call `std.debug.no_panic.shrOverflow()`. The result type is `noreturn`.
  pub fn shrOverflow() noreturn { unreachable; }

  /// Call `std.debug.no_panic.divideByZero()`. The result type is `noreturn`.
  pub fn divideByZero() noreturn { unreachable; }

  /// Call `std.debug.no_panic.exactDivisionRemainder()`. The result type is `noreturn`.
  pub fn exactDivisionRemainder() noreturn { unreachable; }

  /// Call `std.debug.no_panic.integerPartOutOfBounds()`. The result type is `noreturn`.
  pub fn integerPartOutOfBounds() noreturn { unreachable; }

  /// Call `std.debug.no_panic.corruptSwitch()`. The result type is `noreturn`.
  pub fn corruptSwitch() noreturn { unreachable; }

  /// Call `std.debug.no_panic.shiftRhsTooBig()`. The result type is `noreturn`.
  pub fn shiftRhsTooBig() noreturn { unreachable; }

  /// Call `std.debug.no_panic.invalidEnumValue()`. The result type is `noreturn`.
  pub fn invalidEnumValue() noreturn { unreachable; }

  /// Call `std.debug.no_panic.forLenMismatch()`. The result type is `noreturn`.
  pub fn forLenMismatch() noreturn { unreachable; }

  /// Call `std.debug.no_panic.copyLenMismatch()`. The result type is `noreturn`.
  pub fn copyLenMismatch() noreturn { unreachable; }

  /// Call `std.debug.no_panic.memcpyAlias()`. The result type is `noreturn`.
  pub fn memcpyAlias() noreturn { unreachable; }

  /// Call `std.debug.no_panic.noreturnReturned()`. The result type is `noreturn`.
  pub fn noreturnReturned() noreturn { unreachable; }

  /// Call `std.debug.no_panic.loadUninstantiableType()`. The result type is `noreturn`.
  pub fn loadUninstantiableType() noreturn { unreachable; }
};
