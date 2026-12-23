use hash::adler32;

// Import `hash::adler32` to use these exported functions.
export namespace adler32 {

  // Creates a `hash::hash` which computes the Adler-32 checksum algorithm. This
  // hash does not allocate any state, so you do not need to call `hash::close`
  // when you are done with it.
  export fn adler32() state;

  // Use `adler32::sum32(h: *hash::hash)` after importing `hash::adler32`. The result has type `u32`.
  export fn sum32(h: *hash::hash) u32;

}
