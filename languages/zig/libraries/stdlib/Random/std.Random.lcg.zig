const std = @import("std");

/// Linear congruential generator
///
/// X(n+1) = (a * Xn + c) mod m
///
/// PRNG
pub const lcg = struct {

  /// Linear congruent generator where the modulo is `std.math.maxInt(T)`,
  /// wrapping over the integer.
  pub fn Wrapping(comptime T: type) type { unreachable; }
};
