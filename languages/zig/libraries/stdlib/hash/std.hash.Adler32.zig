const std = @import("std");

/// https://tools.ietf.org/html/rfc1950#section-9
/// https://github.com/madler/zlib/blob/master/adler32.c
pub const Adler32 = struct {

  /// Call `std.hash.Adler32.permute(state: u32, input: []const u8)`. The result type is `u32`.
  pub fn permute(state: u32, input: []const u8) u32 { unreachable; }

  /// Call `std.hash.Adler32.update(a: *Adler32, input: []const u8)`. The result type is `void`.
  pub fn update(a: *Adler32, input: []const u8) void { unreachable; }

  /// Call `std.hash.Adler32.hash(input: []const u8)`. The result type is `u32`.
  pub fn hash(input: []const u8) u32 { unreachable; }
};
