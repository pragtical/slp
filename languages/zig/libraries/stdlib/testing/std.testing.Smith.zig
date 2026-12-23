const std = @import("std");

/// Used in conjuncation with `std.testing.fuzz` to generate values
pub const Smith = struct {

  /// Use `std.testing.Smith.Weight` from `std.testing.Smith`. Defined as `fuzz_abi.Weight`.
  pub const Weight = fuzz_abi.Weight;

  /// Call `std.testing.Smith.baselineWeights(T: type)`. The result type is `[]const Weight`.
  pub fn baselineWeights(T: type) []const Weight { unreachable; }

  /// Call `std.testing.Smith.value(s: *Smith, T: type)`. The result type is `T`.
  pub fn value(s: *Smith, T: type) T { unreachable; }

  /// Call `std.testing.Smith.valueWeighted(s: *Smith, T: type, weights: []const Weight)`. The result type is `T`.
  pub fn valueWeighted(s: *Smith, T: type, weights: []const Weight) T { unreachable; }

  /// Call `std.testing.Smith.valueRangeAtMost(s: *Smith, T: type, at_least: T, at_most: T)`. The result type is `T`.
  pub fn valueRangeAtMost(s: *Smith, T: type, at_least: T, at_most: T) T { unreachable; }

  /// Call `std.testing.Smith.valueRangeLessThan(s: *Smith, T: type, at_least: T, less_than: T)`. The result type is `T`.
  pub fn valueRangeLessThan(s: *Smith, T: type, at_least: T, less_than: T) T { unreachable; }

  /// Call `std.testing.Smith.index(s: *Smith, len: usize)`. The result type is `usize`.
  pub fn index(s: *Smith, len: usize) usize { unreachable; }

  /// Call `std.testing.Smith.boolWeighted(s: *Smith, false_weight: u64, true_weight: u64)`. The result type is `bool`.
  pub fn boolWeighted(s: *Smith, false_weight: u64, true_weight: u64) bool { unreachable; }

  /// Call `std.testing.Smith.eos(s: *Smith)`. The result type is `bool`.
  pub fn eos(s: *Smith) bool { unreachable; }

  /// Call `std.testing.Smith.eosWeighted(s: *Smith, weights: []const Weight)`. The result type is `bool`.
  pub fn eosWeighted(s: *Smith, weights: []const Weight) bool { unreachable; }

  /// Call `std.testing.Smith.eosWeightedSimple(s: *Smith, false_weight: u64, true_weight: u64)`. The result type is `bool`.
  pub fn eosWeightedSimple(s: *Smith, false_weight: u64, true_weight: u64) bool { unreachable; }

  /// Call `std.testing.Smith.bytes(s: *Smith, out: []u8)`. The result type is `void`.
  pub fn bytes(s: *Smith, out: []u8) void { unreachable; }

  /// Call `std.testing.Smith.bytesWeighted(s: *Smith, out: []u8, weights: []const Weight)`. The result type is `void`.
  pub fn bytesWeighted(s: *Smith, out: []u8, weights: []const Weight) void { unreachable; }

  /// Call `std.testing.Smith.slice(s: *Smith, buf: []u8)`. The result type is `u32`.
  pub fn slice(s: *Smith, buf: []u8) u32 { unreachable; }

  /// Call `std.testing.Smith.sliceWeightedBytes(s: *Smith, buf: []u8, byte_weights: []const Weight)`. The result type is `u32`.
  pub fn sliceWeightedBytes(s: *Smith, buf: []u8, byte_weights: []const Weight) u32 { unreachable; }

  /// Call `std.testing.Smith.sliceWeighted(s: *Smith, buf: []u8, len_weights: []const Weight, byte_weights: []const Weight)`. The result type is `u32`.
  pub fn sliceWeighted(s: *Smith, buf: []u8, len_weights: []const Weight, byte_weights: []const Weight) u32 { unreachable; }

  /// Call `std.testing.Smith.valueWithHash(s: *Smith, T: type, hash: u32)`. The result type is `T`.
  pub fn valueWithHash(s: *Smith, T: type, hash: u32) T { unreachable; }

  /// Call `std.testing.Smith.valueWeightedWithHash(s: *Smith, T: type, weights: []const Weight, hash: u32)`. The result type is `T`.
  pub fn valueWeightedWithHash(s: *Smith, T: type, weights: []const Weight, hash: u32) T { unreachable; }

  /// Call `std.testing.Smith.valueRangeAtMostWithHash(s: *Smith, T: type, at_least: T, at_most: T, hash: u32)`. The result type is `T`.
  pub fn valueRangeAtMostWithHash(s: *Smith, T: type, at_least: T, at_most: T, hash: u32) T { unreachable; }

  /// Call `std.testing.Smith.valueRangeLessThanWithHash(s: *Smith, T: type, at_least: T, less_than: T, hash: u32)`. The result type is `T`.
  pub fn valueRangeLessThanWithHash(s: *Smith, T: type, at_least: T, less_than: T, hash: u32) T { unreachable; }

  /// It is asserted `len` is nonzero.
  /// It is asserted `len` fits within 64 bits.
  pub fn indexWithHash(s: *Smith, len: usize, hash: u32) usize { unreachable; }

  /// It is asserted that the weight of `false` is non-zero.
  /// It is asserted that the weight of `true` is non-zero.
  pub fn boolWeightedWithHash(s: *Smith, false_weight: u64, true_weight: u64, hash: u32) bool { unreachable; }

  /// This is similar to `value(bool)` however it is gauraunteed to eventually
  /// return `true` and provides the fuzzer with an extra hint about the data.
  pub fn eosWithHash(s: *Smith, hash: u32) bool { unreachable; }

  /// This is similar to `value(bool)` however it is gauraunteed to eventually
  /// return `true` and provides the fuzzer with an extra hint about the data.
  ///
  /// It is asserted that the weight of `true` is non-zero.
  pub fn eosWeightedWithHash(s: *Smith, weights: []const Weight, hash: u32) bool { unreachable; }

  /// This is similar to `value(bool)` however it is gauraunteed to eventually
  /// return `true` and provides the fuzzer with an extra hint about the data.
  ///
  /// It is asserted that the weight of `false` is non-zero.
  /// It is asserted that the weight of `true` is non-zero.
  pub fn eosWeightedSimpleWithHash(s: *Smith, false_weight: u64, true_weight: u64, hash: u32) bool { unreachable; }

  /// Call `std.testing.Smith.bytesWithHash(s: *Smith, out: []u8, hash: u32)`. The result type is `void`.
  pub fn bytesWithHash(s: *Smith, out: []u8, hash: u32) void { unreachable; }

  /// Call `std.testing.Smith.bytesWeightedWithHash(s: *Smith, out: []u8, weights: []const Weight, hash: u32)`. The result type is `void`.
  pub fn bytesWeightedWithHash(s: *Smith, out: []u8, weights: []const Weight, hash: u32) void { unreachable; }

  /// Returns the length of the filled slice
  ///
  /// It is asserted that `buf.len` fits within a u32
  pub fn sliceWithHash(s: *Smith, buf: []u8, hash: u32) u32 { unreachable; }

  /// Returns the length of the filled slice
  ///
  /// It is asserted that `buf.len` fits within a u32
  pub fn sliceWeightedBytesWithHash(s: *Smith, buf: []u8, byte_weights: []const Weight, hash: u32) u32 { unreachable; }

  /// Returns the length of the filled slice
  ///
  /// It is asserted that `buf.len` fits within a u32
  pub fn sliceWeightedWithHash(s: *Smith, buf: []u8, len_weights: []const Weight, byte_weights: []const Weight, hash: u32) u32 { unreachable; }
};
