package kotlin.wasm.unsafe

/** WebAssembly Component Model Canonical ABI realloc implementation. This function is intended to be exported for Component Model support and must not be called directly! */
fun componentModelRealloc(originalPtr: Int, originalSize: Int, newSize: Int): Int

/** Freeing all cabi_realloc-allocated memory is incompatible with the WASI preview 1 to preview 2 adapter which uses cabi_realloc to allocate memory that it expects is never freed. This means that the use of this function will always cause use-after-free UB in the adapter. */
fun freeAllComponentModelReallocAllocatedMemory(): Unit

/** The linear memory used by the current WebAssembly module. */
val wasmMemory: WebAssembly.Memory

/** Runs the block of code, providing it a temporary MemoryAllocator as an argument, and returns the result of this block. */
fun <T> withScopedMemoryAllocator(block: (allocator: MemoryAllocator) -> T): T
