import std.experimental.allocator.typed;

/// `TypedAllocator` acts like a chassis on which several specialized allocators can be assembled. To let the system make a choice about a particular kind of allocation, use `Default` for the respective parameters.
struct TypedAllocator(PrimaryAllocator, Policies...);
