const std = @import("std");

/// Hybrid Post-Quantum/Traditional Key Encapsulation Mechanisms.
///
/// Hybrid KEMs combine a post-quantum secure KEM with a traditional
/// elliptic curve Diffie-Hellman key exchange.
///
/// The hybrid construction provides security against both classical and quantum
/// adversaries: even if one component is broken, the combined scheme remains secure
/// as long as the other component holds.
///
/// The implementation follows the IETF CFRG draft specification for concrete hybrid KEMs:
/// https://datatracker.ietf.org/doc/draft-irtf-cfrg-concrete-hybrid-kems/
///
/// The combiner uses the C2PRI construction to derive the final shared secret
/// from the component shared secrets, ciphertext, and public key.
pub const hybrid = struct {

  /// ML-KEM-768 combined with X25519 (Curve25519) aka X-Wing.
  /// Targets approximately 128-bit post-quantum security level.
  pub const MlKem768X25519 = undefined;

  /// ML-KEM-768 combined with NIST P-256.
  /// Targets approximately 128-bit post-quantum security level.
  pub const MlKem768P256 = undefined;

  /// ML-KEM-1024 combined with NIST P-384.
  /// Targets approximately 192-bit post-quantum security level.
  pub const MlKem1024P384 = undefined;

  /// Configuration parameters for a hybrid KEM.
  pub const Params = struct {

    /// Human-readable name of the hybrid KEM (e.g., "MLKEM768-X25519").
    name: []const u8,

    /// Domain separation label used in the combiner function.
    label: []const u8,

    /// The post-quantum KEM type (e.g., ml_kem.MLKem768).
    PqKem: type,

    /// The traditional elliptic curve group type.
    Group: type,

    /// Seed length in bytes for the hybrid KEM (decapsulation key size).
    Nseed: usize,

    /// Encapsulation key (public key) length in bytes.
    Nek: usize,

    /// Decapsulation key (secret key) length in bytes.
    Ndk: usize,

    /// Ciphertext length in bytes.
    Nct: usize,

    /// Shared secret length in bytes.
    Nss: usize,

    /// Extendable output function for seed expansion (default: SHAKE256).
    Xof: type,
  };

  /// Constructs a hybrid KEM type from the given parameters.
  ///
  /// A hybrid KEM combines a post-quantum KEM with a traditional elliptic curve
  /// Diffie-Hellman key exchange. The shared secrets from both components are
  /// combined using the C2PRI combiner construction with SHA3-256.
  ///
  /// The resulting type provides:
  /// - `PublicKey`: The hybrid encapsulation (public) key
  /// - `SecretKey`: The hybrid decapsulation (secret) key
  /// - `KeyPair`: A public/secret key pair
  /// - `EncapsulatedSecret`: A shared secret with its ciphertext
  pub fn HybridKem(comptime params: Params) type { unreachable; }
};
