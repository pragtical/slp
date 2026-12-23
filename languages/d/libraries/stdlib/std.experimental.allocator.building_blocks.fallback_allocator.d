import std.experimental.allocator.building_blocks.fallback_allocator;

/// `FallbackAllocator` is the allocator equivalent of an "or" operator in algebra. An allocation request is first attempted with the `Primary` allocator. If that returns `null`, the request is forwarded to the `Fallback` allocator. All other requests are dispatched appropriately to one of the two allocators.
struct FallbackAllocator(Primary, Fallback);
