const std = @import("std");

/// Access `std.array_hash_map` after `const std = @import("std");`.
pub const array_hash_map = struct {

  /// An `ArrayHashMap` with default hash and equal functions.
  ///
  /// See `AutoContext` for a description of the hash and equal implementations.
  pub fn Auto(comptime K: type, comptime V: type) type { unreachable; }

  /// An `ArrayHashMap` with strings as keys.
  pub fn String(comptime V: type) type { unreachable; }

  /// The `std.array_hash_map.StringContext` struct in `std.array_hash_map`.
  pub const StringContext = struct {

    /// Call `std.array_hash_map.StringContext.hash(self: @This(), s: []const u8)`. The result type is `u32`.
    pub fn hash(self: @This(), s: []const u8) u32 { unreachable; }

    /// Call `std.array_hash_map.StringContext.eql(self: @This(), a: []const u8, b: []const u8, b_index: usize)`. The result type is `bool`.
    pub fn eql(self: @This(), a: []const u8, b: []const u8, b_index: usize) bool { unreachable; }
  };

  /// Call `std.array_hash_map.eqlString(a: []const u8, b: []const u8)`. The result type is `bool`.
  pub fn eqlString(a: []const u8, b: []const u8) bool { unreachable; }

  /// Call `std.array_hash_map.hashString(s: []const u8)`. The result type is `u32`.
  pub fn hashString(s: []const u8) u32 { unreachable; }

  /// Deprecated; use `Custom`.
  pub const ArrayHashMap = Custom;

  /// A hash table of keys and values, each stored sequentially.
  ///
  /// Insertion order is preserved. In general, this data structure supports the same
  /// operations as `std.ArrayList`.
  ///
  /// Deletion operations:
  /// * `swapRemove` - O(1)
  /// * `orderedRemove` - O(N)
  ///
  /// Modifying the hash map while iterating is allowed, however, one must understand
  /// the (well defined) behavior when mixing insertions and deletions with iteration.
  ///
  /// This type does not store an `Allocator` field - the `Allocator` must be passed in
  /// with each function call that requires it.
  ///
  /// Can be initialized directly using the default field values.
  ///
  /// This type is designed to have low overhead for small numbers of entries. When
  /// `store_hash` is `false` and the number of entries in the map is less than 9,
  /// the overhead cost of using `ArrayHashMap` rather than `std.ArrayList` is
  /// only a single pointer-sized integer.
  ///
  /// Default initialization of this struct is deprecated; use `.empty` instead.
  pub fn Custom(comptime K: type, comptime V: type, comptime Context: type, comptime store_hash: bool) type { unreachable; }

  /// Call `std.array_hash_map.getHashPtrAddrFn(comptime K: type, comptime Context: type)`. The result type is `(fn (Context, K) u32)`.
  pub fn getHashPtrAddrFn(comptime K: type, comptime Context: type) (fn (Context, K) u32) { unreachable; }

  /// Call `std.array_hash_map.getTrivialEqlFn(comptime K: type, comptime Context: type)`. The result type is `(fn (Context, K, K) bool)`.
  pub fn getTrivialEqlFn(comptime K: type, comptime Context: type) (fn (Context, K, K) bool) { unreachable; }

  /// Call `std.array_hash_map.AutoContext(comptime K: type)`. The result type is `type`.
  pub fn AutoContext(comptime K: type) type { unreachable; }

  /// Call `std.array_hash_map.getAutoHashFn(comptime K: type, comptime Context: type)`. The result type is `(fn (Context, K) u32)`.
  pub fn getAutoHashFn(comptime K: type, comptime Context: type) (fn (Context, K) u32) { unreachable; }

  /// Call `std.array_hash_map.getAutoEqlFn(comptime K: type, comptime Context: type)`. The result type is `(fn (Context, K, K, usize) bool)`.
  pub fn getAutoEqlFn(comptime K: type, comptime Context: type) (fn (Context, K, K, usize) bool) { unreachable; }

  /// Call `std.array_hash_map.autoEqlIsCheap(comptime K: type)`. The result type is `bool`.
  pub fn autoEqlIsCheap(comptime K: type) bool { unreachable; }

  /// Call `std.array_hash_map.getAutoHashStratFn(comptime K: type, comptime Context: type, comptime strategy: std.hash.Strategy)`. The result type is `(fn (Context, K) u32)`.
  pub fn getAutoHashStratFn(comptime K: type, comptime Context: type, comptime strategy: std.hash.Strategy) (fn (Context, K) u32) { unreachable; }
};
