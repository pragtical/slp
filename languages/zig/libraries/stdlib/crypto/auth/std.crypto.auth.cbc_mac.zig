const std = @import("std");

/// Access `std.crypto.auth.cbc_mac` after `const std = @import("std");`.
pub const cbc_mac = struct {

  /// CBC-MAC with AES-128 - FIPS 113 https://csrc.nist.gov/publications/detail/fips/113/archive/1985-05-30
  pub const CbcMacAes128 = CbcMac(crypto.core.aes.Aes128);

  /// FIPS 113 (1985): Computer Data Authentication
  /// https://csrc.nist.gov/publications/detail/fips/113/archive/1985-05-30
  ///
  /// WARNING: CBC-MAC is insecure for variable-length messages without additional
  /// protection. Only use when required by protocols like CCM that mitigate this.
  pub fn CbcMac(comptime BlockCipher: type) type { unreachable; }
};
