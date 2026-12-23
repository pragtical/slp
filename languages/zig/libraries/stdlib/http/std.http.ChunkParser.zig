const std = @import("std");

/// Parser for transfer-encoding: chunked.
pub const ChunkParser = struct {

  /// Use `std.http.ChunkParser.init` from `std.http.ChunkParser`. See `ChunkParser.zig` for the target-specific definition.
  pub const init: ChunkParser = undefined;

  /// The `std.http.ChunkParser.State` enum in `std.http.ChunkParser`.
  pub const State = enum {

    /// Use `.head_size` when a `std.http.ChunkParser.State` value is expected.
    head_size,

    /// Use `.head_ext` when a `std.http.ChunkParser.State` value is expected.
    head_ext,

    /// Use `.head_r` when a `std.http.ChunkParser.State` value is expected.
    head_r,

    /// Use `.data` when a `std.http.ChunkParser.State` value is expected.
    data,

    /// Use `.data_suffix` when a `std.http.ChunkParser.State` value is expected.
    data_suffix,

    /// Use `.data_suffix_r` when a `std.http.ChunkParser.State` value is expected.
    data_suffix_r,

    /// Use `.invalid` when a `std.http.ChunkParser.State` value is expected.
    invalid,
  };

  /// Returns the number of bytes consumed by the chunk size. This is always
  /// less than or equal to `bytes.len`.
  ///
  /// After this function returns, `chunk_len` will contain the parsed chunk size
  /// in bytes when `state` is `data`. Alternately, `state` may become `invalid`,
  /// indicating a syntax error in the input stream.
  ///
  /// If the amount returned is less than `bytes.len`, the parser is in the
  /// `chunk_data` state and the first byte of the chunk is at `bytes[result]`.
  ///
  /// Asserts `state` is neither `data` nor `invalid`.
  pub fn feed(p: *ChunkParser, bytes: []const u8) usize { unreachable; }
};
