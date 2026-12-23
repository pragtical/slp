const std = @import("std");

/// Access `std.heap.FixedBufferAllocator` after `const std = @import("std");`.
pub const FixedBufferAllocator = struct {

  /// Call `std.heap.FixedBufferAllocator.init(buffer: []u8)`. The result type is `FixedBufferAllocator`.
  pub fn init(buffer: []u8) FixedBufferAllocator { unreachable; }

  /// Using this at the same time as the interface returned by `threadSafeAllocator` is not thread safe.
  pub fn allocator(self: *FixedBufferAllocator) Allocator { unreachable; }

  /// Provides a lock free thread safe `Allocator` interface to the underlying `FixedBufferAllocator`
  ///
  /// Using this at the same time as the interface returned by `allocator` is not thread safe.
  pub fn threadSafeAllocator(self: *FixedBufferAllocator) Allocator { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.ownsPtr(self: *FixedBufferAllocator, ptr: [*]u8)`. The result type is `bool`.
  pub fn ownsPtr(self: *FixedBufferAllocator, ptr: [*]u8) bool { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.ownsSlice(self: *FixedBufferAllocator, slice: []u8)`. The result type is `bool`.
  pub fn ownsSlice(self: *FixedBufferAllocator, slice: []u8) bool { unreachable; }

  /// This has false negatives when the last allocation had an
  /// adjusted_index. In such case we won't be able to determine what the
  /// last allocation was because the alignForward operation done in alloc is
  /// not reversible.
  pub fn isLastAllocation(self: *FixedBufferAllocator, buf: []u8) bool { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.alloc(ctx: *anyopaque, n: usize, alignment: mem.Alignment, ra: usize)`. The result type is `?[*]u8`.
  pub fn alloc(ctx: *anyopaque, n: usize, alignment: mem.Alignment, ra: usize) ?[*]u8 { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.resize(ctx: *anyopaque, buf: []u8, alignment: mem.Alignment, new_size: usize, return_address: usize)`. The result type is `bool`.
  pub fn resize(ctx: *anyopaque, buf: []u8, alignment: mem.Alignment, new_size: usize, return_address: usize) bool { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.remap(context: *anyopaque, memory: []u8, alignment: mem.Alignment, new_len: usize, return_address: usize)`. The result type is `?[*]u8`.
  pub fn remap(context: *anyopaque, memory: []u8, alignment: mem.Alignment, new_len: usize, return_address: usize) ?[*]u8 { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.free(ctx: *anyopaque, buf: []u8, alignment: mem.Alignment, return_address: usize)`. The result type is `void`.
  pub fn free(ctx: *anyopaque, buf: []u8, alignment: mem.Alignment, return_address: usize) void { unreachable; }

  /// Call `std.heap.FixedBufferAllocator.reset(self: *FixedBufferAllocator)`. The result type is `void`.
  pub fn reset(self: *FixedBufferAllocator) void { unreachable; }
};
