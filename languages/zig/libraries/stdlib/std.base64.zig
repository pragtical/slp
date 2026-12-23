const std = @import("std");

/// Base64 encoding/decoding as specified by
/// [RFC 4648](https://datatracker.ietf.org/doc/html/rfc4648).
pub const base64 = struct {

  /// Use `std.base64.Error` from `std.base64`. See `base64.zig` for the target-specific definition.
  pub const Error = undefined;

  /// Base64 codecs
  pub const Codecs = struct {

    /// Field of `std.base64.Codecs` with type `[64]u8`.
    alphabet_chars: [64]u8,

    /// Field of `std.base64.Codecs` with type `?u8`.
    pad_char: ?u8,

    /// Field of `std.base64.Codecs` with type `decoderWithIgnoreProto`.
    decoderWithIgnore: decoderWithIgnoreProto,

    /// Field of `std.base64.Codecs` with type `Base64Encoder`.
    Encoder: Base64Encoder,

    /// Field of `std.base64.Codecs` with type `Base64Decoder`.
    Decoder: Base64Decoder,
  };

  /// The Base64 alphabet defined in
  /// [RFC 4648 section 4](https://datatracker.ietf.org/doc/html/rfc4648#section-4).
  pub const standard_alphabet_chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".*;

  /// Standard Base64 codecs, with padding, as defined in
  /// [RFC 4648 section 4](https://datatracker.ietf.org/doc/html/rfc4648#section-4).
  pub const standard = undefined;

  /// Standard Base64 codecs, without padding, as defined in
  /// [RFC 4648 section 3.2](https://datatracker.ietf.org/doc/html/rfc4648#section-3.2).
  pub const standard_no_pad = undefined;

  /// The URL-safe Base64 alphabet defined in
  /// [RFC 4648 section 5](https://datatracker.ietf.org/doc/html/rfc4648#section-5).
  pub const url_safe_alphabet_chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_".*;

  /// URL-safe Base64 codecs, with padding, as defined in
  /// [RFC 4648 section 5](https://datatracker.ietf.org/doc/html/rfc4648#section-5).
  pub const url_safe = undefined;

  /// URL-safe Base64 codecs, without padding, as defined in
  /// [RFC 4648 section 3.2](https://datatracker.ietf.org/doc/html/rfc4648#section-3.2).
  pub const url_safe_no_pad = undefined;

  /// The `std.base64.Base64Encoder` struct in `std.base64`.
  pub const Base64Encoder = struct {

    /// Field of `std.base64.Base64Encoder` with type `[64]u8`.
    alphabet_chars: [64]u8,

    /// Field of `std.base64.Base64Encoder` with type `?u8`.
    pad_char: ?u8,

    /// A bunch of assertions, then simply pass the data right through.
    pub fn init(alphabet_chars: [64]u8, pad_char: ?u8) Base64Encoder { unreachable; }

    /// Compute the encoded length
    pub fn calcSize(encoder: *const Base64Encoder, source_len: usize) usize { unreachable; }

    /// Call `std.base64.Base64Encoder.encodeWriter(encoder: *const Base64Encoder, dest: *std.Io.Writer, source: []const u8)`. The result type is `!void`.
    pub fn encodeWriter(encoder: *const Base64Encoder, dest: *std.Io.Writer, source: []const u8) !void { unreachable; }

    /// dest.len must at least be what you get from ::calcSize.
    pub fn encode(encoder: *const Base64Encoder, dest: []u8, source: []const u8) []const u8 { unreachable; }
  };

  /// The `std.base64.Base64Decoder` struct in `std.base64`.
  pub const Base64Decoder = struct {

    /// e.g. 'A' => 0.
    /// `invalid_char` for any value not in the 64 alphabet chars.
    char_to_index: [256]u8,

    /// Field of `std.base64.Base64Decoder` with type `[4][256]u32`.
    fast_char_to_index: [4][256]u32,

    /// Field of `std.base64.Base64Decoder` with type `?u8`.
    pad_char: ?u8,

    /// Call `std.base64.Base64Decoder.init(alphabet_chars: [64]u8, pad_char: ?u8)`. The result type is `Base64Decoder`.
    pub fn init(alphabet_chars: [64]u8, pad_char: ?u8) Base64Decoder { unreachable; }

    /// Return the maximum possible decoded size for a given input length - The actual length may be less if the input includes padding.
    /// `InvalidPadding` is returned if the input length is not valid.
    pub fn calcSizeUpperBound(decoder: *const Base64Decoder, source_len: usize) Error!usize { unreachable; }

    /// Return the exact decoded size for a slice.
    /// `InvalidPadding` is returned if the input length is not valid.
    pub fn calcSizeForSlice(decoder: *const Base64Decoder, source: []const u8) Error!usize { unreachable; }

    /// dest.len must be what you get from ::calcSize.
    /// Invalid characters result in `error.InvalidCharacter`.
    /// Invalid padding results in `error.InvalidPadding`.
    pub fn decode(decoder: *const Base64Decoder, dest: []u8, source: []const u8) Error!void { unreachable; }
  };

  /// The `std.base64.Base64DecoderWithIgnore` struct in `std.base64`.
  pub const Base64DecoderWithIgnore = struct {

    /// Field of `std.base64.Base64DecoderWithIgnore` with type `Base64Decoder`.
    decoder: Base64Decoder,

    /// Field of `std.base64.Base64DecoderWithIgnore` with type `[256]bool`.
    char_is_ignored: [256]bool,

    /// Call `std.base64.Base64DecoderWithIgnore.init(alphabet_chars: [64]u8, pad_char: ?u8, ignore_chars: []const u8)`. The result type is `Base64DecoderWithIgnore`.
    pub fn init(alphabet_chars: [64]u8, pad_char: ?u8, ignore_chars: []const u8) Base64DecoderWithIgnore { unreachable; }

    /// Return the maximum possible decoded size for a given input length - The actual length may be
    /// less if the input includes padding or ignored characters.
    pub fn calcSizeUpperBound(decoder_with_ignore: *const Base64DecoderWithIgnore, source_len: usize) usize { unreachable; }

    /// Invalid characters that are not ignored result in error.InvalidCharacter.
    /// Invalid padding results in error.InvalidPadding.
    /// Decoding more data than can fit in dest results in error.NoSpaceLeft. See also ::calcSizeUpperBound.
    /// Returns the number of bytes written to dest.
    pub fn decode(decoder_with_ignore: *const Base64DecoderWithIgnore, dest: []u8, source: []const u8) Error!usize { unreachable; }
  };
};
