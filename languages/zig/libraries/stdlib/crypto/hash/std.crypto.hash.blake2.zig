const std = @import("std");

/// Access `std.crypto.hash.blake2` after `const std = @import("std");`.
pub const blake2 = struct {

  /// Use `std.crypto.hash.blake2.Blake2s128` from `std.crypto.hash.blake2`. Defined as `Blake2s(128)`.
  pub const Blake2s128 = Blake2s(128);

  /// Use `std.crypto.hash.blake2.Blake2s160` from `std.crypto.hash.blake2`. Defined as `Blake2s(160)`.
  pub const Blake2s160 = Blake2s(160);

  /// Use `std.crypto.hash.blake2.Blake2s224` from `std.crypto.hash.blake2`. Defined as `Blake2s(224)`.
  pub const Blake2s224 = Blake2s(224);

  /// Use `std.crypto.hash.blake2.Blake2s256` from `std.crypto.hash.blake2`. Defined as `Blake2s(256)`.
  pub const Blake2s256 = Blake2s(256);

  /// Call `std.crypto.hash.blake2.Blake2s(comptime out_bits: usize)`. The result type is `type`.
  pub fn Blake2s(comptime out_bits: usize) type { unreachable; }

  /// Use `std.crypto.hash.blake2.Blake2b128` from `std.crypto.hash.blake2`. Defined as `Blake2b(128)`.
  pub const Blake2b128 = Blake2b(128);

  /// Use `std.crypto.hash.blake2.Blake2b160` from `std.crypto.hash.blake2`. Defined as `Blake2b(160)`.
  pub const Blake2b160 = Blake2b(160);

  /// Use `std.crypto.hash.blake2.Blake2b256` from `std.crypto.hash.blake2`. Defined as `Blake2b(256)`.
  pub const Blake2b256 = Blake2b(256);

  /// Use `std.crypto.hash.blake2.Blake2b384` from `std.crypto.hash.blake2`. Defined as `Blake2b(384)`.
  pub const Blake2b384 = Blake2b(384);

  /// Use `std.crypto.hash.blake2.Blake2b512` from `std.crypto.hash.blake2`. Defined as `Blake2b(512)`.
  pub const Blake2b512 = Blake2b(512);

  /// Call `std.crypto.hash.blake2.Blake2b(comptime out_bits: usize)`. The result type is `type`.
  pub fn Blake2b(comptime out_bits: usize) type { unreachable; }
};
