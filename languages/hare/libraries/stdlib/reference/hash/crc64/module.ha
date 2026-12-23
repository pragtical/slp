use hash::crc64;

// Import `hash::crc64` to use these exported functions.
export namespace crc64 {

  // Populate a user-provided buffer with the memoized values for a custom
  // polynomial.
  //
  // The user-provided polynomial must be in the reversed form.
  export fn memoize(polynomial: u64, buf: *[256]u64) void;

  // Creates a `hash::hash` which computes the CRC-64 algorithm. This hash
  // function does not allocate any state, so you do not need to call
  // `hash::close` when you are done with it.
  //
  // It takes a table of memoized values for a given polynomail (for example,
  // `iso_table` or `ecma_table`); a table for a custom polynomial, populated
  // by `memoize` function, may also be used.
  export fn crc64(table: *[256]u64) state;

  // Returns the 64-bit computed CRC.
  export fn sum64(h: *hash::hash) u64;

}
