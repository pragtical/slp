const std = @import("std");

/// Xoshiro256++ - https://prng.di.unimi.it/xoshiro256plusplus.c
///
/// PRNG
pub const Xoshiro256 = struct {

  /// Call `std.Random.Xoshiro256.init(init_s: u64)`. The result type is `Xoshiro256`.
  pub fn init(init_s: u64) Xoshiro256 { unreachable; }

  /// Call `std.Random.Xoshiro256.random(self: *Xoshiro256)`. The result type is `std.Random`.
  pub fn random(self: *Xoshiro256) std.Random { unreachable; }

  /// Call `std.Random.Xoshiro256.next(self: *Xoshiro256)`. The result type is `u64`.
  pub fn next(self: *Xoshiro256) u64 { unreachable; }

  /// Call `std.Random.Xoshiro256.jump(self: *Xoshiro256)`. The result type is `void`.
  pub fn jump(self: *Xoshiro256) void { unreachable; }

  /// Call `std.Random.Xoshiro256.seed(self: *Xoshiro256, init_s: u64)`. The result type is `void`.
  pub fn seed(self: *Xoshiro256, init_s: u64) void { unreachable; }

  /// Call `std.Random.Xoshiro256.fill(self: *Xoshiro256, buf: []u8)`. The result type is `void`.
  pub fn fill(self: *Xoshiro256, buf: []u8) void { unreachable; }
};
