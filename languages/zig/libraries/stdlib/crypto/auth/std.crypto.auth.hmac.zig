const std = @import("std");

/// Access `std.crypto.auth.hmac` after `const std = @import("std");`.
pub const hmac = struct {

  /// Use `std.crypto.auth.hmac.HmacMd5` from `std.crypto.auth.hmac`. Defined as `Hmac(crypto.hash.Md5)`.
  pub const HmacMd5 = Hmac(crypto.hash.Md5);

  /// Use `std.crypto.auth.hmac.HmacSha1` from `std.crypto.auth.hmac`. Defined as `Hmac(crypto.hash.Sha1)`.
  pub const HmacSha1 = Hmac(crypto.hash.Sha1);

  /// The `std.crypto.auth.hmac.sha2` struct in `std.crypto.auth.hmac`.
  pub const sha2 = struct {

    /// Use `std.crypto.auth.hmac.sha2.HmacSha224` from `std.crypto.auth.hmac.sha2`. Defined as `Hmac(crypto.hash.sha2.Sha224)`.
    pub const HmacSha224 = Hmac(crypto.hash.sha2.Sha224);

    /// Use `std.crypto.auth.hmac.sha2.HmacSha256` from `std.crypto.auth.hmac.sha2`. Defined as `Hmac(crypto.hash.sha2.Sha256)`.
    pub const HmacSha256 = Hmac(crypto.hash.sha2.Sha256);

    /// Use `std.crypto.auth.hmac.sha2.HmacSha384` from `std.crypto.auth.hmac.sha2`. Defined as `Hmac(crypto.hash.sha2.Sha384)`.
    pub const HmacSha384 = Hmac(crypto.hash.sha2.Sha384);

    /// Use `std.crypto.auth.hmac.sha2.HmacSha512` from `std.crypto.auth.hmac.sha2`. Defined as `Hmac(crypto.hash.sha2.Sha512)`.
    pub const HmacSha512 = Hmac(crypto.hash.sha2.Sha512);
  };

  /// Call `std.crypto.auth.hmac.Hmac(comptime Hash: type)`. The result type is `type`.
  pub fn Hmac(comptime Hash: type) type { unreachable; }
};
