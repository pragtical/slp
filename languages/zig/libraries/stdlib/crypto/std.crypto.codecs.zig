const std = @import("std");

/// Encoding and decoding
pub const codecs = struct {

  /// Use `std.crypto.codecs.base64` from `std.crypto.codecs`. Defined as `@import("codecs/base64_hex_ct.zig").base64`.
  pub const base64 = @import("codecs/base64_hex_ct.zig").base64;

  /// Use `std.crypto.codecs.hex` from `std.crypto.codecs`. Defined as `@import("codecs/base64_hex_ct.zig").hex`.
  pub const hex = @import("codecs/base64_hex_ct.zig").hex;
};
