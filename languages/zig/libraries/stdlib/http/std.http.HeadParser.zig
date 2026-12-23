const std = @import("std");

/// Finds the end of an HTTP head in a stream.
pub const HeadParser = struct {

  /// The `std.http.HeadParser.State` enum in `std.http.HeadParser`.
  pub const State = enum {

    /// Use `.start` when a `std.http.HeadParser.State` value is expected.
    start,

    /// Use `.seen_n` when a `std.http.HeadParser.State` value is expected.
    seen_n,

    /// Use `.seen_r` when a `std.http.HeadParser.State` value is expected.
    seen_r,

    /// Use `.seen_rn` when a `std.http.HeadParser.State` value is expected.
    seen_rn,

    /// Use `.seen_rnr` when a `std.http.HeadParser.State` value is expected.
    seen_rnr,

    /// Use `.finished` when a `std.http.HeadParser.State` value is expected.
    finished,
  };

  /// Returns the number of bytes consumed by headers. This is always less
  /// than or equal to `bytes.len`.
  ///
  /// If the amount returned is less than `bytes.len`, the parser is in a
  /// content state and the first byte of content is located at
  /// `bytes[result]`.
  pub fn feed(p: *HeadParser, bytes: []const u8) usize { unreachable; }
};
