const std = @import("std");

/// Access `std.crypto.hash.sha3` after `const std = @import("std");`.
pub const sha3 = struct {

  /// Use `std.crypto.hash.sha3.Sha3_224` from `std.crypto.hash.sha3`. Defined as `Keccak(1600, 224, 0x06, 24)`.
  pub const Sha3_224 = Keccak(1600, 224, 0x06, 24);

  /// Use `std.crypto.hash.sha3.Sha3_256` from `std.crypto.hash.sha3`. Defined as `Keccak(1600, 256, 0x06, 24)`.
  pub const Sha3_256 = Keccak(1600, 256, 0x06, 24);

  /// Use `std.crypto.hash.sha3.Sha3_384` from `std.crypto.hash.sha3`. Defined as `Keccak(1600, 384, 0x06, 24)`.
  pub const Sha3_384 = Keccak(1600, 384, 0x06, 24);

  /// Use `std.crypto.hash.sha3.Sha3_512` from `std.crypto.hash.sha3`. Defined as `Keccak(1600, 512, 0x06, 24)`.
  pub const Sha3_512 = Keccak(1600, 512, 0x06, 24);

  /// Use `std.crypto.hash.sha3.Keccak256` from `std.crypto.hash.sha3`. Defined as `Keccak(1600, 256, 0x01, 24)`.
  pub const Keccak256 = Keccak(1600, 256, 0x01, 24);

  /// Use `std.crypto.hash.sha3.Keccak512` from `std.crypto.hash.sha3`. Defined as `Keccak(1600, 512, 0x01, 24)`.
  pub const Keccak512 = Keccak(1600, 512, 0x01, 24);

  /// Use `std.crypto.hash.sha3.Shake128` from `std.crypto.hash.sha3`. Defined as `Shake(128)`.
  pub const Shake128 = Shake(128);

  /// Use `std.crypto.hash.sha3.Shake256` from `std.crypto.hash.sha3`. Defined as `Shake(256)`.
  pub const Shake256 = Shake(256);

  /// Use `std.crypto.hash.sha3.CShake128` from `std.crypto.hash.sha3`. Defined as `CShake(128, null)`.
  pub const CShake128 = CShake(128, null);

  /// Use `std.crypto.hash.sha3.CShake256` from `std.crypto.hash.sha3`. Defined as `CShake(256, null)`.
  pub const CShake256 = CShake(256, null);

  /// Use `std.crypto.hash.sha3.KMac128` from `std.crypto.hash.sha3`. Defined as `KMac(128)`.
  pub const KMac128 = KMac(128);

  /// Use `std.crypto.hash.sha3.KMac256` from `std.crypto.hash.sha3`. Defined as `KMac(256)`.
  pub const KMac256 = KMac(256);

  /// Use `std.crypto.hash.sha3.TupleHash128` from `std.crypto.hash.sha3`. Defined as `TupleHash(128)`.
  pub const TupleHash128 = TupleHash(128);

  /// Use `std.crypto.hash.sha3.TupleHash256` from `std.crypto.hash.sha3`. Defined as `TupleHash(256)`.
  pub const TupleHash256 = TupleHash(256);

  /// Use `std.crypto.hash.sha3.KT128` from `std.crypto.hash.sha3`. Defined as `kangarootwelve.KT128`.
  pub const KT128 = kangarootwelve.KT128;

  /// Use `std.crypto.hash.sha3.KT256` from `std.crypto.hash.sha3`. Defined as `kangarootwelve.KT256`.
  pub const KT256 = kangarootwelve.KT256;

  /// TurboSHAKE128 is a XOF (a secure hash function with a variable output length), with a 128 bit security level.
  /// It is based on the same permutation as SHA3 and SHAKE128, but which much higher performance.
  /// The delimiter is 0x1f by default, but can be changed for context-separation.
  /// For a protocol that uses both KangarooTwelve and TurboSHAKE128, it is recommended to avoid using 0x06, 0x07 or 0x0b for the delimiter.
  pub fn TurboShake128(delim: ?u7) type { unreachable; }

  /// TurboSHAKE256 is a XOF (a secure hash function with a variable output length), with a 256 bit security level.
  /// It is based on the same permutation as SHA3 and SHAKE256, but which much higher performance.
  /// The delimiter is 0x1f by default, but can be changed for context-separation.
  pub fn TurboShake256(comptime delim: ?u7) type { unreachable; }

  /// A generic Keccak hash function.
  pub fn Keccak(comptime f: u11, comptime output_bits: u11, comptime default_delim: u8, comptime rounds: u5) type { unreachable; }

  /// The SHAKE extendable output hash function.
  pub fn Shake(comptime security_level: u11) type { unreachable; }

  /// The TurboSHAKE extendable output hash function.
  /// It is based on the same permutation as SHA3 and SHAKE, but which much higher performance.
  /// The delimiter is 0x1f by default, but can be changed for context-separation.
  /// https://eprint.iacr.org/2023/342
  pub fn TurboShake(comptime security_level: u11, comptime delim: ?u7) type { unreachable; }

  /// The cSHAKE extendable output hash function.
  /// cSHAKE is similar to SHAKE, but in addition to the input message, it also takes an optional context (aka customization string).
  pub fn CShake(comptime security_level: u11, comptime fname: ?[]const u8) type { unreachable; }

  /// The KMAC extendable output authentication function.
  /// KMAC is a keyed version of the cSHAKE function, with an optional context.
  /// It can be used as an SHA-3 based alternative to HMAC, as well as a generic keyed XoF (extendable output function).
  pub fn KMac(comptime security_level: u11) type { unreachable; }

  /// The TupleHash extendable output hash function, with domain-separated inputs.
  /// TupleHash is a secure hash function with a variable output length, based on the cSHAKE function.
  /// It is designed for unambiguously hashing tuples of data.
  ///
  /// With most hash functions, calling `update("A")` followed by `update("B")`is identical to `update("AB")`.
  /// With TupleHash, this is not the case: `update("A"); update("B")` is different from `update("AB")`.
  ///
  /// Any number of inputs can be hashed, and the output depends on individual inputs and their order.
  pub fn TupleHash(comptime security_level: u11) type { unreachable; }

  /// The NIST SP 800-185 encoded length format.
  pub const NistLengthEncoding = enum {

    /// Use `.left` when a `std.crypto.hash.sha3.NistLengthEncoding` value is expected.
    left,

    /// Use `.right` when a `std.crypto.hash.sha3.NistLengthEncoding` value is expected.
    right,

    /// A length encoded according to NIST SP 800-185.
    pub const Length = struct {

      /// The size of the encoded value, in bytes.
      len: usize,

      /// A buffer to store the encoded length.
      buf: [@sizeOf(usize) + 1]u8,

      /// Return the encoded length as a slice.
      pub fn slice(self: *const Length) []const u8 { unreachable; }
    };

    /// Encode a length according to NIST SP 800-185.
    pub fn encode(comptime encoding: NistLengthEncoding, len: usize) Length { unreachable; }
  };
};
