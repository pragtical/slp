const std = @import("std");

/// An allocator that attempts to allocate from the given buffer, falling back to
/// `fallback_allocator` if this fails.
pub const BufferFirstAllocator = struct {

  /// Call `std.heap.BufferFirstAllocator.init(buffer: []u8, fallback_allocator: Allocator)`. The result type is `BufferFirstAllocator`.
  pub fn init(buffer: []u8, fallback_allocator: Allocator) BufferFirstAllocator { unreachable; }

  /// Call `std.heap.BufferFirstAllocator.allocator(self: *BufferFirstAllocator)`. The result type is `Allocator`.
  pub fn allocator(self: *BufferFirstAllocator) Allocator { unreachable; }
};
