const std = @import("std");

/// The SHA-1 function is now considered cryptographically broken.
/// Namely, it is feasible to find multiple inputs producing the same hash.
/// For a fast-performing, cryptographically secure hash function, see SHA512/256, BLAKE2 or BLAKE3.
pub const Sha1 = struct {

  /// Use `std.crypto.hash.Sha1.block_length` from `std.crypto.hash.Sha1`. Defined as `64`.
  pub const block_length = 64;

  /// Use `std.crypto.hash.Sha1.digest_length` from `std.crypto.hash.Sha1`. Defined as `20`.
  pub const digest_length = 20;

  /// Use `std.crypto.hash.Sha1.Options` from `std.crypto.hash.Sha1`. Defined as `struct {}`.
  pub const Options = struct {};

  /// Call `std.crypto.hash.Sha1.init(options: Options)`. The result type is `Sha1`.
  pub fn init(options: Options) Sha1 { unreachable; }

  /// Call `std.crypto.hash.Sha1.hash(b: []const u8, out: *[digest_length]u8, options: Options)`. The result type is `void`.
  pub fn hash(b: []const u8, out: *[digest_length]u8, options: Options) void { unreachable; }

  /// Call `std.crypto.hash.Sha1.update(d: *Sha1, b: []const u8)`. The result type is `void`.
  pub fn update(d: *Sha1, b: []const u8) void { unreachable; }

  /// Call `std.crypto.hash.Sha1.peek(d: Sha1)`. The result type is `[digest_length]u8`.
  pub fn peek(d: Sha1) [digest_length]u8 { unreachable; }

  /// Call `std.crypto.hash.Sha1.final(d: *Sha1, out: *[digest_length]u8)`. The result type is `void`.
  pub fn final(d: *Sha1, out: *[digest_length]u8) void { unreachable; }

  /// Call `std.crypto.hash.Sha1.finalResult(d: *Sha1)`. The result type is `[digest_length]u8`.
  pub fn finalResult(d: *Sha1) [digest_length]u8 { unreachable; }
};
