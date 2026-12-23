use hash::crc32;

// Import `hash::crc32` to use these exported functions.
export namespace crc32 {

  // Populate a user-provided buffer with the memoized values for a custom
  // polynomial.
  //
  // The user-provided polynomial must be in the reversed form.
  export fn memoize(polynomial: u32, buf: *[256]u32) void;

  // Creates a `hash::hash` which computes the CRC-32 algorithm. This hash
  // function does not allocate any state, so you do not need to call
  // `hash::close` when you are done with it.
  //
  // It takes a table of memoized values for a given polynomail (for example,
  // `ieee_table`, `castagnoli_table`, or `koopman_table`); a table for a
  // custom polynomial, populated by `memoize` function, may also be used.
  export fn crc32(table: *[256]u32) state;

  // Returns the computed 32-bit CRC.
  export fn sum32(h: *hash::hash) u32;

}
