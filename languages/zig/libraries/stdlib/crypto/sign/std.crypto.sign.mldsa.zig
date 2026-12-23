const std = @import("std");

/// Module-Lattice-Based Digital Signature Algorithm (ML-DSA) as specified in NIST FIPS 204.
///
/// ML-DSA is a post-quantum secure digital signature scheme based on the hardness
/// of the Module Learning With Errors (MLWE) and Module Short Integer Solution (MSIS)
/// problems over module lattices.
///
/// We provide three parameter sets:
///
/// - ML-DSA-44: NIST security category 2 (128-bit security)
/// - ML-DSA-65: NIST security category 3 (192-bit security)
/// - ML-DSA-87: NIST security category 5 (256-bit security)
pub const mldsa = struct {

  /// ML-DSA-44 (Module-Lattice-Based Digital Signature Algorithm, 44 parameter set)
  /// as specified in NIST FIPS 204.
  ///
  /// This is a post-quantum signature scheme providing NIST security category 2,
  /// which is roughly equivalent to the security of SHA-256 or AES-128.
  ///
  /// Key sizes:
  ///
  /// - Public key: 1312 bytes
  /// - Secret key: 2560 bytes
  /// - Signature: 2420 bytes
  ///
  /// Example usage:
  ///
  /// ```zig
  /// const kp = MLDSA44.KeyPair.generate();
  /// const msg = "Hello, post-quantum world!";
  /// const sig = try kp.sign(msg, null);
  /// try sig.verify(msg, kp.public_key);
  /// ```
  pub const MLDSA44 = undefined;

  /// ML-DSA-65 (Module-Lattice-Based Digital Signature Algorithm, 65 parameter set)
  /// as specified in NIST FIPS 204.
  ///
  /// This is a post-quantum signature scheme providing NIST security category 3,
  /// which is roughly equivalent to the security of SHA-384 or AES-192.
  ///
  /// Key sizes:
  ///
  /// - Public key: 1952 bytes
  /// - Secret key: 4032 bytes
  /// - Signature: 3309 bytes
  ///
  /// This parameter set offers higher security than ML-DSA-44 at the cost of
  /// larger keys and signatures.
  pub const MLDSA65 = undefined;

  /// ML-DSA-87 (Module-Lattice-Based Digital Signature Algorithm, 87 parameter set)
  /// as specified in NIST FIPS 204.
  ///
  /// This is a post-quantum signature scheme providing NIST security category 5,
  /// which is roughly equivalent to the security of SHA-512 or AES-256.
  ///
  /// Key sizes:
  ///
  /// - Public key: 2592 bytes
  /// - Secret key: 4896 bytes
  /// - Signature: 4627 bytes
  ///
  /// This parameter set offers the highest security level among the three ML-DSA
  /// variants, suitable for applications requiring maximum security assurance.
  pub const MLDSA87 = undefined;
};
