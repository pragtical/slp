const std = @import("std");

/// Xoroshiro128+ - https://prng.di.unimi.it/xoroshiro128plus.c
///
/// PRNG
pub const Xoroshiro128 = struct {

  /// Call `std.Random.Xoroshiro128.init(init_s: u64)`. The result type is `Xoroshiro128`.
  pub fn init(init_s: u64) Xoroshiro128 { unreachable; }

  /// Call `std.Random.Xoroshiro128.random(self: *Xoroshiro128)`. The result type is `std.Random`.
  pub fn random(self: *Xoroshiro128) std.Random { unreachable; }

  /// Call `std.Random.Xoroshiro128.next(self: *Xoroshiro128)`. The result type is `u64`.
  pub fn next(self: *Xoroshiro128) u64 { unreachable; }

  /// Call `std.Random.Xoroshiro128.jump(self: *Xoroshiro128)`. The result type is `void`.
  pub fn jump(self: *Xoroshiro128) void { unreachable; }

  /// Call `std.Random.Xoroshiro128.seed(self: *Xoroshiro128, init_s: u64)`. The result type is `void`.
  pub fn seed(self: *Xoroshiro128, init_s: u64) void { unreachable; }

  /// Call `std.Random.Xoroshiro128.fill(self: *Xoroshiro128, buf: []u8)`. The result type is `void`.
  pub fn fill(self: *Xoroshiro128, buf: []u8) void { unreachable; }
};
