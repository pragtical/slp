const std = @import("std");

/// Access `std.hash` after `const std = @import("std");`.
pub const hash = struct {

  /// Use `std.hash.autoHash` from `std.hash`. Defined as `auto_hash.autoHash`.
  pub const autoHash = auto_hash.autoHash;

  /// Use `std.hash.autoHashStrat` from `std.hash`. Defined as `auto_hash.hash`.
  pub const autoHashStrat = auto_hash.hash;

  /// Use `std.hash.Strategy` from `std.hash`. Defined as `auto_hash.HashStrategy`.
  pub const Strategy = auto_hash.HashStrategy;

  /// Use `std.hash.Crc32` from `std.hash`. Defined as `crc.@"CRC-32/ISO-HDLC"`.
  pub const Crc32 = crc.@"CRC-32/ISO-HDLC";

  /// Use `std.hash.Fnv1a_32` from `std.hash`. Defined as `fnv.Fnv1a_32`.
  pub const Fnv1a_32 = fnv.Fnv1a_32;

  /// Use `std.hash.Fnv1a_64` from `std.hash`. Defined as `fnv.Fnv1a_64`.
  pub const Fnv1a_64 = fnv.Fnv1a_64;

  /// Use `std.hash.Fnv1a_128` from `std.hash`. Defined as `fnv.Fnv1a_128`.
  pub const Fnv1a_128 = fnv.Fnv1a_128;

  /// Use `std.hash.SipHash64` from `std.hash`. Defined as `siphash.SipHash64`.
  pub const SipHash64 = siphash.SipHash64;

  /// Use `std.hash.SipHash128` from `std.hash`. Defined as `siphash.SipHash128`.
  pub const SipHash128 = siphash.SipHash128;

  /// Use `std.hash.Murmur2_32` from `std.hash`. Defined as `murmur.Murmur2_32`.
  pub const Murmur2_32 = murmur.Murmur2_32;

  /// Use `std.hash.Murmur2_64` from `std.hash`. Defined as `murmur.Murmur2_64`.
  pub const Murmur2_64 = murmur.Murmur2_64;

  /// Use `std.hash.Murmur3_32` from `std.hash`. Defined as `murmur.Murmur3_32`.
  pub const Murmur3_32 = murmur.Murmur3_32;

  /// Use `std.hash.CityHash32` from `std.hash`. Defined as `cityhash.CityHash32`.
  pub const CityHash32 = cityhash.CityHash32;

  /// Use `std.hash.CityHash64` from `std.hash`. Defined as `cityhash.CityHash64`.
  pub const CityHash64 = cityhash.CityHash64;

  /// Use `std.hash.Wyhash` from `std.hash`. Defined as `wyhash.Wyhash`.
  pub const Wyhash = wyhash.Wyhash;

  /// Use `std.hash.XxHash3` from `std.hash`. Defined as `xxhash.XxHash3`.
  pub const XxHash3 = xxhash.XxHash3;

  /// Use `std.hash.XxHash64` from `std.hash`. Defined as `xxhash.XxHash64`.
  pub const XxHash64 = xxhash.XxHash64;

  /// Use `std.hash.XxHash32` from `std.hash`. Defined as `xxhash.XxHash32`.
  pub const XxHash32 = xxhash.XxHash32;

  /// Integer-to-integer hashing for bit widths <= 256.
  pub fn int(input: anytype) @TypeOf(input) { unreachable; }
};
