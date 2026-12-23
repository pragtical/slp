import std.experimental.allocator.building_blocks.scoped_allocator;

/// `ScopedAllocator` delegates all allocation requests to `ParentAllocator`. When destroyed, the `ScopedAllocator` object automatically calls `deallocate` for all memory allocated through its lifetime. (The `deallocateAll` function is also implemented with the same semantics.)
struct ScopedAllocator(ParentAllocator);
