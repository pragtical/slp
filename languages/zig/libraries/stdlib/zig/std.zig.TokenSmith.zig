const std = @import("std");

/// Generates a list of tokens and a valid corresponding source.
/// Smithed intertoken content is a non-goal of this.
pub const TokenSmith = struct {

  /// Call `std.zig.TokenSmith.gen(smith: *Smith)`. The result type is `TokenSmith`.
  pub fn gen(smith: *Smith) TokenSmith { unreachable; }

  /// Call `std.zig.TokenSmith.source(t: *TokenSmith)`. The result type is `[:0]u8`.
  pub fn source(t: *TokenSmith) [:0]u8 { unreachable; }

  /// The Slice is not backed by a MultiArrayList, so calling deinit or toMultiArrayList is illegal.
  pub fn list(t: *TokenSmith) TokenList.Slice { unreachable; }
};
