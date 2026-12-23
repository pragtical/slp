use encoding::hex;

// Import `encoding::hex` to use these exported functions.
export namespace hex {

  // Creates a stream that encodes writes as lowercase hexadecimal before writing
  // them to a secondary stream. Closing this stream will not close the underlying
  // stream.
  export fn newencoder(out: io::handle) encoder;

  // Encodes a byte slice as a hexadecimal string and returns it. The caller must
  // free the return value.
  export fn encodestr(in: []u8) (str | nomem);

  // Encodes a byte slice as a hexadecimal string and writes it to an
  // `io::handle`.
  export fn encode(out: io::handle, in: []u8) (size | io::error);

  // Creates a stream that reads and decodes hexadecimal data from a secondary
  // stream.  This stream does not need to be closed, and closing it will not
  // close the underlying stream.
  export fn newdecoder(in: io::handle) decoder;

  // Decodes a string of hexadecimal bytes into a byte slice. The caller must free
  // the return value.
  export fn decodestr(s: str) ([]u8 | errors::invalid | nomem);

  // Outputs a dump of hex data alongside the offset and an ASCII representation
  // (if applicable).
  //
  // Example output:
  //
  // 00000000  7f 45 4c 46 02 01 01 00  00 00 00 00 00 00 00 00  |.ELF............|
  // 00000010  03 00 3e 00 01 00 00 00  80 70 01 00 00 00 00 00  |..>......p......|
  //
  // If the addr parameter is provided, the address column will start from this
  // address (but the data slice will still be printed from index 0).
  export fn dump(out: io::handle, data: []u8, addr: u64 = 0) (void | io::error);

}
