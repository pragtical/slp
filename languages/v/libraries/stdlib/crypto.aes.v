// Use `import crypto.aes` for aes support. The module provides `new_aes_gcm`, `new_cipher` and `AesGcm`.
module aes

  // The AES block size in bytes.
  pub const block_size

  // gcm_nonce_size is the size of the GCM nonce in bytes (only support 96-bit nonce variant).
  pub const gcm_nonce_size

  // gcm_tag_size is the size of the GCM authentication tag in bytes.
  pub const gcm_tag_size

  // block_size returns the block size of the checksum in bytes.
  pub fn (s AesCipher) block_size() int

  // decrypt decrypts the first block of data in `src` to `dst`.
  // NOTE: `dst` and `src` are both mutable for performance reasons.
  // NOTE: `dst` and `src` must both be pre-allocated to the correct length.
  // NOTE: `dst` and `src` may be the same (overlapping entirely).
  pub fn (s AesCipher) decrypt(mut dst []u8, src []u8)

  // encrypt encrypts the first block of data in `src` to `dst`.
  // NOTE: `dst` and `src` are both mutable for performance reasons.
  // NOTE: `dst` and `src` must both be pre-allocated to the correct length.
  // NOTE: `dst` and `src` may be the same (overlapping entirely).
  pub fn (s AesCipher) encrypt(mut dst []u8, src []u8)

  // free the resources taken by the AesCipher `c`
  pub fn (s AesCipher) free()

  // decrypt verifies and decrypts `ciphertext` (which must include the trailing
  // 16-byte tag) using `nonce` and additional authenticated data `ad`.
  pub fn (s AesGcm) decrypt(ciphertext []u8, nonce []u8, ad []u8) ![]u8

  // encrypt encrypts `plaintext` with the given 12-byte `nonce` and additional
  // authenticated data `ad`, returning ciphertext with the 16-byte tag appended.
  pub fn (s AesGcm) encrypt(plaintext []u8, nonce []u8, ad []u8) ![]u8

  // nonce_size returns the size of nonce (in bytes).
  pub fn (s AesGcm) nonce_size() int

  // overhead returns the maximum difference between the lengths of a plaintext and its ciphertext.
  pub fn (s AesGcm) overhead() int

  // new_aes_gcm builds AES-GCM state for a 16, 24 or 32-byte key.
  pub fn new_aes_gcm(key []u8) !&AesGcm

  // new_cipher creates and returns a new [[AesCipher](#AesCipher)].
  // The key argument should be the AES key,
  // either 16, 24, or 32 bytes to select
  // AES-128, AES-192, or AES-256.
  // It returns an error (instead of panicking) when the key size is invalid.
  pub fn new_cipher(key []u8) !cipher.Block

  // AesGcm holds the AES block cipher and the derived GHASH subkey for a key.
  pub struct AesGcm {
  }
