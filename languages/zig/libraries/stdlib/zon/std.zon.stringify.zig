const std = @import("std");

/// ZON can be serialized with `serialize`.
///
/// The following functions are provided for serializing recursive types:
/// * `serializeMaxDepth`
/// * `serializeArbitraryDepth`
///
/// For additional control over serialization, see `Serializer`.
///
/// The following types and any types that contain them may not be serialized:
/// * `type`
/// * `void`, except as a union payload
/// * `noreturn`
/// * Error sets/error unions
/// * Untagged unions
/// * Non-exhaustive enums
/// * Many-pointers or C-pointers
/// * Opaque types, including `anyopaque`
/// * Async frame types, including `anyframe` and `anyframe->T`
/// * Functions
///
/// All other types are valid. Unsupported types will fail to serialize at compile time. Pointers
/// are followed.
pub const stringify = struct {

  /// The `std.zon.stringify.SerializeOptions` struct in `std.zon.stringify`.
  pub const SerializeOptions = struct {

    /// If false, whitespace is omitted. Otherwise whitespace is emitted in standard Zig style.
    whitespace: bool,

    /// Determines when to emit Unicode code point literals as opposed to integer literals.
    emit_codepoint_literals: Serializer.EmitCodepointLiterals,

    /// If true, slices of `u8`s, and pointers to arrays of `u8` are serialized as containers.
    /// Otherwise they are serialized as string literals.
    emit_strings_as_containers: bool,

    /// If false, struct fields are not written if they are equal to their default value. Comparison
    /// is done by `std.meta.eql`.
    emit_default_optional_fields: bool,

    /// If true, non-ASCII unicode characters are escaped.
    escape_non_ascii: bool,
  };

  /// Serialize the given value as ZON.
  ///
  /// It is asserted at comptime that `@TypeOf(val)` is not a recursive type.
  pub fn serialize(val: anytype, options: SerializeOptions, writer: *Writer) Writer.Error!void { unreachable; }

  /// Like `serialize`, but recursive types are allowed.
  ///
  /// Returns `error.ExceededMaxDepth` if `depth` is exceeded. Every nested value adds one to a
  /// value's depth.
  pub fn serializeMaxDepth(val: anytype, options: SerializeOptions, writer: *Writer, depth: usize) Serializer.DepthError!void { unreachable; }

  /// Like `serialize`, but recursive types are allowed.
  ///
  /// It is the caller's responsibility to ensure that `val` does not contain cycles.
  pub fn serializeArbitraryDepth(val: anytype, options: SerializeOptions, writer: *Writer) Serializer.Error!void { unreachable; }
};
