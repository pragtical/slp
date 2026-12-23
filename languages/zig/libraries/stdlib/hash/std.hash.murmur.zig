const std = @import("std");

/// Access `std.hash.murmur` after `const std = @import("std");`.
pub const murmur = struct {

  /// The `std.hash.murmur.Murmur2_32` struct in `std.hash.murmur`.
  pub const Murmur2_32 = struct {

    /// Call `std.hash.murmur.Murmur2_32.hash(str: []const u8)`. The result type is `u32`.
    pub fn hash(str: []const u8) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_32.hashWithSeed(str: []const u8, seed: u32)`. The result type is `u32`.
    pub fn hashWithSeed(str: []const u8, seed: u32) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_32.hashUint32(v: u32)`. The result type is `u32`.
    pub fn hashUint32(v: u32) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_32.hashUint32WithSeed(v: u32, seed: u32)`. The result type is `u32`.
    pub fn hashUint32WithSeed(v: u32, seed: u32) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_32.hashUint64(v: u64)`. The result type is `u32`.
    pub fn hashUint64(v: u64) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_32.hashUint64WithSeed(v: u64, seed: u32)`. The result type is `u32`.
    pub fn hashUint64WithSeed(v: u64, seed: u32) u32 { unreachable; }
  };

  /// The `std.hash.murmur.Murmur2_64` struct in `std.hash.murmur`.
  pub const Murmur2_64 = struct {

    /// Call `std.hash.murmur.Murmur2_64.hash(str: []const u8)`. The result type is `u64`.
    pub fn hash(str: []const u8) u64 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_64.hashWithSeed(str: []const u8, seed: u64)`. The result type is `u64`.
    pub fn hashWithSeed(str: []const u8, seed: u64) u64 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_64.hashUint32(v: u32)`. The result type is `u64`.
    pub fn hashUint32(v: u32) u64 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_64.hashUint32WithSeed(v: u32, seed: u64)`. The result type is `u64`.
    pub fn hashUint32WithSeed(v: u32, seed: u64) u64 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_64.hashUint64(v: u64)`. The result type is `u64`.
    pub fn hashUint64(v: u64) u64 { unreachable; }

    /// Call `std.hash.murmur.Murmur2_64.hashUint64WithSeed(v: u64, seed: u64)`. The result type is `u64`.
    pub fn hashUint64WithSeed(v: u64, seed: u64) u64 { unreachable; }
  };

  /// The `std.hash.murmur.Murmur3_32` struct in `std.hash.murmur`.
  pub const Murmur3_32 = struct {

    /// Call `std.hash.murmur.Murmur3_32.hash(str: []const u8)`. The result type is `u32`.
    pub fn hash(str: []const u8) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur3_32.hashWithSeed(str: []const u8, seed: u32)`. The result type is `u32`.
    pub fn hashWithSeed(str: []const u8, seed: u32) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur3_32.hashUint32(v: u32)`. The result type is `u32`.
    pub fn hashUint32(v: u32) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur3_32.hashUint32WithSeed(v: u32, seed: u32)`. The result type is `u32`.
    pub fn hashUint32WithSeed(v: u32, seed: u32) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur3_32.hashUint64(v: u64)`. The result type is `u32`.
    pub fn hashUint64(v: u64) u32 { unreachable; }

    /// Call `std.hash.murmur.Murmur3_32.hashUint64WithSeed(v: u64, seed: u32)`. The result type is `u32`.
    pub fn hashUint64WithSeed(v: u64, seed: u32) u32 { unreachable; }
  };
};
