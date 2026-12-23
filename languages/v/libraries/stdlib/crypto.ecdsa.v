// Use `import crypto.ecdsa` for ecdsa support. The module provides `HashConfig`, `Nid`, `generate_key` and `new_key_from_seed`.
module ecdsa

  // Upper bounds for stack/heap buffer sizing (ecp.h/ecdsa.h): the largest
  // possible uncompressed SEC1 point (1 tag byte + 2*66 for P-521) and the
  // largest possible DER Ecdsa-Sig-Value for any curve this module supports.
  pub const C

  // HashConfig is an enumeration of the possible options for key signing (verifying).
  pub enum HashConfig

  // Nid is an enumeration of the supported curves. Independent of
  // ecdsa_d_use_openssl.v's own Nid (only one of the two files is ever
  // compiled at once, so there's no conflict) -- this one carries no C.*
  // value binding, since mbedTLS's curve identifiers are a different integer
  // space (mbedtls_ecp_group_id) than OpenSSL's NIDs.
  pub enum Nid

  // bytes represent private key as bytes.
  pub fn (s PrivateKey) bytes() ![]u8

  // derive_shared_secret performs ECDH key agreement between this private key
  // and a peer's public key, returning the raw shared secret (the X-coordinate
  // of the resulting curve point only, per SEC1 — this is what OpenSSL's
  // EVP_PKEY_derive already returns for EC keys, and is exactly what TLS 1.3's
  // key schedule expects as ECDHE input; it is NOT the full uncompressed point).
  // Both keys must use the same curve.
  pub fn (s PrivateKey) derive_shared_secret(peer PublicKey) ![]u8

  // equal compares two private keys was equal. Delegates to the public
  // components' equality, matching OpenSSL's own EVP_PKEY_eq semantics of
  // comparing public (not raw private-scalar) material.
  pub fn (s PrivateKey) equal(other PrivateKey) bool

  // free clears out allocated memory for PrivateKey. Dont use PrivateKey after calling `.free()`
  //
  // Double-free behavior is backend-dependent: `-d use_openssl` aborts the
  // process on a true double-free (OpenSSL's EVP_PKEY_free); this default
  // mbedTLS backend's mbedtls_ecdsa_free is documented safe on an
  // already-freed/zeroed context (a silent no-op). Never rely on either --
  // call `.free()` exactly once.
  pub fn (s PrivateKey) free()

  // public_key gets the PublicKey from private key.
  pub fn (s PrivateKey) public_key() !PublicKey

  // sign performs signing the message with the options. By default options,
  // it will perform hashing before signing the message.
  //
  // `hash_config: .with_custom_hash` is NOT implemented for the default
  // mbedTLS backend: `mbedtls_ecdsa_write_signature`'s RFC 6979 deterministic-
  // nonce path (compiled in for this build) needs a real `mbedtls_md_type_t`
  // to seed its internal HMAC-DRBG, and `hash.Hash` (an arbitrary caller-
  // supplied hasher) carries no such identifier -- passing MBEDTLS_MD_NONE
  // through, which an earlier version of this file's own doc comments claimed
  // was harmless, is actually rejected outright by
  // mbedtls_md_info_from_type()/mbedtls_ecdsa_sign_det_restartable(). Verify()
  // has no equivalent problem (mbedtls_ecdsa_read_signature takes no md_alg
  // parameter at all), so only signing is restricted here. Build with
  // `-d use_openssl` if you need custom-hash signing today.
  pub fn (s PrivateKey) sign(message []u8, opt SignerOpts) ![]u8

  // bytes gets the public key as an uncompressed EC point -- identical to
  // PublicKey.uncompressed_bytes() (ecdsa_notd_use_openssl.v), which IS
  // implemented for this backend; delegates rather than duplicating the
  // mbedTLS call sequence.
  pub fn (s PublicKey) bytes() ![]u8

  // equal compares two public keys was equal.
  pub fn (s PublicKey) equal(other PublicKey) bool

  // free clears out allocated memory for PublicKey. Dont use PublicKey after calling `.free()`
  //
  // See PrivateKey.free()'s own doc comment for this backend's double-free
  // behavior (a silent no-op here, unlike `-d use_openssl`'s abort).
  pub fn (s PublicKey) free()

  // uncompressed_bytes returns the public key as an uncompressed EC point,
  // `0x04 || X || Y` (SEC1 §2.3.3) — the wire format TLS 1.3's key_share
  // extension uses for the secp256r1 (P-256) group (RFC 8446 §4.2.8.2).
  pub fn (s PublicKey) uncompressed_bytes() ![]u8

  // verify verifies a message with the signature are valid with public key provided .
  // You should provide it with the same SignerOpts used with the `.sign()` call.
  // or verify would fail (false).
  pub fn (s PublicKey) verify(message []u8, sig []u8, opt SignerOpts) !bool

  // PrivateKey.new creates a new key pair. By default, it would create a prime256v1 based key.
  // Dont forget to call `.free()` after finish with your key.
  pub fn PrivateKey.new(opt CurveOptions) !PrivateKey

  // PublicKey.from_uncompressed_bytes reconstructs a public key (no private
  // component) from an uncompressed EC point `0x04 || X || Y`, as received on
  // the wire in a TLS 1.3 key_share extension. `opt.nid` must match the curve
  // the peer actually used (v1 callers of net.quic only ever use `.prime256v1`
  // here, since X25519 is handled entirely by crypto.x25519 instead).
  pub fn PublicKey.from_uncompressed_bytes(bytes []u8, opt CurveOptions) !PublicKey

  // generate_key generates a new key pair. If opt was not provided, its default to prime256v1 curve.
  // If you want another curve, use `pubkey, pivkey := ecdsa.generate_key(nid: .secp384r1)!` instead.
  pub fn generate_key(opt CurveOptions) !(PublicKey, PrivateKey)

  // new_key_from_seed creates a new private key from the seed bytes. If opt was not provided,
  // its default to prime256v1 curve.
  //
  // Notes on the seed:
  //
  // You should make sure, the seed bytes come from a cryptographically secure random generator,
  // likes the `crypto.rand` or other trusted sources.
  // Internally, the seed size's would be checked to not exceed the key size of underlying curve,
  // ie, 32 bytes length for p-256 and secp256k1, 48 bytes length for p-384 and 66 bytes length for p-521.
  // Its recommended to use seed with bytes length matching with underlying curve key size.
  //
  // The seed is read as a big-endian integer and must be a valid private scalar
  // for the curve, i.e. in `[1, curve_order-1]` -- mbedTLS's mbedtls_ecp_read_key
  // enforces this and any other value is rejected with an error. This is
  // stricter than the `-d use_openssl` backend, which performs no such range
  // check; the two agree on every seed that `PrivateKey.bytes()` can produce
  // (always in range), so keys saved with one backend reload with the other.
  pub fn new_key_from_seed(seed []u8, opt CurveOptions) !PrivateKey

  // privkey_from_string loads a PrivateKey from valid PEM-formatted string in s.
  // Underlying wrapper support for old SECG and PKCS8 private key format, but this was not heavily tested.
  // This routine does not support for the PKCS8 EncryptedPrivateKeyInfo format.
  // See [ecdsa_seed_test.v](https://github.com/vlang/v/blob/master/vlib/crypto/ecdsa/example/ecdsa_seed_test.v) file
  // for example of usage.
  pub fn privkey_from_string(s string) !PrivateKey

  // pubkey_from_bytes loads ECDSA Public Key from bytes array.
  // The bytes of data should be a valid of ASN.1 DER serialized SubjectPublicKeyInfo structrue of RFC 5480.
  // Otherwise, its should an error.
  // Typically, you can load the bytes from pem formatted of ecdsa public key.
  //
  // Examples:
  // ```codeblock
  // import crypto.pem
  // import crypto.ecdsa
  //
  // const pubkey_sample = '-----BEGIN PUBLIC KEY-----
  // MHYwEAYHKoZIzj0CAQYFK4EEACIDYgAE+P3rhFkT1fXHYbY3CpcBdh6xTC74MQFx
  // cftNVD3zEPVzo//OalIVatY162ksg8uRWBdvFFuHZ9OMVXkbjwWwhcXP7qmI9rOS
  // LR3AGUldy+bBpV2nT306qCIwgUAMeOJP
  // -----END PUBLIC KEY-----'
  //
  // block, _ := pem.decode(pubkey_sample) or { panic('invalid PEM block') }
  // pubkey := ecdsa.pubkey_from_bytes(block.data)!
  // ```
  pub fn pubkey_from_bytes(bytes []u8) !PublicKey

  // pubkey_from_string loads a PublicKey from a PEM-formatted string.
  // Not implemented for the default mbedTLS backend -- see this file's own
  // module doc comment.
  pub fn pubkey_from_string(s string) !PublicKey
  // Represents c in `crypto.ecdsa`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }

  // CurveOptions represents configuration options to drive keypair generation.
  pub struct CurveOptions {
  pub:

    // by default, allow arbitrary size of seed bytes as key.
    // Set it to `true` when you need fixed size, using the curve key size.
    // Its main purposes is to support the `.new_key_from_seed` call.
    fixed_size bool

    // default to NIST P-256 curve
    nid Nid
  }

  // PrivateKey represents ECDSA private key. Actually its a key pair,
  // contains private key and public key parts.
  pub struct PrivateKey {
  }

  // PublicKey represents ECDSA public key for verifying message.
  pub struct PublicKey {
  }

  // SignerOpts represents configuration options to drive signing and verifying process.
  pub struct SignerOpts {
  pub:
    // Flag indicating allow custom hash for `SignerOpts`. Example initializer: `allow_custom_hash: true`.
    allow_custom_hash bool

    // make sense when HashConfig != with_recommended_hash
    allow_smaller_size bool

    // set to non-nil if allow_custom_hash was true
    custom_hash &hash.Hash

    // default to .with_recommended_hash
    hash_config HashConfig
  }
