import std.experimental.allocator.showcase;

/// Allocator that uses stack allocation for up to `stackSize` bytes and then falls back to `Allocator`. Defined as:
alias StackFront(size_t stackSize, Allocator = GCAllocator);

/// Creates a scalable `AllocatorList` of `Regions`, each having at least `bytesPerRegion` bytes. Allocation is very fast. This allocator does not offer `deallocate` but does free all regions in its destructor. It is recommended for short-lived batch applications that count on never running out of memory.
auto mmapRegionList(size_t bytesPerRegion);
