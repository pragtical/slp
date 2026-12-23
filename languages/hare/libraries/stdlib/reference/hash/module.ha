use hash;

// Import `hash` to use these exported functions.
export namespace hash {

  // Writes an input to the hash function.
  export fn write(h: *hash, buf: const []u8) size;

  // Closes a hash, freeing its resources and discarding the checksum.
  export fn close(h: *hash) void;

  // Populates the user-provided buffer with the current sum.
  export fn sum(h: *hash, buf: []u8) void;

  // Resets the hash function to its initial state.
  export fn reset(h: *hash) void;

  // Returns the size of the hash in bytes. This is consistent regardless
  // of the hash state.
  export fn sz(h: *hash) size;

  // Returns the block size of the hash.
  export fn bsz(h: *hash) size;

}
