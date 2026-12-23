const std = @import("std");

/// gzip and zlib are here.
pub const flate = struct {

  /// When compressing and decompressing, the provided buffer is used as the
  /// history window, so it must be at least this size.
  pub const max_window_len = history_len * 2;

  /// Use `std.compress.flate.history_len` from `std.compress.flate`. Defined as `32768`.
  pub const history_len = 32768;

  /// Container of the deflate bit stream body. Container adds header before
  /// deflate bit stream and footer after. It can bi gzip, zlib or raw (no header,
  /// no footer, raw bit stream).
  ///
  /// Zlib format is defined in rfc 1950. Header has 2 bytes and footer 4 bytes
  /// addler 32 checksum.
  ///
  /// Gzip format is defined in rfc 1952. Header has 10+ bytes and footer 4 bytes
  /// crc32 checksum and 4 bytes of uncompressed data length.
  ///
  /// rfc 1950: https://datatracker.ietf.org/doc/html/rfc1950#page-4
  /// rfc 1952: https://datatracker.ietf.org/doc/html/rfc1952#page-5
  pub const Container = enum {

    /// Call `std.compress.flate.Container.size(w: Container)`. The result type is `usize`.
    pub fn size(w: Container) usize { unreachable; }

    /// Call `std.compress.flate.Container.headerSize(w: Container)`. The result type is `usize`.
    pub fn headerSize(w: Container) usize { unreachable; }

    /// Call `std.compress.flate.Container.footerSize(w: Container)`. The result type is `usize`.
    pub fn footerSize(w: Container) usize { unreachable; }

    /// Use `std.compress.flate.Container.list` from `std.compress.flate.Container`. Defined as `[_]Container{ .raw, .gzip, .zlib }`.
    pub const list = [_]Container{ .raw, .gzip, .zlib };

    /// Use `std.compress.flate.Container.Error` from `std.compress.flate.Container`. See `flate.zig` for the target-specific definition.
    pub const Error = undefined;

    /// Call `std.compress.flate.Container.header(container: Container)`. The result type is `[]const u8`.
    pub fn header(container: Container) []const u8 { unreachable; }

    /// The `std.compress.flate.Container.Hasher` union in `std.compress.flate.Container`.
    pub const Hasher = union {

      /// Use `.raw` when a `std.compress.flate.Container.Hasher` value is expected.
      raw,

      /// Use `.zlib` when a `std.compress.flate.Container.Hasher` value is expected.
      zlib,

      /// Call `std.compress.flate.Container.Hasher.init(containter: Container)`. The result type is `Hasher`.
      pub fn init(containter: Container) Hasher { unreachable; }

      /// Call `std.compress.flate.Container.Hasher.container(h: Hasher)`. The result type is `Container`.
      pub fn container(h: Hasher) Container { unreachable; }

      /// Call `std.compress.flate.Container.Hasher.update(h: *Hasher, buf: []const u8)`. The result type is `void`.
      pub fn update(h: *Hasher, buf: []const u8) void { unreachable; }

      /// Call `std.compress.flate.Container.Hasher.writeFooter(hasher: *Hasher, writer: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
      pub fn writeFooter(hasher: *Hasher, writer: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
    };

    /// The `std.compress.flate.Container.Metadata` union in `std.compress.flate.Container`.
    pub const Metadata = union {

      /// Use `.raw` when a `std.compress.flate.Container.Metadata` value is expected.
      raw,

      /// Call `std.compress.flate.Container.Metadata.init(containter: Container)`. The result type is `Metadata`.
      pub fn init(containter: Container) Metadata { unreachable; }

      /// Call `std.compress.flate.Container.Metadata.container(m: Metadata)`. The result type is `Container`.
      pub fn container(m: Metadata) Container { unreachable; }
    };
  };
};
