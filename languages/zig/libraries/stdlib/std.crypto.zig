const std = @import("std");

/// Cryptography.
pub const crypto = struct {

  /// Authenticated Encryption with Associated Data
  pub const aead = struct {

    /// The `std.crypto.aead.aegis` struct in `std.crypto.aead`.
    pub const aegis = struct {

      /// Use `std.crypto.aead.aegis.Aegis128X4` from `std.crypto.aead.aegis`. Defined as `variants.Aegis128X4`.
      pub const Aegis128X4 = variants.Aegis128X4;

      /// Use `std.crypto.aead.aegis.Aegis128X2` from `std.crypto.aead.aegis`. Defined as `variants.Aegis128X2`.
      pub const Aegis128X2 = variants.Aegis128X2;

      /// Use `std.crypto.aead.aegis.Aegis128L` from `std.crypto.aead.aegis`. Defined as `variants.Aegis128L`.
      pub const Aegis128L = variants.Aegis128L;

      /// Use `std.crypto.aead.aegis.Aegis256X4` from `std.crypto.aead.aegis`. Defined as `variants.Aegis256X4`.
      pub const Aegis256X4 = variants.Aegis256X4;

      /// Use `std.crypto.aead.aegis.Aegis256X2` from `std.crypto.aead.aegis`. Defined as `variants.Aegis256X2`.
      pub const Aegis256X2 = variants.Aegis256X2;

      /// Use `std.crypto.aead.aegis.Aegis256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis256`.
      pub const Aegis256 = variants.Aegis256;

      /// Use `std.crypto.aead.aegis.Aegis128X4_256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis128X4_256`.
      pub const Aegis128X4_256 = variants.Aegis128X4_256;

      /// Use `std.crypto.aead.aegis.Aegis128X2_256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis128X2_256`.
      pub const Aegis128X2_256 = variants.Aegis128X2_256;

      /// Use `std.crypto.aead.aegis.Aegis128L_256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis128L_256`.
      pub const Aegis128L_256 = variants.Aegis128L_256;

      /// Use `std.crypto.aead.aegis.Aegis256X4_256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis256X4_256`.
      pub const Aegis256X4_256 = variants.Aegis256X4_256;

      /// Use `std.crypto.aead.aegis.Aegis256X2_256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis256X2_256`.
      pub const Aegis256X2_256 = variants.Aegis256X2_256;

      /// Use `std.crypto.aead.aegis.Aegis256_256` from `std.crypto.aead.aegis`. Defined as `variants.Aegis256_256`.
      pub const Aegis256_256 = variants.Aegis256_256;
    };

    /// The `std.crypto.aead.aes_gcm` struct in `std.crypto.aead`.
    pub const aes_gcm = struct {

      /// Use `std.crypto.aead.aes_gcm.Aes128Gcm` from `std.crypto.aead.aes_gcm`. Defined as `@import("crypto/aes_gcm.zig").Aes128Gcm`.
      pub const Aes128Gcm = @import("crypto/aes_gcm.zig").Aes128Gcm;

      /// Use `std.crypto.aead.aes_gcm.Aes256Gcm` from `std.crypto.aead.aes_gcm`. Defined as `@import("crypto/aes_gcm.zig").Aes256Gcm`.
      pub const Aes256Gcm = @import("crypto/aes_gcm.zig").Aes256Gcm;
    };

    /// The `std.crypto.aead.aes_gcm_siv` struct in `std.crypto.aead`.
    pub const aes_gcm_siv = struct {

      /// Use `std.crypto.aead.aes_gcm_siv.Aes128GcmSiv` from `std.crypto.aead.aes_gcm_siv`. Defined as `@import("crypto/aes_gcm_siv.zig").Aes128GcmSiv`.
      pub const Aes128GcmSiv = @import("crypto/aes_gcm_siv.zig").Aes128GcmSiv;

      /// Use `std.crypto.aead.aes_gcm_siv.Aes256GcmSiv` from `std.crypto.aead.aes_gcm_siv`. Defined as `@import("crypto/aes_gcm_siv.zig").Aes256GcmSiv`.
      pub const Aes256GcmSiv = @import("crypto/aes_gcm_siv.zig").Aes256GcmSiv;
    };

    /// The `std.crypto.aead.aes_siv` struct in `std.crypto.aead`.
    pub const aes_siv = struct {

      /// Use `std.crypto.aead.aes_siv.Aes128Siv` from `std.crypto.aead.aes_siv`. Defined as `@import("crypto/aes_siv.zig").Aes128Siv`.
      pub const Aes128Siv = @import("crypto/aes_siv.zig").Aes128Siv;

      /// Use `std.crypto.aead.aes_siv.Aes256Siv` from `std.crypto.aead.aes_siv`. Defined as `@import("crypto/aes_siv.zig").Aes256Siv`.
      pub const Aes256Siv = @import("crypto/aes_siv.zig").Aes256Siv;
    };

    /// The `std.crypto.aead.aes_ocb` struct in `std.crypto.aead`.
    pub const aes_ocb = struct {

      /// Use `std.crypto.aead.aes_ocb.Aes128Ocb` from `std.crypto.aead.aes_ocb`. Defined as `@import("crypto/aes_ocb.zig").Aes128Ocb`.
      pub const Aes128Ocb = @import("crypto/aes_ocb.zig").Aes128Ocb;

      /// Use `std.crypto.aead.aes_ocb.Aes256Ocb` from `std.crypto.aead.aes_ocb`. Defined as `@import("crypto/aes_ocb.zig").Aes256Ocb`.
      pub const Aes256Ocb = @import("crypto/aes_ocb.zig").Aes256Ocb;
    };

    /// The `std.crypto.aead.ascon` struct in `std.crypto.aead`.
    pub const ascon = struct {

      /// Use `std.crypto.aead.ascon.AsconAead128` from `std.crypto.aead.ascon`. Defined as `@import("crypto/ascon.zig").AsconAead128`.
      pub const AsconAead128 = @import("crypto/ascon.zig").AsconAead128;
    };

    /// The `std.crypto.aead.chacha_poly` struct in `std.crypto.aead`.
    pub const chacha_poly = struct {

      /// Use `std.crypto.aead.chacha_poly.ChaCha20Poly1305` from `std.crypto.aead.chacha_poly`. Defined as `@import("crypto/chacha20.zig").ChaCha20Poly1305`.
      pub const ChaCha20Poly1305 = @import("crypto/chacha20.zig").ChaCha20Poly1305;

      /// Use `std.crypto.aead.chacha_poly.ChaCha12Poly1305` from `std.crypto.aead.chacha_poly`. Defined as `@import("crypto/chacha20.zig").ChaCha12Poly1305`.
      pub const ChaCha12Poly1305 = @import("crypto/chacha20.zig").ChaCha12Poly1305;

      /// Use `std.crypto.aead.chacha_poly.ChaCha8Poly1305` from `std.crypto.aead.chacha_poly`. Defined as `@import("crypto/chacha20.zig").ChaCha8Poly1305`.
      pub const ChaCha8Poly1305 = @import("crypto/chacha20.zig").ChaCha8Poly1305;

      /// Use `std.crypto.aead.chacha_poly.XChaCha20Poly1305` from `std.crypto.aead.chacha_poly`. Defined as `@import("crypto/chacha20.zig").XChaCha20Poly1305`.
      pub const XChaCha20Poly1305 = @import("crypto/chacha20.zig").XChaCha20Poly1305;

      /// Use `std.crypto.aead.chacha_poly.XChaCha12Poly1305` from `std.crypto.aead.chacha_poly`. Defined as `@import("crypto/chacha20.zig").XChaCha12Poly1305`.
      pub const XChaCha12Poly1305 = @import("crypto/chacha20.zig").XChaCha12Poly1305;

      /// Use `std.crypto.aead.chacha_poly.XChaCha8Poly1305` from `std.crypto.aead.chacha_poly`. Defined as `@import("crypto/chacha20.zig").XChaCha8Poly1305`.
      pub const XChaCha8Poly1305 = @import("crypto/chacha20.zig").XChaCha8Poly1305;
    };

    /// The `std.crypto.aead.salsa_poly` struct in `std.crypto.aead`.
    pub const salsa_poly = struct {

      /// Use `std.crypto.aead.salsa_poly.XSalsa20Poly1305` from `std.crypto.aead.salsa_poly`. Defined as `@import("crypto/salsa20.zig").XSalsa20Poly1305`.
      pub const XSalsa20Poly1305 = @import("crypto/salsa20.zig").XSalsa20Poly1305;
    };
  };

  /// Authentication (MAC) functions.
  pub const auth = struct {

    /// The `std.crypto.auth.aegis` struct in `std.crypto.auth`.
    pub const aegis = struct {

      /// Use `std.crypto.auth.aegis.Aegis128X4Mac` from `std.crypto.auth.aegis`. Defined as `variants.Aegis128X4Mac`.
      pub const Aegis128X4Mac = variants.Aegis128X4Mac;

      /// Use `std.crypto.auth.aegis.Aegis128X2Mac` from `std.crypto.auth.aegis`. Defined as `variants.Aegis128X2Mac`.
      pub const Aegis128X2Mac = variants.Aegis128X2Mac;

      /// Use `std.crypto.auth.aegis.Aegis128LMac` from `std.crypto.auth.aegis`. Defined as `variants.Aegis128LMac`.
      pub const Aegis128LMac = variants.Aegis128LMac;

      /// Use `std.crypto.auth.aegis.Aegis256X4Mac` from `std.crypto.auth.aegis`. Defined as `variants.Aegis256X4Mac`.
      pub const Aegis256X4Mac = variants.Aegis256X4Mac;

      /// Use `std.crypto.auth.aegis.Aegis256X2Mac` from `std.crypto.auth.aegis`. Defined as `variants.Aegis256X2Mac`.
      pub const Aegis256X2Mac = variants.Aegis256X2Mac;

      /// Use `std.crypto.auth.aegis.Aegis256Mac` from `std.crypto.auth.aegis`. Defined as `variants.Aegis256Mac`.
      pub const Aegis256Mac = variants.Aegis256Mac;

      /// Use `std.crypto.auth.aegis.Aegis128X4Mac_128` from `std.crypto.auth.aegis`. Defined as `variants.Aegis128X4Mac_128`.
      pub const Aegis128X4Mac_128 = variants.Aegis128X4Mac_128;

      /// Use `std.crypto.auth.aegis.Aegis128X2Mac_128` from `std.crypto.auth.aegis`. Defined as `variants.Aegis128X2Mac_128`.
      pub const Aegis128X2Mac_128 = variants.Aegis128X2Mac_128;

      /// Use `std.crypto.auth.aegis.Aegis128LMac_128` from `std.crypto.auth.aegis`. Defined as `variants.Aegis128LMac_128`.
      pub const Aegis128LMac_128 = variants.Aegis128LMac_128;

      /// Use `std.crypto.auth.aegis.Aegis256X4Mac_128` from `std.crypto.auth.aegis`. Defined as `variants.Aegis256X4Mac_128`.
      pub const Aegis256X4Mac_128 = variants.Aegis256X4Mac_128;

      /// Use `std.crypto.auth.aegis.Aegis256X2Mac_128` from `std.crypto.auth.aegis`. Defined as `variants.Aegis256X2Mac_128`.
      pub const Aegis256X2Mac_128 = variants.Aegis256X2Mac_128;

      /// Use `std.crypto.auth.aegis.Aegis256Mac_128` from `std.crypto.auth.aegis`. Defined as `variants.Aegis256Mac_128`.
      pub const Aegis256Mac_128 = variants.Aegis256Mac_128;
    };
  };

  /// Core functions, that should rarely be used directly by applications.
  pub const core = struct {

    /// Use `std.crypto.core.Ascon` from `std.crypto.core`. Defined as `@import("crypto/ascon.zig").State`.
    pub const Ascon = @import("crypto/ascon.zig").State;
  };

  /// Diffie-Hellman key exchange functions.
  pub const dh = struct {

    /// Use `std.crypto.dh.X25519` from `std.crypto.dh`. Defined as `@import("crypto/25519/x25519.zig").X25519`.
    pub const X25519 = @import("crypto/25519/x25519.zig").X25519;
  };

  /// Key Encapsulation Mechanisms.
  pub const kem = struct {

    /// Use `std.crypto.kem.kyber_d00` from `std.crypto.kem`. Defined as `@import("crypto/ml_kem.zig").d00`.
    pub const kyber_d00 = @import("crypto/ml_kem.zig").d00;

    /// Use `std.crypto.kem.ml_kem` from `std.crypto.kem`. Defined as `@import("crypto/ml_kem.zig").nist`.
    pub const ml_kem = @import("crypto/ml_kem.zig").nist;
  };

  /// Elliptic-curve arithmetic.
  pub const ecc = struct {

    /// Use `std.crypto.ecc.Curve25519` from `std.crypto.ecc`. Defined as `@import("crypto/25519/curve25519.zig").Curve25519`.
    pub const Curve25519 = @import("crypto/25519/curve25519.zig").Curve25519;

    /// Use `std.crypto.ecc.Edwards25519` from `std.crypto.ecc`. Defined as `@import("crypto/25519/edwards25519.zig").Edwards25519`.
    pub const Edwards25519 = @import("crypto/25519/edwards25519.zig").Edwards25519;

    /// Use `std.crypto.ecc.P256` from `std.crypto.ecc`. Defined as `@import("crypto/pcurves/p256.zig").P256`.
    pub const P256 = @import("crypto/pcurves/p256.zig").P256;

    /// Use `std.crypto.ecc.P384` from `std.crypto.ecc`. Defined as `@import("crypto/pcurves/p384.zig").P384`.
    pub const P384 = @import("crypto/pcurves/p384.zig").P384;

    /// Use `std.crypto.ecc.Ristretto255` from `std.crypto.ecc`. Defined as `@import("crypto/25519/ristretto255.zig").Ristretto255`.
    pub const Ristretto255 = @import("crypto/25519/ristretto255.zig").Ristretto255;

    /// Use `std.crypto.ecc.Secp256k1` from `std.crypto.ecc`. Defined as `@import("crypto/pcurves/secp256k1.zig").Secp256k1`.
    pub const Secp256k1 = @import("crypto/pcurves/secp256k1.zig").Secp256k1;
  };

  /// Hash functions.
  pub const hash = struct {

    /// The `std.crypto.hash.ascon` struct in `std.crypto.hash`.
    pub const ascon = struct {

      /// Use `std.crypto.hash.ascon.AsconHash256` from `std.crypto.hash.ascon`. Defined as `variants.AsconHash256`.
      pub const AsconHash256 = variants.AsconHash256;

      /// Use `std.crypto.hash.ascon.AsconXof128` from `std.crypto.hash.ascon`. Defined as `variants.AsconXof128`.
      pub const AsconXof128 = variants.AsconXof128;

      /// Use `std.crypto.hash.ascon.AsconCxof128` from `std.crypto.hash.ascon`. Defined as `variants.AsconCxof128`.
      pub const AsconCxof128 = variants.AsconCxof128;
    };

    /// Use `std.crypto.hash.Blake3` from `std.crypto.hash`. Defined as `@import("crypto/blake3.zig").Blake3`.
    pub const Blake3 = @import("crypto/blake3.zig").Blake3;

    /// Use `std.crypto.hash.Md5` from `std.crypto.hash`. Defined as `@import("crypto/md5.zig").Md5`.
    pub const Md5 = @import("crypto/md5.zig").Md5;
  };

  /// Key derivation functions.
  pub const kdf = struct {
  };

  /// MAC functions requiring single-use secret keys.
  pub const onetimeauth = struct {

    /// Use `std.crypto.onetimeauth.Ghash` from `std.crypto.onetimeauth`. Defined as `@import("crypto/ghash_polyval.zig").Ghash`.
    pub const Ghash = @import("crypto/ghash_polyval.zig").Ghash;

    /// Use `std.crypto.onetimeauth.Polyval` from `std.crypto.onetimeauth`. Defined as `@import("crypto/ghash_polyval.zig").Polyval`.
    pub const Polyval = @import("crypto/ghash_polyval.zig").Polyval;

    /// Use `std.crypto.onetimeauth.Poly1305` from `std.crypto.onetimeauth`. Defined as `@import("crypto/poly1305.zig").Poly1305`.
    pub const Poly1305 = @import("crypto/poly1305.zig").Poly1305;
  };

  /// A password hashing function derives a uniform key from low-entropy input material such as passwords.
  /// It is intentionally slow or expensive.
  ///
  /// With the standard definition of a key derivation function, if a key space is small, an exhaustive search may be practical.
  /// Password hashing functions make exhaustive searches way slower or way more expensive, even when implemented on GPUs and ASICs, by using different, optionally combined strategies:
  ///
  /// - Requiring a lot of computation cycles to complete
  /// - Requiring a lot of memory to complete
  /// - Requiring multiple CPU cores to complete
  /// - Requiring cache-local data to complete in reasonable time
  /// - Requiring large static tables
  /// - Avoiding precomputations and time/memory tradeoffs
  /// - Requiring multi-party computations
  /// - Combining the input material with random per-entry data (salts), application-specific contexts and keys
  ///
  /// Password hashing functions must be used whenever sensitive data has to be directly derived from a password.
  pub const pwhash = struct {

    /// The `std.crypto.pwhash.Encoding` enum in `std.crypto.pwhash`.
    pub const Encoding = enum {

      /// Use `.phc` when a `std.crypto.pwhash.Encoding` value is expected.
      phc,

      /// Use `.crypt` when a `std.crypto.pwhash.Encoding` value is expected.
      crypt,
    };

    /// Use `std.crypto.pwhash.Error` from `std.crypto.pwhash`. Defined as `HasherError || error{AllocatorRequired}`.
    pub const Error = HasherError || error{AllocatorRequired};

    /// Use `std.crypto.pwhash.HasherError` from `std.crypto.pwhash`. Defined as `KdfError || phc_format.Error`.
    pub const HasherError = KdfError || phc_format.Error;

    /// Use `std.crypto.pwhash.KdfError` from `std.crypto.pwhash`. Defined as `errors.Error || std.mem.Allocator.Error || std.Thread.SpawnError || std.Io.Cancelable`.
    pub const KdfError = errors.Error || std.mem.Allocator.Error || std.Thread.SpawnError || std.Io.Cancelable;

    /// Use `std.crypto.pwhash.pbkdf2` from `std.crypto.pwhash`. Defined as `@import("crypto/pbkdf2.zig").pbkdf2`.
    pub const pbkdf2 = @import("crypto/pbkdf2.zig").pbkdf2;
  };

  /// Digital signature functions.
  pub const sign = struct {

    /// Use `std.crypto.sign.Ed25519` from `std.crypto.sign`. Defined as `@import("crypto/25519/ed25519.zig").Ed25519`.
    pub const Ed25519 = @import("crypto/25519/ed25519.zig").Ed25519;
  };

  /// Stream ciphers. These do not provide any kind of authentication.
  /// Most applications should be using AEAD constructions instead of stream ciphers directly.
  pub const stream = struct {

    /// The `std.crypto.stream.chacha` struct in `std.crypto.stream`.
    pub const chacha = struct {

      /// Use `std.crypto.stream.chacha.ChaCha20IETF` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").ChaCha20IETF`.
      pub const ChaCha20IETF = @import("crypto/chacha20.zig").ChaCha20IETF;

      /// Use `std.crypto.stream.chacha.ChaCha12IETF` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").ChaCha12IETF`.
      pub const ChaCha12IETF = @import("crypto/chacha20.zig").ChaCha12IETF;

      /// Use `std.crypto.stream.chacha.ChaCha8IETF` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").ChaCha8IETF`.
      pub const ChaCha8IETF = @import("crypto/chacha20.zig").ChaCha8IETF;

      /// Use `std.crypto.stream.chacha.ChaCha20With64BitNonce` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").ChaCha20With64BitNonce`.
      pub const ChaCha20With64BitNonce = @import("crypto/chacha20.zig").ChaCha20With64BitNonce;

      /// Use `std.crypto.stream.chacha.ChaCha12With64BitNonce` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").ChaCha12With64BitNonce`.
      pub const ChaCha12With64BitNonce = @import("crypto/chacha20.zig").ChaCha12With64BitNonce;

      /// Use `std.crypto.stream.chacha.ChaCha8With64BitNonce` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").ChaCha8With64BitNonce`.
      pub const ChaCha8With64BitNonce = @import("crypto/chacha20.zig").ChaCha8With64BitNonce;

      /// Use `std.crypto.stream.chacha.XChaCha20IETF` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").XChaCha20IETF`.
      pub const XChaCha20IETF = @import("crypto/chacha20.zig").XChaCha20IETF;

      /// Use `std.crypto.stream.chacha.XChaCha12IETF` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").XChaCha12IETF`.
      pub const XChaCha12IETF = @import("crypto/chacha20.zig").XChaCha12IETF;

      /// Use `std.crypto.stream.chacha.XChaCha8IETF` from `std.crypto.stream.chacha`. Defined as `@import("crypto/chacha20.zig").XChaCha8IETF`.
      pub const XChaCha8IETF = @import("crypto/chacha20.zig").XChaCha8IETF;
    };

    /// The `std.crypto.stream.salsa` struct in `std.crypto.stream`.
    pub const salsa = struct {

      /// Use `std.crypto.stream.salsa.Salsa` from `std.crypto.stream.salsa`. Defined as `@import("crypto/salsa20.zig").Salsa`.
      pub const Salsa = @import("crypto/salsa20.zig").Salsa;

      /// Use `std.crypto.stream.salsa.XSalsa` from `std.crypto.stream.salsa`. Defined as `@import("crypto/salsa20.zig").XSalsa`.
      pub const XSalsa = @import("crypto/salsa20.zig").XSalsa;

      /// Use `std.crypto.stream.salsa.Salsa20` from `std.crypto.stream.salsa`. Defined as `@import("crypto/salsa20.zig").Salsa20`.
      pub const Salsa20 = @import("crypto/salsa20.zig").Salsa20;

      /// Use `std.crypto.stream.salsa.XSalsa20` from `std.crypto.stream.salsa`. Defined as `@import("crypto/salsa20.zig").XSalsa20`.
      pub const XSalsa20 = @import("crypto/salsa20.zig").XSalsa20;
    };
  };

  /// The `std.crypto.nacl` struct in `std.crypto`.
  pub const nacl = struct {

    /// Use `std.crypto.nacl.Box` from `std.crypto.nacl`. Defined as `salsa20.Box`.
    pub const Box = salsa20.Box;

    /// Use `std.crypto.nacl.SecretBox` from `std.crypto.nacl`. Defined as `salsa20.SecretBox`.
    pub const SecretBox = salsa20.SecretBox;

    /// Use `std.crypto.nacl.SealedBox` from `std.crypto.nacl`. Defined as `salsa20.SealedBox`.
    pub const SealedBox = salsa20.SealedBox;
  };

  /// Side-channels mitigations.
  pub const SideChannelsMitigations = enum {

    /// No additional side-channel mitigations are applied.
    /// This is the fastest mode.
    none,

    /// The `basic` mode protects against most practical attacks, provided that the
    /// application or implements proper defenses against brute-force attacks.
    /// It offers a good balance between performance and security.
    basic,

    /// The `medium` mode offers increased resilience against side-channel attacks,
    /// making most attacks unpractical even on shared/low latency environements.
    /// This is the default mode.
    medium,

    /// The `full` mode offers the highest level of protection against side-channel attacks.
    /// Note that this doesn't cover all possible attacks (especially power analysis or
    /// thread-local attacks such as cachebleed), and that the performance impact is significant.
    full,
  };

  /// Use `std.crypto.default_side_channels_mitigations` from `std.crypto`. Defined as `.medium`.
  pub const default_side_channels_mitigations = .medium;

  /// Sets a slice to zeroes.
  /// Prevents the store from being optimized out.
  pub fn secureZero(comptime T: type, s: []volatile T) void { unreachable; }
};
