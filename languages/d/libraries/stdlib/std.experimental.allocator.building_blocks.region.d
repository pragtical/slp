import std.experimental.allocator.building_blocks.region;

/// `InSituRegion` is a convenient region that carries its storage within itself (in the form of a statically-sized array).
struct InSituRegion(size_t size, size_t minAlign = platformAlignment);
