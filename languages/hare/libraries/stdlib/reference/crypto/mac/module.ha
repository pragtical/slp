use crypto::mac;

// Import `crypto::mac` to use these exported functions.
export namespace mac {

  // Writes an input to the MAC function.
  export fn write(m: *mac, buf: const []u8) size;

  // Computes the final MAC and writes it to 'buf', which must be at least `sz`
  // bytes. Generally, each MAC implementation provides a constant which is equal
  // to the length, so you may not have to dynamically allocate this buffer.
  //
  // This function may only be called once for any given `mac` object; calling
  // it more than once will cause a runtime assertion to fail.
  //
  // After calling `sum`, you must call `finish` to securely erase sensitive
  // information stored in the MAC function state.
  export fn sum(m: *mac, buf: []u8) void;

  // Finalizes the MAC function, securely discarding any sensitive state, and
  // freeing any associated resources.
  export fn finish(m: *mac) void;

  // Returns the size of the MAC in bytes. This is consistent regardless
  // of the MAC state.
  export fn sz(m: *mac) size;

  // Returns the block size of the MAC in bytes.
  export fn bsz(m: *mac) size;

}
