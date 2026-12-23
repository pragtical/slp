const std = @import("std");

/// A buffered DER encoder.
///
/// Prefers calling container's `fn encodeDer(self: @This(), encoder: *der.Encoder)`.
/// That function should encode values, lengths, then tags.
pub const Encoder = struct {

  /// Call `std.crypto.codecs.asn1.der.Encoder.init(allocator: std.mem.Allocator)`. The result type is `Encoder`.
  pub fn init(allocator: std.mem.Allocator) Encoder { unreachable; }

  /// Call `std.crypto.codecs.asn1.der.Encoder.deinit(self: *Encoder)`. The result type is `void`.
  pub fn deinit(self: *Encoder) void { unreachable; }

  /// Encode any value.
  pub fn any(self: *Encoder, val: anytype) !void { unreachable; }

  /// Encode a tag.
  pub fn tag(self: *Encoder, tag_: Tag) !void { unreachable; }

  /// Encode a length.
  pub fn length(self: *Encoder, len: usize) !void { unreachable; }

  /// Encode a tag and length-prefixed bytes.
  pub fn tagBytes(self: *Encoder, tag_: Tag, bytes: []const u8) !void { unreachable; }

  /// Write raw bytes. The encoder builds its output back-to-front, so chained
  /// calls should be made in reverse of the desired on-wire order.
  pub fn prependBytes(self: *Encoder, bytes: []const u8) !void { unreachable; }
};
