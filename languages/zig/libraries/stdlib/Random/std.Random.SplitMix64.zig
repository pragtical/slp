const std = @import("std");

/// Generator to extend 64-bit seed values into longer sequences.
///
/// The number of cycles is thus limited to 64-bits regardless of the engine, but this
/// is still plenty for practical purposes.
pub const SplitMix64 = struct {

  /// Call `std.Random.SplitMix64.init(seed: u64)`. The result type is `SplitMix64`.
  pub fn init(seed: u64) SplitMix64 { unreachable; }

  /// Call `std.Random.SplitMix64.next(self: *SplitMix64)`. The result type is `u64`.
  pub fn next(self: *SplitMix64) u64 { unreachable; }
};
