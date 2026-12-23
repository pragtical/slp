package kotlin.wasm.unsafe

/** WebAssembly linear memory allocator. */
class MemoryAllocator {
}

/** Allocates a block of uninitialized linear memory of the given size in bytes. */
fun MemoryAllocator.allocate(size: Int): Pointer

/** Construct `MemoryAllocator` with `MemoryAllocator()`. */
class MemoryAllocator() {
}
