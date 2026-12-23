use hash::crc16;

// Import `hash::crc16` to use these exported functions.
export namespace crc16 {

  // Populate a user-provided buffer with the memoized values for a custom
  // polynomial.
  //
  // The user-provided polynomial must be in the reversed form.
  export fn memoize(polynomial: u16, buf: *[256]u16) void;

  // Creates a `hash::hash` which computes the CRC-16 algorithm. This hash
  // function does not allocate any state, so you do not need to call
  // `hash::close` when you are done with it.
  //
  // It takes a table of memoized values for a given polynomail (for example,
  // `ccitt_table`, `dect_table`, or `ansi_table`); a table for a
  // custom polynomial, populated by `memoize` function, may also be used.
  export fn crc16(table: *[256]u16) state;

  // Use `crc16::sum16(h: *hash::hash)` after importing `hash::crc16`. The result has type `u16`.
  export fn sum16(h: *hash::hash) u16;

}
