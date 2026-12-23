const std = @import("std");

/// ASN.1 types for public consumption.
pub const asn1 = struct {

  /// Use `std.crypto.codecs.asn1.Index` from `std.crypto.codecs.asn1`. Defined as `u32`.
  pub const Index = u32;

  /// The `std.crypto.codecs.asn1.Tag` struct in `std.crypto.codecs.asn1`.
  pub const Tag = struct {

    /// Field of `std.crypto.codecs.asn1.Tag` with type `Number`.
    number: Number,

    /// Whether this ASN.1 type contains other ASN.1 types.
    constructed: bool,

    /// Field of `std.crypto.codecs.asn1.Tag` with type `Class`.
    class: Class,

    /// These values apply to class == .universal.
    pub const Number = enum {

      /// Use `.boolean` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      boolean,

      /// Use `.integer` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      integer,

      /// Use `.bitstring` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      bitstring,

      /// Use `.octetstring` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      octetstring,

      /// Use `.null` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      null,

      /// Use `.oid` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      oid,

      /// Use `.object_descriptor` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      object_descriptor,

      /// Use `.real` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      real,

      /// Use `.enumerated` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      enumerated,

      /// Use `.embedded` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      embedded,

      /// Use `.string_utf8` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_utf8,

      /// Use `.oid_relative` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      oid_relative,

      /// Use `.time` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      time,

      /// Use `.sequence` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      sequence,

      /// Elements may appear in any order.
      set,

      /// Use `.string_numeric` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_numeric,

      /// Use `.string_printable` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_printable,

      /// Use `.string_teletex` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_teletex,

      /// Use `.string_videotex` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_videotex,

      /// Use `.string_ia5` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_ia5,

      /// Use `.utc_time` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      utc_time,

      /// Use `.generalized_time` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      generalized_time,

      /// Use `.string_graphic` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_graphic,

      /// Use `.string_visible` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_visible,

      /// Use `.string_general` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_general,

      /// Use `.string_universal` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_universal,

      /// Use `.string_char` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_char,

      /// Use `.string_bmp` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      string_bmp,

      /// Use `.date` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      date,

      /// Use `.time_of_day` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      time_of_day,

      /// Use `.date_time` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      date_time,

      /// Use `.duration` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      duration,

      /// IRI = Internationalized Resource Identifier
      oid_iri,

      /// Use `.oid_iri_relative` when a `std.crypto.codecs.asn1.Tag.Number` value is expected.
      oid_iri_relative,
    };

    /// The `std.crypto.codecs.asn1.Tag.Class` enum in `std.crypto.codecs.asn1.Tag`.
    pub const Class = enum {

      /// Use `.universal` when a `std.crypto.codecs.asn1.Tag.Class` value is expected.
      universal,

      /// Use `.application` when a `std.crypto.codecs.asn1.Tag.Class` value is expected.
      application,

      /// Use `.context_specific` when a `std.crypto.codecs.asn1.Tag.Class` value is expected.
      context_specific,

      /// Use `.private` when a `std.crypto.codecs.asn1.Tag.Class` value is expected.
      private,
    };

    /// Call `std.crypto.codecs.asn1.Tag.init(number: Tag.Number, constructed: bool, class: Tag.Class)`. The result type is `Tag`.
    pub fn init(number: Tag.Number, constructed: bool, class: Tag.Class) Tag { unreachable; }

    /// Call `std.crypto.codecs.asn1.Tag.universal(number: Tag.Number, constructed: bool)`. The result type is `Tag`.
    pub fn universal(number: Tag.Number, constructed: bool) Tag { unreachable; }

    /// Call `std.crypto.codecs.asn1.Tag.decode(reader: *std.Io.Reader)`. The result type is `!Tag`.
    pub fn decode(reader: *std.Io.Reader) !Tag { unreachable; }

    /// Call `std.crypto.codecs.asn1.Tag.encodeToSlice(self: Tag, buf: *[max_encoded_len]u8)`. The result type is `[]const u8`.
    pub fn encodeToSlice(self: Tag, buf: *[max_encoded_len]u8) []const u8 { unreachable; }

    /// Call `std.crypto.codecs.asn1.Tag.encode(self: Tag, writer: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
    pub fn encode(self: Tag, writer: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }

    /// Use `std.crypto.codecs.asn1.Tag.max_encoded_len` from `std.crypto.codecs.asn1.Tag`. See `asn1.zig` for the target-specific definition.
    pub const max_encoded_len = undefined;

    /// Call `std.crypto.codecs.asn1.Tag.toExpected(self: Tag)`. The result type is `ExpectedTag`.
    pub fn toExpected(self: Tag) ExpectedTag { unreachable; }

    /// Call `std.crypto.codecs.asn1.Tag.fromZig(comptime T: type)`. The result type is `Tag`.
    pub fn fromZig(comptime T: type) Tag { unreachable; }
  };

  /// A decoded view.
  pub const Element = struct {

    /// Field of `std.crypto.codecs.asn1.Element` with type `Tag`.
    tag: Tag,

    /// Field of `std.crypto.codecs.asn1.Element` with type `Slice`.
    slice: Slice,

    /// The `std.crypto.codecs.asn1.Element.Slice` struct in `std.crypto.codecs.asn1.Element`.
    pub const Slice = struct {

      /// Field of `std.crypto.codecs.asn1.Element.Slice` with type `Index`.
      start: Index,

      /// Field of `std.crypto.codecs.asn1.Element.Slice` with type `Index`.
      end: Index,

      /// Call `std.crypto.codecs.asn1.Element.Slice.len(self: Slice)`. The result type is `Index`.
      pub fn len(self: Slice) Index { unreachable; }

      /// Call `std.crypto.codecs.asn1.Element.Slice.view(self: Slice, bytes: []const u8)`. The result type is `[]const u8`.
      pub fn view(self: Slice, bytes: []const u8) []const u8 { unreachable; }
    };

    /// Use `std.crypto.codecs.asn1.Element.DecodeError` from `std.crypto.codecs.asn1.Element`. Defined as `error{ EndOfStream, InvalidEncoding }`.
    pub const DecodeError = error{ EndOfStream, InvalidEncoding };

    /// Safely decode a DER/BER/CER element at `index`:
    /// - Ensures length uses shortest form
    /// - Ensures length is within `bytes`
    /// - Ensures length is less than `std.math.maxInt(Index)`
    pub fn decode(bytes: []const u8, index: Index) DecodeError!Element { unreachable; }
  };

  /// For decoding.
  pub const ExpectedTag = struct {

    /// Field of `std.crypto.codecs.asn1.ExpectedTag` with type `?Tag.Number`. Defaults to `null`.
    number: ?Tag.Number,

    /// Field of `std.crypto.codecs.asn1.ExpectedTag` with type `?bool`. Defaults to `null`.
    constructed: ?bool,

    /// Field of `std.crypto.codecs.asn1.ExpectedTag` with type `?Tag.Class`. Defaults to `null`.
    class: ?Tag.Class,

    /// Call `std.crypto.codecs.asn1.ExpectedTag.init(number: ?Tag.Number, constructed: ?bool, class: ?Tag.Class)`. The result type is `ExpectedTag`.
    pub fn init(number: ?Tag.Number, constructed: ?bool, class: ?Tag.Class) ExpectedTag { unreachable; }

    /// Call `std.crypto.codecs.asn1.ExpectedTag.primitive(number: ?Tag.Number)`. The result type is `ExpectedTag`.
    pub fn primitive(number: ?Tag.Number) ExpectedTag { unreachable; }

    /// Call `std.crypto.codecs.asn1.ExpectedTag.match(self: ExpectedTag, tag: Tag)`. The result type is `bool`.
    pub fn match(self: ExpectedTag, tag: Tag) bool { unreachable; }
  };

  /// The `std.crypto.codecs.asn1.FieldTag` struct in `std.crypto.codecs.asn1`.
  pub const FieldTag = struct {

    /// Field of `std.crypto.codecs.asn1.FieldTag` with type `std.meta.Tag(Tag.Number)`.
    number: std.meta.Tag(Tag.Number),

    /// Field of `std.crypto.codecs.asn1.FieldTag` with type `Tag.Class`.
    class: Tag.Class,

    /// Field of `std.crypto.codecs.asn1.FieldTag` with type `bool`. Defaults to `true`.
    explicit: bool,

    /// Call `std.crypto.codecs.asn1.FieldTag.initExplicit(number: std.meta.Tag(Tag.Number), class: Tag.Class)`. The result type is `FieldTag`.
    pub fn initExplicit(number: std.meta.Tag(Tag.Number), class: Tag.Class) FieldTag { unreachable; }

    /// Call `std.crypto.codecs.asn1.FieldTag.initImplicit(number: std.meta.Tag(Tag.Number), class: Tag.Class)`. The result type is `FieldTag`.
    pub fn initImplicit(number: std.meta.Tag(Tag.Number), class: Tag.Class) FieldTag { unreachable; }

    /// Call `std.crypto.codecs.asn1.FieldTag.fromContainer(comptime Container: type, comptime field_name: []const u8)`. The result type is `?FieldTag`.
    pub fn fromContainer(comptime Container: type, comptime field_name: []const u8) ?FieldTag { unreachable; }

    /// Call `std.crypto.codecs.asn1.FieldTag.toTag(self: FieldTag)`. The result type is `Tag`.
    pub fn toTag(self: FieldTag) Tag { unreachable; }
  };

  /// The `std.crypto.codecs.asn1.BitString` struct in `std.crypto.codecs.asn1`.
  pub const BitString = struct {

    /// Number of bits in rightmost byte that are unused.
    right_padding: u3,

    /// Field of `std.crypto.codecs.asn1.BitString` with type `[]const u8`.
    bytes: []const u8,

    /// Call `std.crypto.codecs.asn1.BitString.bitLen(self: BitString)`. The result type is `usize`.
    pub fn bitLen(self: BitString) usize { unreachable; }

    /// Call `std.crypto.codecs.asn1.BitString.decodeDer(decoder: *der.Decoder)`. The result type is `!BitString`.
    pub fn decodeDer(decoder: *der.Decoder) !BitString { unreachable; }

    /// Call `std.crypto.codecs.asn1.BitString.encodeDer(self: BitString, encoder: *der.Encoder)`. The result type is `!void`.
    pub fn encodeDer(self: BitString, encoder: *der.Encoder) !void { unreachable; }
  };

  /// Call `std.crypto.codecs.asn1.Opaque(comptime tag: Tag)`. The result type is `type`.
  pub fn Opaque(comptime tag: Tag) type { unreachable; }

  /// Use sparingly.
  pub const Any = struct {

    /// Field of `std.crypto.codecs.asn1.Any` with type `Tag`.
    tag: Tag,

    /// Field of `std.crypto.codecs.asn1.Any` with type `[]const u8`.
    bytes: []const u8,

    /// Call `std.crypto.codecs.asn1.Any.decodeDer(decoder: *der.Decoder)`. The result type is `!@This()`.
    pub fn decodeDer(decoder: *der.Decoder) !@This() { unreachable; }

    /// Call `std.crypto.codecs.asn1.Any.encodeDer(self: @This(), encoder: *der.Encoder)`. The result type is `!void`.
    pub fn encodeDer(self: @This(), encoder: *der.Encoder) !void { unreachable; }
  };
};
