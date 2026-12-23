use rt::libc;

// Import `rt::libc` to use these exported functions.
export namespace libc {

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

}
