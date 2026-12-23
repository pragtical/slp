import std.container.binaryheap;

/// Implements a binary heap container on top of a given random-access range type (usually `T[]`) or a random-access container type (usually `Array!T`). The documentation of `BinaryHeap` will refer to the underlying range or container as the `store` of the heap.
struct BinaryHeap(Store, alias less = "a < b");
