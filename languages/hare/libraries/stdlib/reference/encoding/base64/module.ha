use encoding::base64;

// Import `encoding::base64` to use these exported functions.
export namespace base64 {

  // Initializes a new encoding based on the passed alphabet, which must be a
  // 64-byte ASCII string.
  export fn encoding_init(enc: *encoding, alphabet: str) void;

  // Creates a stream that encodes writes as base64 before writing them to a
  // secondary stream. Afterwards `io::close` must be called to write any
  // unwritten bytes, in case of padding. Closing this stream will not close the
  // underlying stream. After a write returns an error, the stream must not be
  // written to again or closed.
  export fn newencoder(enc: *encoding, out: io::handle) encoder;

  // Encodes a byte slice in base 64, using the given encoding, returning a slice
  // of ASCII bytes. The caller must free the return value.
  export fn encodeslice(enc: *encoding, in: []u8) ([]u8 | nomem);

  // Encodes base64 data using the given alphabet and writes it to a stream,
  // returning the number of bytes of data written (i.e. len(buf)).
  export fn encode(out: io::handle, enc: *encoding, buf: []u8) (size | io::error);

  // Encodes a byte slice in base 64, using the given encoding, returning a
  // string. The caller must free the return value.
  export fn encodestr(enc: *encoding, in: []u8) (str | nomem);

  // Creates a stream that reads and decodes base 64 data from a secondary stream.
  // This stream does not need to be closed, and closing it will not close the
  // underlying stream. If a read returns an error, the stream must not be read
  // from again.
  export fn newdecoder(enc: *encoding, in: io::handle) decoder;

  // Decodes a byte slice of ASCII-encoded base 64 data, using the given encoding,
  // returning a slice of decoded bytes. The caller must free the return value.
  export fn decodeslice(enc: *encoding, in: []u8) ([]u8 | errors::invalid | nomem);

  // Decodes a string of ASCII-encoded base 64 data, using the given encoding,
  // returning a slice of decoded bytes. The caller must free the return value.
  export fn decodestr(enc: *encoding, in: str) ([]u8 | errors::invalid | nomem);

  // Decodes base64 data from a stream using the given alphabet, returning the
  // number of bytes of bytes read (i.e. len(buf)).
  export fn decode(in: io::handle, enc: *encoding, buf: []u8) (size | io::EOF | io::error);

  // Given the length of the message, returns the size of its base64 encoding
  export fn encodedsize(sz: size) size;

  // Given the size of base64 encoded data, returns maximal length of decoded message.
  // The message may be at most 2 bytes shorter than the returned value. Input
  // size must be a multiple of 4.
  export fn decodedsize(sz: size) size;

}
