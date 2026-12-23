use crypto::poly1305;

// Import `crypto::poly1305` to use these exported functions.
export namespace poly1305 {

  // Creates a `crypto::mac::mac` that computes the poly1305 MAC. It needs to
  // be initialised using `init`. Like the other MACs it needs to be finished
  // using `crypto::mac::finish` after use.
  export fn poly1305() state;

  // Initialises the MAC with given one time key.
  export fn init(p: *state, key: *key) void;

}
