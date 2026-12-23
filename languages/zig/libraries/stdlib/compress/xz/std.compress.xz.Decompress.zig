const std = @import("std");

/// Access `std.compress.xz.Decompress` after `const std = @import("std");`.
pub const Decompress = struct {

  /// Use `std.compress.xz.Decompress.Error` from `std.compress.xz.Decompress`. See `Decompress.zig` for the target-specific definition.
  pub const Error = undefined;

  /// The `std.compress.xz.Decompress.Check` enum in `std.compress.xz.Decompress`.
  pub const Check = enum {

    /// Use `.none` when a `std.compress.xz.Decompress.Check` value is expected.
    none,

    /// Use `.crc32` when a `std.compress.xz.Decompress.Check` value is expected.
    crc32,

    /// Use `.crc64` when a `std.compress.xz.Decompress.Check` value is expected.
    crc64,

    /// Use `.sha256` when a `std.compress.xz.Decompress.Check` value is expected.
    sha256,
  };

  /// The `std.compress.xz.Decompress.StreamFlags` struct in `std.compress.xz.Decompress`.
  pub const StreamFlags = struct {

    /// Field of `std.compress.xz.Decompress.StreamFlags` with type `u8`. Defaults to `0`.
    null: u8,

    /// Field of `std.compress.xz.Decompress.StreamFlags` with type `Check`.
    check: Check,

    /// Field of `std.compress.xz.Decompress.StreamFlags` with type `u4`. Defaults to `0`.
    reserved: u4,
  };

  /// Use `std.compress.xz.Decompress.InitError` from `std.compress.xz.Decompress`. See `Decompress.zig` for the target-specific definition.
  pub const InitError = undefined;

  /// XZ uses a series of LZMA2 blocks which each specify a dictionary size
  /// anywhere from 4K to 4G. Thus, this API dynamically allocates the dictionary
  /// as-needed.
  pub fn init(input: *Reader, gpa: Allocator, buffer: []u8) !Decompress { unreachable; }

  /// Reclaim ownership of the buffer passed to `init`.
  pub fn takeBuffer(d: *Decompress) []u8 { unreachable; }

  /// Call `std.compress.xz.Decompress.deinit(d: *Decompress)`. The result type is `void`.
  pub fn deinit(d: *Decompress) void { unreachable; }
};
