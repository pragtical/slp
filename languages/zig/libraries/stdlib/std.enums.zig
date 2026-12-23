const std = @import("std");

/// This module contains utilities and data structures for working with enums.
pub const enums = struct {

  /// Call `std.enums.fromInt(comptime E: type, integer: anytype)`. The result type is `?E`.
  pub fn fromInt(comptime E: type, integer: anytype) ?E { unreachable; }

  /// Returns a struct with a field matching each unique named enum element.
  /// If the enum is extern and has multiple names for the same value, only
  /// the first name is used.  Each field is of type Data and has the provided
  /// default, which may be undefined.
  pub fn EnumFieldStruct(comptime E: type, comptime Data: type, comptime field_default: ?Data) type { unreachable; }

  /// Looks up the supplied field values in the given enum type.
  /// The result array is in the same order as the input.
  pub fn valuesFromFields(comptime E: type, comptime field_values: []const comptime_int) []const E { unreachable; }

  /// Returns the set of all named values in the given enum, in
  /// declaration order.
  pub fn values(comptime E: type) []const E { unreachable; }

  /// A safe alternative to @tagName() for non-exhaustive enums that doesn't
  /// panic when `e` has no tagged value.
  /// Returns the tag name for `e` or null if no tag exists.
  pub fn tagName(comptime E: type, e: E) ?[:0]const u8 { unreachable; }

  /// Determines the length of a direct-mapped enum array, indexed by
  /// @intCast(usize, @intFromEnum(enum_value)).
  /// If the enum is non-exhaustive, the resulting length will only be enough
  /// to hold all explicit fields.
  /// If the enum contains any fields with values that cannot be represented
  /// by usize, a compile error is issued.  The max_unused_slots parameter limits
  /// the total number of items which have no matching enum key (holes in the enum
  /// numbering).  So for example, if an enum has values 1, 2, 5, and 6, max_unused_slots
  /// must be at least 3, to allow unused slots 0, 3, and 4.
  pub fn directEnumArrayLen(comptime E: type, comptime max_unused_slots: comptime_int) comptime_int { unreachable; }

  /// Initializes an array of Data which can be indexed by
  /// @intCast(usize, @intFromEnum(enum_value)).
  /// If the enum is non-exhaustive, the resulting array will only be large enough
  /// to hold all explicit fields.
  /// If the enum contains any fields with values that cannot be represented
  /// by usize, a compile error is issued.  The max_unused_slots parameter limits
  /// the total number of items which have no matching enum key (holes in the enum
  /// numbering).  So for example, if an enum has values 1, 2, 5, and 6, max_unused_slots
  /// must be at least 3, to allow unused slots 0, 3, and 4.
  /// The init_values parameter must be a struct with field names that match the enum values.
  /// If the enum has multiple fields with the same value, the name of the first one must
  /// be used.
  pub fn directEnumArray(comptime E: type, comptime Data: type, comptime max_unused_slots: comptime_int, init_values: EnumFieldStruct(E, Data, null)) [directEnumArrayLen(E, max_unused_slots)]Data { unreachable; }

  /// Initializes an array of Data which can be indexed by
  /// @intCast(usize, @intFromEnum(enum_value)).  The enum must be exhaustive.
  /// If the enum contains any fields with values that cannot be represented
  /// by usize, a compile error is issued.  The max_unused_slots parameter limits
  /// the total number of items which have no matching enum key (holes in the enum
  /// numbering).  So for example, if an enum has values 1, 2, 5, and 6, max_unused_slots
  /// must be at least 3, to allow unused slots 0, 3, and 4.
  /// The init_values parameter must be a struct with field names that match the enum values.
  /// If the enum has multiple fields with the same value, the name of the first one must
  /// be used.
  pub fn directEnumArrayDefault(comptime E: type, comptime Data: type, comptime default: ?Data, comptime max_unused_slots: comptime_int, init_values: EnumFieldStruct(E, Data, default)) [directEnumArrayLen(E, max_unused_slots)]Data { unreachable; }

  /// A set of enum elements, backed by a bitfield.  If the enum
  /// is exhaustive but not dense, a mapping will be constructed from enum values
  /// to dense indices.  This type does no dynamic allocation and
  /// can be copied by value.
  pub fn EnumSet(comptime E: type) type { unreachable; }

  /// A map keyed by an enum, backed by a bitfield and a dense array.
  /// If the enum is exhaustive but not dense, a mapping will be constructed from
  /// enum values to dense indices.  This type does no dynamic
  /// allocation and can be copied by value.
  ///
  /// Default initialization is deprecated; use .empty instead.
  pub fn EnumMap(comptime E: type, comptime V: type) type { unreachable; }

  /// A multiset of enum elements up to a count of usize. Backed
  /// by an EnumArray. This type does no dynamic allocation and can
  /// be copied by value.
  pub fn EnumMultiset(comptime E: type) type { unreachable; }

  /// A multiset of enum elements up to CountSize. Backed by an
  /// EnumArray. This type does no dynamic allocation and can be
  /// copied by value.
  pub fn BoundedEnumMultiset(comptime E: type, comptime CountSize: type) type { unreachable; }

  /// An array keyed by an enum, backed by a dense array.
  /// If the enum is not dense, a mapping will be constructed from
  /// enum values to dense indices.  This type does no dynamic
  /// allocation and can be copied by value.
  pub fn EnumArray(comptime E: type, comptime V: type) type { unreachable; }

  /// Call `std.enums.EnumIndexer(comptime E: type)`. The result type is `type`.
  pub fn EnumIndexer(comptime E: type) type { unreachable; }
};
