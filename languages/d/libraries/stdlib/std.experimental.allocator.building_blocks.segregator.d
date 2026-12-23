import std.experimental.allocator.building_blocks.segregator;

/// Dispatches allocations (and deallocations) between two allocators (`SmallAllocator` and `LargeAllocator`) depending on the size allocated, as follows. All allocations smaller than or equal to `threshold` will be dispatched to `SmallAllocator`. The others will go to `LargeAllocator`.
struct Segregator(size_t threshold, SmallAllocator, LargeAllocator);
