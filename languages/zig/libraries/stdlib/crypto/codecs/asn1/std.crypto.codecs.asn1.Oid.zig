const std = @import("std");

/// Globally unique hierarchical identifier made of a sequence of integers.
///
/// Commonly used to identify standards, algorithms, certificate extensions,
/// organizations, or policy documents.
pub const Oid = struct {

  /// Use `std.crypto.codecs.asn1.Oid.InitError` from `std.crypto.codecs.asn1.Oid`. Defined as `std.fmt.ParseIntError || error{MissingPrefix} || std.Io.Writer.Error`.
  pub const InitError = std.fmt.ParseIntError || error{MissingPrefix} || std.Io.Writer.Error;

  /// Call `std.crypto.codecs.asn1.Oid.fromDot(dot_notation: []const u8, out: []u8)`. The result type is `InitError!Oid`.
  pub fn fromDot(dot_notation: []const u8, out: []u8) InitError!Oid { unreachable; }

  /// Call `std.crypto.codecs.asn1.Oid.toDot(self: Oid, writer: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
  pub fn toDot(self: Oid, writer: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }

  /// Use `std.crypto.codecs.asn1.Oid.asn1_tag` from `std.crypto.codecs.asn1.Oid`. Defined as `asn1.Tag.init(.oid, false, .universal)`.
  pub const asn1_tag = asn1.Tag.init(.oid, false, .universal);

  /// Call `std.crypto.codecs.asn1.Oid.decodeDer(decoder: *der.Decoder)`. The result type is `!Oid`.
  pub fn decodeDer(decoder: *der.Decoder) !Oid { unreachable; }

  /// Call `std.crypto.codecs.asn1.Oid.encodeDer(self: Oid, encoder: *der.Encoder)`. The result type is `!void`.
  pub fn encodeDer(self: Oid, encoder: *der.Encoder) !void { unreachable; }

  /// Call `std.crypto.codecs.asn1.Oid.fromDotComptime(comptime dot_notation: []const u8)`. The result type is `Oid`.
  pub fn fromDotComptime(comptime dot_notation: []const u8) Oid { unreachable; }

  /// Maps of:
  /// - Oid -> enum
  /// - Enum -> oid
  pub fn StaticMap(comptime Enum: type) type { unreachable; }
};
