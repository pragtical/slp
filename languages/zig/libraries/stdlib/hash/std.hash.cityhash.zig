const std = @import("std");

/// Access `std.hash.cityhash` after `const std = @import("std");`.
pub const cityhash = struct {

  /// The `std.hash.cityhash.CityHash32` struct in `std.hash.cityhash`.
  pub const CityHash32 = struct {

    /// Call `std.hash.cityhash.CityHash32.hash(str: []const u8)`. The result type is `u32`.
    pub fn hash(str: []const u8) u32 { unreachable; }
  };

  /// The `std.hash.cityhash.CityHash64` struct in `std.hash.cityhash`.
  pub const CityHash64 = struct {

    /// Call `std.hash.cityhash.CityHash64.hash(str: []const u8)`. The result type is `u64`.
    pub fn hash(str: []const u8) u64 { unreachable; }

    /// Call `std.hash.cityhash.CityHash64.hashWithSeed(str: []const u8, seed: u64)`. The result type is `u64`.
    pub fn hashWithSeed(str: []const u8, seed: u64) u64 { unreachable; }

    /// Call `std.hash.cityhash.CityHash64.hashWithSeeds(str: []const u8, seed0: u64, seed1: u64)`. The result type is `u64`.
    pub fn hashWithSeeds(str: []const u8, seed0: u64, seed1: u64) u64 { unreachable; }
  };
};
