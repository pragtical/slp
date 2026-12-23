import std.container.array;

/// _Array type with deterministic control of memory. The memory allocated for the array is reclaimed as soon as possible; there is no reliance on the garbage collector. `Array` uses `malloc`, `realloc` and `free` for managing its own memory.
struct Array(T);

/// _Array specialized for `bool`. Packs together values efficiently by allocating one bit per element.
struct Array(T);
