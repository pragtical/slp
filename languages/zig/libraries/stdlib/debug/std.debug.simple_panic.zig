const std = @import("std");

/// This namespace is the default one used by the Zig compiler to emit various
/// kinds of safety panics, due to the logic in `std.builtin.panic`.
///
/// Since Zig does not have interfaces, this file serves as an example template
/// for users to provide their own alternative panic handling.
///
/// As an alternative, see `std.debug.FullPanic`.
pub const simple_panic = struct {

  /// Prints the message to stderr without a newline and then traps.
  ///
  /// Explicit calls to `@panic` lower to calling this function.
  pub fn call(msg: []const u8, ra: ?usize) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.sentinelMismatch(expected: anytype, found: @TypeOf(expected))`. The result type is `noreturn`.
  pub fn sentinelMismatch(expected: anytype, found: @TypeOf(expected)) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.unwrapError(err: anyerror)`. The result type is `noreturn`.
  pub fn unwrapError(err: anyerror) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.outOfBounds(index: usize, len: usize)`. The result type is `noreturn`.
  pub fn outOfBounds(index: usize, len: usize) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.startGreaterThanEnd(start: usize, end: usize)`. The result type is `noreturn`.
  pub fn startGreaterThanEnd(start: usize, end: usize) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.inactiveUnionField(active: anytype, accessed: @TypeOf(active))`. The result type is `noreturn`.
  pub fn inactiveUnionField(active: anytype, accessed: @TypeOf(active)) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.sliceCastLenRemainder(src_len: usize)`. The result type is `noreturn`.
  pub fn sliceCastLenRemainder(src_len: usize) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.reachedUnreachable()`. The result type is `noreturn`.
  pub fn reachedUnreachable() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.unwrapNull()`. The result type is `noreturn`.
  pub fn unwrapNull() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.castToNull()`. The result type is `noreturn`.
  pub fn castToNull() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.incorrectAlignment()`. The result type is `noreturn`.
  pub fn incorrectAlignment() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.invalidErrorCode()`. The result type is `noreturn`.
  pub fn invalidErrorCode() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.unexpectedErrorCode(err: anyerror)`. The result type is `noreturn`.
  pub fn unexpectedErrorCode(err: anyerror) noreturn { unreachable; }

  /// Call `std.debug.simple_panic.integerOutOfBounds()`. The result type is `noreturn`.
  pub fn integerOutOfBounds() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.integerOverflow()`. The result type is `noreturn`.
  pub fn integerOverflow() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.shlOverflow()`. The result type is `noreturn`.
  pub fn shlOverflow() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.shrOverflow()`. The result type is `noreturn`.
  pub fn shrOverflow() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.divideByZero()`. The result type is `noreturn`.
  pub fn divideByZero() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.exactDivisionRemainder()`. The result type is `noreturn`.
  pub fn exactDivisionRemainder() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.integerPartOutOfBounds()`. The result type is `noreturn`.
  pub fn integerPartOutOfBounds() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.corruptSwitch()`. The result type is `noreturn`.
  pub fn corruptSwitch() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.shiftRhsTooBig()`. The result type is `noreturn`.
  pub fn shiftRhsTooBig() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.invalidEnumValue()`. The result type is `noreturn`.
  pub fn invalidEnumValue() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.forLenMismatch()`. The result type is `noreturn`.
  pub fn forLenMismatch() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.copyLenMismatch()`. The result type is `noreturn`.
  pub fn copyLenMismatch() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.memcpyAlias()`. The result type is `noreturn`.
  pub fn memcpyAlias() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.noreturnReturned()`. The result type is `noreturn`.
  pub fn noreturnReturned() noreturn { unreachable; }

  /// Call `std.debug.simple_panic.loadUninstantiableType()`. The result type is `noreturn`.
  pub fn loadUninstantiableType() noreturn { unreachable; }
};
