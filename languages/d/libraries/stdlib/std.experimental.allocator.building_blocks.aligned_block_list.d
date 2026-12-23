import std.experimental.allocator.building_blocks.aligned_block_list;

/// `AlignedBlockList` represents a wrapper around a chain of allocators, allowing for fast deallocations and preserving a low degree of fragmentation. The allocator holds internally a doubly linked list of `Allocator` objects, which will serve allocations in a most-recently-used fashion. Most recent allocators used for `allocate` calls, will be moved to the front of the list.
struct AlignedBlockList(Allocator, ParentAllocator, ulong theAlignment = (1 << 21));
