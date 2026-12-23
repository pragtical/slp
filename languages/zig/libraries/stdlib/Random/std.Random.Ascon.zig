const std = @import("std");

/// CSPRNG based on the Reverie construction, a permutation-based PRNG
/// with forward security, instantiated with the Ascon(128,12,8) permutation.
///
/// Compared to ChaCha, this PRNG has a much smaller state, and can be
/// a better choice for constrained environments.
///
/// References:
/// - A Robust and Sponge-Like PRNG with Improved Efficiency https://eprint.iacr.org/2016/886.pdf
/// - Ascon https://ascon.iaik.tugraz.at/files/asconv12-nist.pdf
pub const Ascon = struct {

  /// Use `std.Random.Ascon.secret_seed_length` from `std.Random.Ascon`. Defined as `32`.
  pub const secret_seed_length = 32;

  /// The seed must be uniform, secret and `secret_seed_length` bytes long.
  pub fn init(secret_seed: [secret_seed_length]u8) Self { unreachable; }

  /// Inserts entropy to refresh the internal state.
  pub fn addEntropy(self: *Self, bytes: []const u8) void { unreachable; }

  /// Returns a `std.Random` structure backed by the current RNG.
  pub fn random(self: *Self) std.Random { unreachable; }

  /// Fills the buffer with random bytes.
  pub fn fill(self: *Self, buf: []u8) void { unreachable; }
};
