const std = @import("std");

/// Inspect declarations and construct types at compile time. Use `@typeInfo` for direct access to the underlying metadata.
pub const meta = struct {

  /// Use `std.meta.TrailerFlags` from `std.meta`. Defined as `@import("meta/trailer_flags.zig").TrailerFlags`.
  pub const TrailerFlags = @import("meta/trailer_flags.zig").TrailerFlags;

  /// Returns the variant of an enum type corresponding to the provided tag name,
  /// or `null` if no such variant exists.
  pub fn stringToEnum(comptime T: type, tag_name: []const u8) ?T { unreachable; }

  /// Returns the alignment of type T.
  /// Note that if T is a pointer type the result is different than the one
  /// returned by @alignOf(T).
  /// If T is a pointer type the alignment of the type it points to is returned.
  pub fn alignment(comptime T: type) comptime_int { unreachable; }

  /// Given a parameterized type (array, vector, pointer, optional), returns the "child type".
  pub fn Child(comptime T: type) type { unreachable; }

  /// Given a "memory span" type (array, slice, vector, or pointer to such), returns the "element type".
  pub fn Elem(comptime T: type) type { unreachable; }

  /// Given a type which can have a sentinel e.g. `[:0]u8`, returns the sentinel value,
  /// or `null` if there is not one.
  /// Types which cannot possibly have a sentinel will be a compile error.
  /// Result is always comptime-known.
  pub fn sentinel(comptime T: type) ?Elem(T) { unreachable; }

  /// Given a "memory span" type, returns the same type except with the given sentinel value.
  pub fn Sentinel(comptime T: type, comptime sentinel_val: Elem(T)) type { unreachable; }

  /// Inspect the layout of a container type, such as automatic, packed or extern.
  pub fn containerLayout(comptime T: type) Type.ContainerLayout { unreachable; }

  /// Returns the list of declaration names of namespace types.
  ///
  /// This function is only useful when the callsite does not know statically
  /// which kind of container it is.
  pub fn declarations(comptime T: type) []const [:0]const u8 { unreachable; }

  /// To be removed after Zig 0.17.0 is tagged.
  pub const declarationInfo = @compileError("deprecated in favor of @hasDecl");

  /// To be removed after Zig 0.17.0 is tagged.
  pub const fields = @compileError("deprecated in favor of @typeInfo");

  /// Deprecated in favor of `@typeInfo`.
  ///
  /// To be removed after 0.17.0 is tagged.
  pub fn fieldInfo(comptime T: type, comptime field: FieldEnum(T)) switch (@typeInfo(T)) { unreachable; }

  /// Deprecated in favor of `@typeInfo`.
  ///
  /// To be removed after 0.17.0 is tagged.
  pub fn fieldNames(comptime T: type) []const [:0]const u8 { unreachable; }

  /// Deprecated in favor of `@typeInfo`.
  ///
  /// To be removed after 0.17.0 is tagged.
  pub fn fieldTypes(comptime T: type) []const type { unreachable; }

  /// Given an enum or error set type, returns a pointer to an array containing all tags for that
  /// enum or error set.
  pub fn tags(comptime T: type) *const [fieldNames(T).len]T { unreachable; }

  /// Returns an enum with a variant named after each field of `T`.
  pub fn FieldEnum(comptime T: type) type { unreachable; }

  /// Construct an enum whose field names correspond to the declarations of the given type.
  pub fn DeclEnum(comptime T: type) type { unreachable; }

  /// Construct an untagged union type from the fields of the supplied container.
  pub fn BareUnion(comptime T: type) type { unreachable; }

  /// For enums, packed unions and packed structs, returns their backing integer type.
  /// For tagged unions, returns the backing integer type of their enum tag type.
  pub fn BackingInt(comptime T: type) type { unreachable; }

  /// Retrieve the tag type of an enum or tagged union at compile time.
  pub fn Tag(comptime T: type) type { unreachable; }

  /// Returns the active tag of a tagged union
  pub fn activeTag(u: anytype) Tag(@TypeOf(u)) { unreachable; }

  /// Compares two of any type for equality. Containers that do not support comparison
  /// on their own are compared on a field-by-field basis. Pointers are not followed.
  pub fn eql(a: anytype, b: @TypeOf(a)) bool { unreachable; }

  /// Given a type and a name, return the field index according to source order.
  /// Returns `null` if the field is not found.
  pub fn fieldIndex(comptime T: type, comptime name: []const u8) ?comptime_int { unreachable; }

  /// Construct the floating-point type for the given supported bit width. For example, 32 selects `f32`.
  pub fn Float(comptime bit_count: u8) type { unreachable; }

  /// For a given function type, returns a tuple type which fields will
  /// correspond to the argument types.
  ///
  /// Examples:
  /// - `ArgsTuple(fn () void)` ⇒ `tuple { }`
  /// - `ArgsTuple(fn (a: u32) u32)` ⇒ `tuple { u32 }`
  /// - `ArgsTuple(fn (a: u32, b: f16) noreturn)` ⇒ `tuple { u32, f16 }`
  pub fn ArgsTuple(comptime Function: type) type { unreachable; }

  /// Returns whether `error_union` contains an error.
  pub fn isError(error_union: anytype) bool { unreachable; }

  /// Returns true if a type has a namespace and the namespace contains `name`;
  /// `false` otherwise. Result is always comptime-known.
  pub fn hasFn(comptime T: type, comptime name: []const u8) bool { unreachable; }

  /// Returns true if a type has a `name` method; `false` otherwise.
  /// Result is always comptime-known.
  pub fn hasMethod(comptime T: type, comptime name: []const u8) bool { unreachable; }

  /// True if every value of the type `T` has a unique bit pattern representing it.
  /// In other words, `T` has no unused bits and no padding.
  /// Result is always comptime-known.
  pub fn hasUniqueRepresentation(comptime T: type) bool { unreachable; }

  /// Given a pointer type, type-erases the array length if present, returning an
  /// equivalent pointer type that is always a slice.
  pub fn Slice(comptime Pointer: type) type { unreachable; }

  /// Given a pointer type, removes the sentinel if present, returning an
  /// equivalent pointer type with no sentinel
  pub fn AbsorbSentinel(comptime Pointer: type) type { unreachable; }
};
