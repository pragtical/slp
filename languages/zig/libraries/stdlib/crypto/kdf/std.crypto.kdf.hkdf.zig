const std = @import("std");

/// Access `std.crypto.kdf.hkdf` after `const std = @import("std");`.
pub const hkdf = struct {

  /// HKDF-SHA256
  pub const HkdfSha256 = Hkdf(hmac.sha2.HmacSha256);

  /// HKDF-SHA512
  pub const HkdfSha512 = Hkdf(hmac.sha2.HmacSha512);

  /// The Hkdf construction takes some source of initial keying material and
  /// derives one or more uniform keys from it.
  pub fn Hkdf(comptime Hmac: type) type { unreachable; }
};
