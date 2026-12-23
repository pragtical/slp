use crypto::blowfish;

// Import `crypto::blowfish` to use these exported functions.
export namespace blowfish {

  // Initializes a new Blowfish cipher. The user should must call `init` or
  // `init_salt` prior to use, then may use `crypto::cipher::encrypt` et al.
  // The user must call `finish` when they are done using the stream to securely
  // erase secret information stored in the stream state.
  export fn new() state;

  // Performs key expansion for a Blowfish cipher.
  export fn init(c: *state, key: []u8) void;

  // Performs salted key expansion for a Blowfish cipher.
  export fn init_salt(c: *state, key: []u8, salt: []u8) void;

}
