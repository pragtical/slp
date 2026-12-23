use crypto::chachapoly;

// Import `crypto::chachapoly` to use these exported functions.
export namespace chachapoly {

  // Create a stream that must be initialised by `init` or `xinit`. The user
  // must call `io::close` when they are done using the stream to securly erase
  // secret information stored in the stream state.
  export fn chachapoly() stream;

  // Initialises the stream as Chacha20-Poly1305. Encrypts to or decrypts from
  // 'h'. 'nonce' must be a random value that will only be used once. Additional
  // data can be passed as 'ad'.
  export fn init(s: *stream, h: io::handle, key: const []u8, nonce: const []u8, ad: const []u8...) void;

  // Initialise the stream as XChacha20-Poly1305. Encrypts to or decrypts from
  // 'h'. 'nonce' must be a random value that will only be used once. Additional
  // data can be passed as 'ad'.
  export fn xinit(s: *stream, h: io::handle, key: const []u8, nonce: const []u8, ad: const []u8...) void;

  // Finishes encryption and writes the authentication code to 'tag'. After
  // calling seal, the user must not write any more data to the stream.
  export fn seal(s: *stream, tag: []u8) void;

  // Verifies the authentication tag against the decrypted data. Must be called
  // after reading all data from the stream to ensure that the data was not
  // modified. If the data was modified, `errors::invalid` will be returned and
  // the data must not be trusted.
  export fn verify(s: *stream, tag: []u8) (void | errors::invalid);

}
