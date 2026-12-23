const std = @import("std");

/// Access `std.heap.memory_pool` after `const std = @import("std");`.
pub const memory_pool = struct {

  /// A memory pool that can allocate objects of a single type very quickly.
  /// Use this when you need to allocate a lot of objects of the same type,
  /// because it outperforms general purpose allocators.
  /// Allocated items are aligned to `alignment`-byte addresses or `@alignOf(Item)`
  /// if `alignment` is `null`.
  /// Functions that potentially allocate memory accept an `Allocator` parameter.
  pub fn Aligned(comptime Item: type, comptime alignment: Alignment) type { unreachable; }

  /// The `std.heap.memory_pool.Options` struct in `std.heap.memory_pool`.
  pub const Options = struct {

    /// The alignment of the memory pool items. Use `null` for natural alignment.
    alignment: ?Alignment,

    /// If `true`, the memory pool can allocate additional items after a initial setup.
    /// If `false`, the memory pool will not allocate further after a call to `initPreheated`.
    growable: bool,
  };

  /// A memory pool that can allocate objects of a single type very quickly.
  /// Use this when you need to allocate a lot of objects of the same type,
  /// because it outperforms general purpose allocators.
  /// Functions that potentially allocate memory accept an `Allocator` parameter.
  pub fn Extra(comptime Item: type, comptime pool_options: Options) type { unreachable; }
};
