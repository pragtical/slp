use rt;

// Import `rt` to use these exported functions.
export namespace rt {

  // Sets a new global runtime abort handler, returning the previous handler.
  export fn onabort(handler: *abort_handler) *abort_handler;

  // Use `rt::abort_fixed(path: *str, line: u64, col: u64, i: u64)` after importing `rt`. The result has type `void`.
  export fn abort_fixed(path: *str, line: u64, col: u64, i: u64) void;

  // Use `rt::ensure(s: *slice, membsz: size)` after importing `rt`. The result has type `bool`.
  export fn ensure(s: *slice, membsz: size) bool;

  // Use `rt::unensure(s: *slice, membsz: size)` after importing `rt`. The result has type `void`.
  export fn unensure(s: *slice, membsz: size) void;

  // Switches the internal runtime allocator to a new memory heap. The caller
  // should provision a `memory_heap` initialized to `EMPTY_HEAP` somehow
  // (statically, or in a second memory_heap, or even on the stack if you're brave
  // enough) and pass it to this function to enable it. Returns a pointer to the
  // heap which was previously in use, should you wish to restore it later.
  //
  // The caller is responsible for ensuring that any use of free() or delete()
  // makes use of an object which was allocated (via alloc(), insert(), or
  // append()) from the same heap.
  //
  // This function is designed for debugging use, and exists in particular to
  // satisfy the needs of `debug::`.
  export fn setheap(new_heap: *memory_heap) *memory_heap;

  // Run all global initialization functions.
  export fn init() void;

  // Run all global finalization functions.
  export fn fini() void;

  // Allocates n bytes of memory and returns a pointer to them, or null if there
  // is insufficient memory.
  export fn malloc(n: size) nullable *opaque;

  // Changes the allocation size of a pointer to n bytes. If n is smaller than
  // the prior allocation, it is truncated; otherwise the allocation is expanded
  // and the values of the new bytes are undefined. May return a different pointer
  // than the one given if there is insufficient space to expand the pointer
  // in-place. Returns null if there is insufficient memory to support the
  // request.
  export fn realloc(p: nullable *opaque, n: size) nullable *opaque;

  // Gets the metadata for a given allocation. The provided pointer must have been
  // returned by `malloc` or `realloc` and must not have been freed.
  export fn getmeta(p: *opaque) *meta;

  // Use `rt::memcpy(dest: *opaque, src: *const opaque, n: size)` after importing `rt`. The result has type `void`.
  export fn memcpy(dest: *opaque, src: *const opaque, n: size) void;

  // Use `rt::memmove(dest: *opaque, src: *const opaque, n: size)` after importing `rt`. The result has type `void`.
  export fn memmove(dest: *opaque, src: *const opaque, n: size) void;

  // Use `rt::memset(dest: *opaque, val: u8, n: size)` after importing `rt`. The result has type `void`.
  export fn memset(dest: *opaque, val: u8, n: size) void;

  // Use `rt::start_sysv(iv: *[*]uintptr)` after importing `rt`. The result has type `never`.
  export fn start_sysv(iv: *[*]uintptr) never;

  // Use `rt::strcmp(_a: str, _b: str)` after importing `rt`. The result has type `bool`.
  export fn strcmp(_a: str, _b: str) bool;

}
