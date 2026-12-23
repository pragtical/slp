const std = @import("std");

/// Access `std.array_list` after `const std = @import("std");`.
pub const array_list = struct {

  /// Deprecated.
  pub fn Managed(comptime T: type) type { unreachable; }

  /// Deprecated.
  pub fn AlignedManaged(comptime T: type, comptime alignment: ?mem.Alignment) type { unreachable; }

  /// A contiguous, growable list of arbitrarily aligned items in memory.
  /// This is a wrapper around an array of T values aligned to `alignment`-byte
  /// addresses. If the specified alignment is `null`, then `@alignOf(T)` is used.
  ///
  /// Functions that potentially allocate memory accept an `Allocator` parameter.
  /// Initialize directly or with `initCapacity`, and deinitialize with `deinit`
  /// or use `toOwnedSlice`.
  pub fn Aligned(comptime T: type, comptime alignment: ?mem.Alignment) type { unreachable; }
};
