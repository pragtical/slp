import std.experimental.allocator.building_blocks.kernighan_ritchie;
/// Manage a memory region with a free list so released spans can be reused.
struct KRRegion(ParentAllocator = NullAllocator);
