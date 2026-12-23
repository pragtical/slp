const std = @import("std");

/// Access `std.heap.PageAllocator` after `const std = @import("std");`.
pub const PageAllocator = struct {

  /// Use `std.heap.PageAllocator.vtable` from `std.heap.PageAllocator`. See `PageAllocator.zig` for the target-specific definition.
  pub const vtable: Allocator.VTable = undefined;

  /// Call `std.heap.PageAllocator.map(n: usize, alignment: Alignment)`. The result type is `?[*]u8`.
  pub fn map(n: usize, alignment: Alignment) ?[*]u8 { unreachable; }

  /// Call `std.heap.PageAllocator.unmap(memory: []align(page_size_min) u8)`. The result type is `void`.
  pub fn unmap(memory: []align(page_size_min) u8) void { unreachable; }

  /// Call `std.heap.PageAllocator.realloc(uncasted_memory: []u8, alignment: Alignment, new_len: usize, may_move: bool)`. The result type is `?[*]u8`.
  pub fn realloc(uncasted_memory: []u8, alignment: Alignment, new_len: usize, may_move: bool) ?[*]u8 { unreachable; }
};
