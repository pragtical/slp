const std = @import("std");

/// Access `std.crypto.hash.composition` after `const std = @import("std");`.
pub const composition = struct {

  /// The composition of two hash functions: H1 o H2, with the same API as regular hash functions.
  ///
  /// The security level of a hash cascade doesn't exceed the security level of the weakest function.
  ///
  /// However, Merkle–Damgård constructions such as SHA-256 are vulnerable to length-extension attacks,
  /// where under some conditions, `H(x||e)` can be efficiently computed without knowing `x`.
  /// The composition of two hash functions is a common defense against such attacks.
  ///
  /// This is not necessary with modern hash functions, such as SHA-3, BLAKE2 and BLAKE3.
  pub fn Composition(comptime H1: type, comptime H2: type) type { unreachable; }

  /// SHA-256(SHA-256())
  pub const Sha256oSha256 = Composition(sha2.Sha256, sha2.Sha256);

  /// SHA-384(SHA-384())
  pub const Sha384oSha384 = Composition(sha2.Sha384, sha2.Sha384);

  /// SHA-512(SHA-512())
  pub const Sha512oSha512 = Composition(sha2.Sha512, sha2.Sha512);
};
