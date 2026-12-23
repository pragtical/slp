const std = @import("std");

/// CSPRNG based on the ChaCha8 stream cipher, with forward security.
///
/// References:
/// - Fast-key-erasure random-number generators https://blog.cr.yp.to/20170723-random.html
pub const ChaCha = struct {

  /// Use `std.Random.ChaCha.secret_seed_length` from `std.Random.ChaCha`. Defined as `Cipher.key_length`.
  pub const secret_seed_length = Cipher.key_length;

  /// The seed must be uniform, secret and `secret_seed_length` bytes long.
  pub fn init(secret_seed: [secret_seed_length]u8) Self { unreachable; }

  /// Inserts entropy to refresh the internal state.
  pub fn addEntropy(self: *Self, bytes: []const u8) void { unreachable; }

  /// Returns a `std.Random` structure backed by the current RNG.
  pub fn random(self: *Self) std.Random { unreachable; }

  /// Fills the buffer with random bytes.
  pub fn fill(self: *Self, buf_: []u8) void { unreachable; }
};
