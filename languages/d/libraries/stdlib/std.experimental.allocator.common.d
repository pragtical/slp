import std.experimental.allocator.common;

/// The default good size allocation is deduced as `n` rounded up to the allocator's alignment.
size_t goodAllocSize(A)(auto ref A a, size_t n);

/// The default `reallocate` function first attempts to use `expand`. If `Allocator.expand` is not defined or returns `false`, `reallocate` allocates a new block of memory of appropriate size and copies data from the old block to the new block. Finally, if `Allocator` defines `deallocate`, `reallocate` uses it to free the old memory block.
bool reallocate(Allocator)(ref Allocator a, ref void[] b, size_t s);

/// The default `alignedReallocate` function first attempts to use `expand`. If `Allocator.expand` is not defined or returns `false`, `alignedReallocate` allocates a new block of memory of appropriate size and copies data from the old block to the new block. Finally, if `Allocator` defines `deallocate`, `alignedReallocate` uses it to free the old memory block.
bool alignedReallocate(Allocator);
