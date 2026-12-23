const std = @import("std");

/// Access `std.crypto.sign.ecdsa` after `const std = @import("std");`.
pub const ecdsa = struct {

  /// ECDSA over P-256 with SHA-256.
  pub const EcdsaP256Sha256 = Ecdsa(crypto.ecc.P256, crypto.hash.sha2.Sha256);

  /// ECDSA over P-256 with SHA3-256.
  pub const EcdsaP256Sha3_256 = Ecdsa(crypto.ecc.P256, crypto.hash.sha3.Sha3_256);

  /// ECDSA over P-384 with SHA-384.
  pub const EcdsaP384Sha384 = Ecdsa(crypto.ecc.P384, crypto.hash.sha2.Sha384);

  /// ECDSA over P-384 with SHA3-384.
  pub const EcdsaP384Sha3_384 = Ecdsa(crypto.ecc.P384, crypto.hash.sha3.Sha3_384);

  /// ECDSA over Secp256k1 with SHA-256.
  pub const EcdsaSecp256k1Sha256 = Ecdsa(crypto.ecc.Secp256k1, crypto.hash.sha2.Sha256);

  /// ECDSA over Secp256k1 with SHA-256(SHA-256()) -- The Bitcoin signature system.
  pub const EcdsaSecp256k1Sha256oSha256 = Ecdsa(crypto.ecc.Secp256k1, crypto.hash.composition.Sha256oSha256);

  /// Elliptic Curve Digital Signature Algorithm (ECDSA).
  pub fn Ecdsa(comptime C: type, comptime H: type) type { unreachable; }
};
