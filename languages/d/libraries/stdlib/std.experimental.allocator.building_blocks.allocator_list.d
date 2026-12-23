import std.experimental.allocator.building_blocks.allocator_list;
/// Chain allocator instances so requests can fall through when the current allocator runs out of space.
struct AllocatorList(Factory, BookkeepingAllocator = GCAllocator);
