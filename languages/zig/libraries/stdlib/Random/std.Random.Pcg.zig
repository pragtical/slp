const std = @import("std");

/// PCG32 - http://www.pcg-random.org/
///
/// PRNG
pub const Pcg = struct {

  /// Call `std.Random.Pcg.init(init_s: u64)`. The result type is `Pcg`.
  pub fn init(init_s: u64) Pcg { unreachable; }

  /// Call `std.Random.Pcg.random(self: *Pcg)`. The result type is `std.Random`.
  pub fn random(self: *Pcg) std.Random { unreachable; }

  /// Call `std.Random.Pcg.fill(self: *Pcg, buf: []u8)`. The result type is `void`.
  pub fn fill(self: *Pcg, buf: []u8) void { unreachable; }
};
