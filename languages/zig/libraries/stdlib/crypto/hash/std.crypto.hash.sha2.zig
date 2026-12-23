const std = @import("std");

/// Secure Hashing Algorithm 2 (SHA2)
///
/// Published by the National Institute of Standards and Technology (NIST) [1] [2].
///
/// Truncation mitigates length-extension attacks but increases vulnerability to collision
/// attacks. Collision attacks remain impractical for all types defined here.
///
/// T: original hash function, whose output is simply truncated.
///    A truncated output is just the first bytes of a longer output.
/// _: hash function with context separation.
///    Different lengths produce completely different outputs.
///
/// [1] https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.180-4.pdf
/// [2] https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-208.pdf
pub const sha2 = struct {

  /// Use `std.crypto.hash.sha2.Sha224` from `std.crypto.hash.sha2`. Defined as `Sha2x32(iv224, 224)`.
  pub const Sha224 = Sha2x32(iv224, 224);

  /// Use `std.crypto.hash.sha2.Sha256` from `std.crypto.hash.sha2`. Defined as `Sha2x32(iv256, 256)`.
  pub const Sha256 = Sha2x32(iv256, 256);

  /// Use `std.crypto.hash.sha2.Sha384` from `std.crypto.hash.sha2`. Defined as `Sha2x64(iv384, 384)`.
  pub const Sha384 = Sha2x64(iv384, 384);

  /// Use `std.crypto.hash.sha2.Sha512` from `std.crypto.hash.sha2`. Defined as `Sha2x64(iv512, 512)`.
  pub const Sha512 = Sha2x64(iv512, 512);

  /// SHA-256 truncated to leftmost 192 bits.
  pub const Sha256T192 = Sha2x32(iv256, 192);

  /// SHA-512 truncated to leftmost 224 bits.
  pub const Sha512T224 = Sha2x64(iv512, 224);

  /// SHA-512 truncated to leftmost 256 bits.
  pub const Sha512T256 = Sha2x64(iv512, 256);

  /// SHA-512 with a different initialization vector truncated to leftmost 224 bits.
  pub const Sha512_224 = Sha2x64(truncatedSha512Iv(224), 224);

  /// SHA-512 with a different initialization vector truncated to leftmost 256 bits.
  pub const Sha512_256 = Sha2x64(truncatedSha512Iv(256), 256);
};
