const std = @import("std");

/// Distinguised Encoding Rules as defined in X.690 and X.691.
///
/// Subset of Basic Encoding Rules (BER) which eliminates flexibility in
/// an effort to acheive normality. Used in PKI.
pub const der = struct {

  /// Call `std.crypto.codecs.asn1.der.decode(comptime T: type, encoded: []const u8)`. The result type is `!T`.
  pub fn decode(comptime T: type, encoded: []const u8) !T { unreachable; }

  /// Caller owns returned memory.
  pub fn encode(allocator: std.mem.Allocator, value: anytype) ![]u8 { unreachable; }
};
