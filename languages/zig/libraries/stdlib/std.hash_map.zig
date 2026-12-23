const std = @import("std");

/// Access `std.hash_map` after `const std = @import("std");`.
pub const hash_map = struct {

  /// Call `std.hash_map.getAutoHashFn(comptime K: type, comptime Context: type)`. The result type is `(fn (Context, K) u64)`.
  pub fn getAutoHashFn(comptime K: type, comptime Context: type) (fn (Context, K) u64) { unreachable; }

  /// Call `std.hash_map.getAutoEqlFn(comptime K: type, comptime Context: type)`. The result type is `(fn (Context, K, K) bool)`.
  pub fn getAutoEqlFn(comptime K: type, comptime Context: type) (fn (Context, K, K) bool) { unreachable; }

  /// Call `std.hash_map.AutoHashMap(comptime K: type, comptime V: type)`. The result type is `type`.
  pub fn AutoHashMap(comptime K: type, comptime V: type) type { unreachable; }

  /// Call `std.hash_map.AutoHashMapUnmanaged(comptime K: type, comptime V: type)`. The result type is `type`.
  pub fn AutoHashMapUnmanaged(comptime K: type, comptime V: type) type { unreachable; }

  /// Call `std.hash_map.AutoContext(comptime K: type)`. The result type is `type`.
  pub fn AutoContext(comptime K: type) type { unreachable; }

  /// Builtin hashmap for strings as keys.
  /// Key memory is managed by the caller.  Keys and values
  /// will not automatically be freed.
  pub fn StringHashMap(comptime V: type) type { unreachable; }

  /// Key memory is managed by the caller.  Keys and values
  /// will not automatically be freed.
  pub fn StringHashMapUnmanaged(comptime V: type) type { unreachable; }

  /// The `std.hash_map.StringContext` struct in `std.hash_map`.
  pub const StringContext = struct {

    /// Call `std.hash_map.StringContext.hash(self: @This(), s: []const u8)`. The result type is `u64`.
    pub fn hash(self: @This(), s: []const u8) u64 { unreachable; }

    /// Call `std.hash_map.StringContext.eql(self: @This(), a: []const u8, b: []const u8)`. The result type is `bool`.
    pub fn eql(self: @This(), a: []const u8, b: []const u8) bool { unreachable; }
  };

  /// Call `std.hash_map.eqlString(a: []const u8, b: []const u8)`. The result type is `bool`.
  pub fn eqlString(a: []const u8, b: []const u8) bool { unreachable; }

  /// Call `std.hash_map.hashString(s: []const u8)`. The result type is `u64`.
  pub fn hashString(s: []const u8) u64 { unreachable; }

  /// The `std.hash_map.StringIndexContext` struct in `std.hash_map`.
  pub const StringIndexContext = struct {

    /// Field of `std.hash_map.StringIndexContext` with type `*const std.ArrayList(u8)`.
    bytes: *const std.ArrayList(u8),

    /// Call `std.hash_map.StringIndexContext.eql(_: @This(), a: u32, b: u32)`. The result type is `bool`.
    pub fn eql(_: @This(), a: u32, b: u32) bool { unreachable; }

    /// Call `std.hash_map.StringIndexContext.hash(ctx: @This(), key: u32)`. The result type is `u64`.
    pub fn hash(ctx: @This(), key: u32) u64 { unreachable; }
  };

  /// The `std.hash_map.StringIndexAdapter` struct in `std.hash_map`.
  pub const StringIndexAdapter = struct {

    /// Field of `std.hash_map.StringIndexAdapter` with type `*const std.ArrayList(u8)`.
    bytes: *const std.ArrayList(u8),

    /// Call `std.hash_map.StringIndexAdapter.eql(ctx: @This(), a: []const u8, b: u32)`. The result type is `bool`.
    pub fn eql(ctx: @This(), a: []const u8, b: u32) bool { unreachable; }

    /// Call `std.hash_map.StringIndexAdapter.hash(_: @This(), adapted_key: []const u8)`. The result type is `u64`.
    pub fn hash(_: @This(), adapted_key: []const u8) u64 { unreachable; }
  };

  /// Use `std.hash_map.default_max_load_percentage` from `std.hash_map`. Defined as `80`.
  pub const default_max_load_percentage = 80;

  /// General purpose hash table.
  /// No order is guaranteed and any modification invalidates live iterators.
  /// It provides fast operations (lookup, insertion, deletion) with quite high
  /// load factors (up to 80% by default) for low memory usage.
  /// For a hash map that can be initialized directly that does not store an Allocator
  /// field, see `HashMapUnmanaged`.
  /// If iterating over the table entries is a strong usecase and needs to be fast,
  /// prefer the alternative `std.ArrayHashMap`.
  /// Context must be a struct type with two member functions:
  ///   hash(self, K) u64
  ///   eql(self, K, K) bool
  /// Adapted variants of many functions are provided.  These variants
  /// take a pseudo key instead of a key.  Their context must have the functions:
  ///   hash(self, PseudoKey) u64
  ///   eql(self, PseudoKey, K) bool
  pub fn HashMap(comptime K: type, comptime V: type, comptime Context: type, comptime max_load_percentage: u64) type { unreachable; }

  /// A HashMap based on open addressing and linear probing.
  /// A lookup or modification typically incurs only 2 cache misses.
  /// No order is guaranteed and any modification invalidates live iterators.
  /// It achieves good performance with quite high load factors (by default,
  /// grow is triggered at 80% full) and only one byte of overhead per element.
  /// The struct itself is only 16 bytes for a small footprint. This comes at
  /// the price of handling size with u32, which should be reasonable enough
  /// for almost all uses.
  /// Deletions are achieved with tombstones.
  ///
  /// Default initialization of this struct is deprecated; use `.empty` instead.
  pub const HashMapUnmanaged = Custom;
};
