const std = @import("std");

/// AES-CCM (Counter with CBC-MAC) authenticated encryption.
/// AES-CCM* extends CCM to support encryption-only mode (tag_len=0).
///
/// References:
/// - NIST SP 800-38C: https://csrc.nist.gov/publications/detail/sp/800-38c/final
/// - RFC 3610: https://datatracker.ietf.org/doc/html/rfc3610
pub const aes_ccm = struct {

  /// AES-128-CCM* with no authentication (encryption-only, 13-byte nonce).
  pub const Aes128Ccm0 = AesCcm(crypto.core.aes.Aes128, 0, 13);

  /// AES-128-CCM with 8-byte authentication tag and 13-byte nonce.
  pub const Aes128Ccm8 = AesCcm(crypto.core.aes.Aes128, 8, 13);

  /// AES-128-CCM with 16-byte authentication tag and 13-byte nonce.
  pub const Aes128Ccm16 = AesCcm(crypto.core.aes.Aes128, 16, 13);

  /// AES-256-CCM* with no authentication (encryption-only, 13-byte nonce).
  pub const Aes256Ccm0 = AesCcm(crypto.core.aes.Aes256, 0, 13);

  /// AES-256-CCM with 8-byte authentication tag and 13-byte nonce.
  pub const Aes256Ccm8 = AesCcm(crypto.core.aes.Aes256, 8, 13);

  /// AES-256-CCM with 16-byte authentication tag and 13-byte nonce.
  pub const Aes256Ccm16 = AesCcm(crypto.core.aes.Aes256, 16, 13);
};
