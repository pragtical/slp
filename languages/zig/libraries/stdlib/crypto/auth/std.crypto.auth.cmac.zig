const std = @import("std");

/// Access `std.crypto.auth.cmac` after `const std = @import("std");`.
pub const cmac = struct {

  /// CMAC with AES-128 - RFC 4493 https://www.rfc-editor.org/rfc/rfc4493
  pub const CmacAes128 = Cmac(crypto.core.aes.Aes128);

  /// NIST Special Publication 800-38B - The CMAC Mode for Authentication
  /// https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-38b.pdf
  pub fn Cmac(comptime BlockCipher: type) type { unreachable; }
};
