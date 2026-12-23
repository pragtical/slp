const std = @import("std");

/// This file defines several variants of bit sets.  A bit set
/// is a densely stored set of integers with a known maximum,
/// in which each integer gets a single bit.  Bit sets have very
/// fast presence checks, update operations, and union and intersection
/// operations.  However, if the number of possible items is very
/// large and the number of actual items in a given set is usually
/// small, they may be less memory efficient than an array set.
///
/// There are five variants defined here:
///
/// Integer:
///   A bit set with static size, which is backed by a single integer.
///   This set is good for sets with a small size, but may generate
///   inefficient code for larger sets, especially in debug mode.
///
/// Array:
///   A bit set with static size, which is backed by an array of usize.
///   This set is good for sets with a larger size, but may use
///   more bytes than necessary if your set is small.
///
/// Static:
///   Picks either Integer or Array depending on the requested
///   size.  The interfaces of these two types match exactly, except for fields.
///
/// Dynamic:
///   A bit set with runtime-known size, backed by an allocated slice
///   of usize.
///
/// DynamicManaged:
///   A variant of Dynamic which stores an allocator, using it when needed.
pub const bit_set = struct {

  /// Deprecated: use `Static`.
  pub const StaticBitSet = Static;

  /// Returns the optimal static bit set type for the specified number
  /// of elements: either `IntegerBitSet` or `ArrayBitSet`,
  /// both of which fulfill the same interface.
  /// The returned type will perform no allocations,
  /// can be copied by value, and does not require deinitialization.
  pub fn Static(comptime size: usize) type { unreachable; }

  /// Deprecated: use `Integer`.
  pub const IntegerBitSet = Integer;

  /// A bit set with static size, which is backed by a single integer.
  /// This set is good for sets with a small size, but may generate
  /// inefficient code for larger sets, especially in debug mode.
  pub fn Integer(comptime size: u16) type { unreachable; }

  /// Deprecated: use `Array`.
  pub const ArrayBitSet = Array;

  /// A bit set with static size, which is backed by an array of usize.
  /// This set is good for sets with a larger size, but may use
  /// more bytes than necessary if your set is small.
  pub fn Array(comptime MaskIntType: type, comptime size: usize) type { unreachable; }

  /// Deprecated: use `Dynamic`.
  pub const DynamicBitSetUnmanaged = Dynamic;

  /// A bit set with runtime-known size, backed by an allocated slice
  /// of usize.  The allocator must be tracked externally by the user.
  pub const Dynamic = struct {

    /// The integer type used to represent a mask in this bit set
    pub const MaskInt = usize;

    /// The integer type used to shift a mask in this bit set
    pub const ShiftInt = std.math.Log2Int(MaskInt);

    /// The number of valid items in this bit set
    bit_length: usize,

    /// The bit masks, ordered with lower indices first.
    /// Padding bits at the end must be zeroed.
    masks: [*]MaskInt,

    /// Creates a bit set with no elements present.
    /// If bit_length is not zero, deinit must eventually be called.
    pub fn initEmpty(allocator: Allocator, bit_length: usize) !Self { unreachable; }

    /// Creates a bit set with all elements present.
    /// If bit_length is not zero, deinit must eventually be called.
    pub fn initFull(allocator: Allocator, bit_length: usize) !Self { unreachable; }

    /// Resizes to a new bit_length.  If the new length is larger
    /// than the old length, fills any added bits with `fill`.
    /// If new_len is not zero, deinit must eventually be called.
    pub fn resize(self: *@This(), allocator: Allocator, new_len: usize, fill: bool) !void { unreachable; }

    /// Deinitializes the array and releases its memory.
    /// The passed allocator must be the same one used for
    /// init* or resize in the past.
    pub fn deinit(self: *Self, allocator: Allocator) void { unreachable; }

    /// Creates a duplicate of this bit set, using the new allocator.
    pub fn clone(self: *const Self, new_allocator: Allocator) !Self { unreachable; }

    /// Returns the number of bits in this bit set
    pub fn capacity(self: Self) usize { unreachable; }

    /// Returns true if the bit at the specified index
    /// is present in the set, false otherwise.
    pub fn isSet(self: Self, index: usize) bool { unreachable; }

    /// Returns the total number of set bits in this bit set.
    pub fn count(self: Self) usize { unreachable; }

    /// Changes the value of the specified bit of the bit
    /// set to match the passed boolean.
    pub fn setValue(self: *Self, index: usize, value: bool) void { unreachable; }

    /// Adds a specific bit to the bit set
    pub fn set(self: *Self, index: usize) void { unreachable; }

    /// Changes the value of all bits in the specified range to
    /// match the passed boolean.
    pub fn setRangeValue(self: *Self, range: Range, value: bool) void { unreachable; }

    /// Removes a specific bit from the bit set
    pub fn unset(self: *Self, index: usize) void { unreachable; }

    /// Set all bits to 0.
    pub fn unsetAll(self: *Self) void { unreachable; }

    /// Set all bits to 1.
    pub fn setAll(self: *Self) void { unreachable; }

    /// Flips a specific bit in the bit set
    pub fn toggle(self: *Self, index: usize) void { unreachable; }

    /// Flips all bits in this bit set which are present
    /// in the toggles bit set.  Both sets must have the
    /// same bit_length.
    pub fn toggleSet(self: *Self, toggles: Self) void { unreachable; }

    /// Flips every bit in the bit set.
    pub fn toggleAll(self: *Self) void { unreachable; }

    /// Performs a union of two bit sets, and stores the
    /// result in the first one.  Bits in the result are
    /// set if the corresponding bits were set in either input.
    /// The two sets must both be the same bit_length.
    pub fn setUnion(self: *Self, other: Self) void { unreachable; }

    /// Performs an intersection of two bit sets, and stores
    /// the result in the first one.  Bits in the result are
    /// set if the corresponding bits were set in both inputs.
    /// The two sets must both be the same bit_length.
    pub fn setIntersection(self: *Self, other: Self) void { unreachable; }

    /// Finds the index of the first set bit.
    /// If no bits are set, returns null.
    pub fn findFirstSet(self: Self) ?usize { unreachable; }

    /// Finds the index of the last set bit.
    /// If no bits are set, returns null.
    pub fn findLastSet(self: Self) ?usize { unreachable; }

    /// Finds the index of the first set bit, and unsets it.
    /// If no bits are set, returns null.
    pub fn toggleFirstSet(self: *Self) ?usize { unreachable; }

    /// Returns true iff every corresponding bit in both
    /// bit sets are the same.
    pub fn eql(self: Self, other: Self) bool { unreachable; }

    /// Returns true iff the first bit set is the subset
    /// of the second one.
    pub fn subsetOf(self: Self, other: Self) bool { unreachable; }

    /// Returns true iff the first bit set is the superset
    /// of the second one.
    pub fn supersetOf(self: Self, other: Self) bool { unreachable; }

    /// Iterates through the items in the set, according to the options.
    /// The default options (.{}) will iterate indices of set bits in
    /// ascending order.  Modifications to the underlying bit set may
    /// or may not be observed by the iterator.  Resizing the underlying
    /// bit set invalidates the iterator.
    pub fn iterator(self: *const Self, comptime options: IteratorOptions) Iterator(options) { unreachable; }

    /// Call `std.bit_set.Dynamic.Iterator(comptime options: IteratorOptions)`. The result type is `type`.
    pub fn Iterator(comptime options: IteratorOptions) type { unreachable; }
  };

  /// Deprecated: use `DynamicManaged` or `Dynamic` (will need to update callsites).
  pub const DynamicBitSet = DynamicManaged;

  /// A bit set with runtime-known size, backed by an allocated slice
  /// of usize.  Thin wrapper around Dynamic which keeps
  /// track of the allocator instance.
  ///
  /// Deprecated in favor of `Dynamic` which accepts an `Allocator`
  /// as a parameter when needed instead of storing it.
  pub const DynamicManaged = struct {

    /// The integer type used to represent a mask in this bit set
    pub const MaskInt = usize;

    /// The integer type used to shift a mask in this bit set
    pub const ShiftInt = std.math.Log2Int(MaskInt);

    /// Field of `std.bit_set.DynamicManaged` with type `Allocator`.
    allocator: Allocator,

    /// Field of `std.bit_set.DynamicManaged` with type `Dynamic`. Defaults to `.{}`.
    unmanaged: Dynamic,

    /// Creates a bit set with no elements present.
    pub fn initEmpty(allocator: Allocator, bit_length: usize) !Self { unreachable; }

    /// Creates a bit set with all elements present.
    pub fn initFull(allocator: Allocator, bit_length: usize) !Self { unreachable; }

    /// Resizes to a new length.  If the new length is larger
    /// than the old length, fills any added bits with `fill`.
    pub fn resize(self: *@This(), new_len: usize, fill: bool) !void { unreachable; }

    /// Deinitializes the array and releases its memory.
    /// The passed allocator must be the same one used for
    /// init* or resize in the past.
    pub fn deinit(self: *Self) void { unreachable; }

    /// Creates a duplicate of this bit set, using the new allocator.
    pub fn clone(self: *const Self, new_allocator: Allocator) !Self { unreachable; }

    /// Returns the number of bits in this bit set
    pub fn capacity(self: Self) usize { unreachable; }

    /// Returns true if the bit at the specified index
    /// is present in the set, false otherwise.
    pub fn isSet(self: Self, index: usize) bool { unreachable; }

    /// Returns the total number of set bits in this bit set.
    pub fn count(self: Self) usize { unreachable; }

    /// Changes the value of the specified bit of the bit
    /// set to match the passed boolean.
    pub fn setValue(self: *Self, index: usize, value: bool) void { unreachable; }

    /// Adds a specific bit to the bit set
    pub fn set(self: *Self, index: usize) void { unreachable; }

    /// Changes the value of all bits in the specified range to
    /// match the passed boolean.
    pub fn setRangeValue(self: *Self, range: Range, value: bool) void { unreachable; }

    /// Removes a specific bit from the bit set
    pub fn unset(self: *Self, index: usize) void { unreachable; }

    /// Flips a specific bit in the bit set
    pub fn toggle(self: *Self, index: usize) void { unreachable; }

    /// Flips all bits in this bit set which are present
    /// in the toggles bit set.  Both sets must have the
    /// same bit_length.
    pub fn toggleSet(self: *Self, toggles: Self) void { unreachable; }

    /// Flips every bit in the bit set.
    pub fn toggleAll(self: *Self) void { unreachable; }

    /// Performs a union of two bit sets, and stores the
    /// result in the first one.  Bits in the result are
    /// set if the corresponding bits were set in either input.
    /// The two sets must both be the same bit_length.
    pub fn setUnion(self: *Self, other: Self) void { unreachable; }

    /// Performs an intersection of two bit sets, and stores
    /// the result in the first one.  Bits in the result are
    /// set if the corresponding bits were set in both inputs.
    /// The two sets must both be the same bit_length.
    pub fn setIntersection(self: *Self, other: Self) void { unreachable; }

    /// Set all bits to 0.
    pub fn unsetAll(self: *Self) void { unreachable; }

    /// Set all bits to 1.
    pub fn setAll(self: *Self) void { unreachable; }

    /// Finds the index of the first set bit.
    /// If no bits are set, returns null.
    pub fn findFirstSet(self: Self) ?usize { unreachable; }

    /// Finds the index of the last set bit.
    /// If no bits are set, returns null.
    pub fn findLastSet(self: Self) ?usize { unreachable; }

    /// Finds the index of the first set bit, and unsets it.
    /// If no bits are set, returns null.
    pub fn toggleFirstSet(self: *Self) ?usize { unreachable; }

    /// Returns true iff every corresponding bit in both
    /// bit sets are the same.
    pub fn eql(self: Self, other: Self) bool { unreachable; }

    /// Iterates through the items in the set, according to the options.
    /// The default options (.{}) will iterate indices of set bits in
    /// ascending order.  Modifications to the underlying bit set may
    /// or may not be observed by the iterator.  Resizing the underlying
    /// bit set invalidates the iterator.
    pub fn iterator(self: *const Self, comptime options: IteratorOptions) Iterator(options) { unreachable; }

    /// Use `std.bit_set.DynamicManaged.Iterator` from `std.bit_set.DynamicManaged`. Defined as `Dynamic.Iterator`.
    pub const Iterator = Dynamic.Iterator;
  };

  /// Options for configuring an iterator over a bit set
  pub const IteratorOptions = struct {

    /// determines which bits should be visited
    kind: Type,

    /// determines the order in which bit indices should be visited
    direction: Direction,

    /// The `std.bit_set.IteratorOptions.Type` enum in `std.bit_set.IteratorOptions`.
    pub const Type = enum {

      /// visit indexes of set bits
      set,

      /// visit indexes of unset bits
      unset,
    };

    /// The `std.bit_set.IteratorOptions.Direction` enum in `std.bit_set.IteratorOptions`.
    pub const Direction = enum {

      /// visit indices in ascending order
      forward,

      /// visit indices in descending order.
      /// Note that this may be slightly more expensive than forward iteration.
      reverse,
    };
  };

  /// A range of indices within a bitset.
  pub const Range = struct {

    /// The index of the first bit of interest.
    start: usize,

    /// The index immediately after the last bit of interest.
    end: usize,
  };
};
