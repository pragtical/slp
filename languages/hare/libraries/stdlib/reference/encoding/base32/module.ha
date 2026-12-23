use encoding::base32;

// Import `encoding::base32` to use these exported functions.
export namespace base32 {

  // Initializes a new encoding based on the passed alphabet, which must be a
  // 32-byte ASCII string.
  export fn encoding_init(enc: *encoding, alphabet: str) void;

  // Creates a stream that encodes writes as base-32 before writing them to a
  // secondary stream. The encoder stream must be closed to finalize any unwritten
  // bytes. Closing this stream will not close the underlying stream.
  export fn newencoder(enc: *encoding, out: io::handle) encoder;

  // Encodes a byte slice in base-32, using the given encoding, returning a slice
  // of ASCII bytes. The caller must free the return value.
  export fn encodeslice(enc: *encoding, in: []u8) ([]u8 | nomem);

  // Encodes a byte slice in base-32, using the given encoding, returning a
  // string. The caller must free the return value.
  export fn encodestr(enc: *encoding, in: []u8) (str | nomem);

  // Creates a stream that reads and decodes base-32 data from a secondary stream.
  // This stream does not need to be closed, and closing it will not close the
  // underlying stream.
  export fn newdecoder(enc: *encoding, in: io::handle) decoder;

  // Decodes a byte slice of ASCII-encoded base-32 data, using the given encoding,
  // returning a slice of decoded bytes. The caller must free the return value.
  export fn decodeslice(enc: *encoding, in: []u8) ([]u8 | errors::invalid | nomem);

  // Decodes a string of ASCII-encoded base-32 data, using the given encoding,
  // returning a slice of decoded bytes. The caller must free the return value.
  export fn decodestr(enc: *encoding, in: str) ([]u8 | errors::invalid | nomem);

}
