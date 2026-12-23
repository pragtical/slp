const std = @import("std");

/// Sfc64 pseudo-random number generator from Practically Random.
/// Fastest engine of pracrand and smallest footprint.
/// See http://pracrand.sourceforge.net/
pub const Sfc64 = struct {

  /// Call `std.Random.Sfc64.init(init_s: u64)`. The result type is `Sfc64`.
  pub fn init(init_s: u64) Sfc64 { unreachable; }

  /// Call `std.Random.Sfc64.random(self: *Sfc64)`. The result type is `std.Random`.
  pub fn random(self: *Sfc64) std.Random { unreachable; }

  /// Call `std.Random.Sfc64.fill(self: *Sfc64, buf: []u8)`. The result type is `void`.
  pub fn fill(self: *Sfc64, buf: []u8) void { unreachable; }
};
