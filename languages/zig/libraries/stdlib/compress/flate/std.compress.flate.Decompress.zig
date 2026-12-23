const std = @import("std");

/// Inflate is the decoding process that consumes a Deflate bitstream and
/// produces the original full-size data.
pub const Decompress = struct {

  /// Use `std.compress.flate.Decompress.Error` from `std.compress.flate.Decompress`. See `Decompress.zig` for the target-specific definition.
  pub const Error = undefined;

  /// `input` buffer is asserted to be at least 10 bytes, or EOF before then.
  ///
  /// If `buffer` is provided then asserted to have `flate.max_window_len`
  /// capacity.
  pub fn init(input: *Reader, container: Container, buffer: []u8) Decompress { unreachable; }

  /// The `std.compress.flate.Decompress.Symbol` struct in `std.compress.flate.Decompress`.
  pub const Symbol = struct {

    /// Field of `std.compress.flate.Decompress.Symbol` with type `u12`. Defaults to `0`.
    value: u12,
  };

  /// Use `std.compress.flate.Decompress.LiteralDecoder` from `std.compress.flate.Decompress`. Defined as `HuffmanDecoder(286, 15, 9)`.
  pub const LiteralDecoder = HuffmanDecoder(286, 15, 9);

  /// Use `std.compress.flate.Decompress.DistanceDecoder` from `std.compress.flate.Decompress`. Defined as `HuffmanDecoder(30, 15, 9)`.
  pub const DistanceDecoder = HuffmanDecoder(30, 15, 9);

  /// Use `std.compress.flate.Decompress.CodegenDecoder` from `std.compress.flate.Decompress`. Defined as `HuffmanDecoder(19, 7, 7)`.
  pub const CodegenDecoder = HuffmanDecoder(19, 7, 7);
};
