use encoding::pem;

// Import `encoding::pem` to use these exported functions.
export namespace pem {

  // Creates a new PEM decoder. The caller must either read it until it returns
  // `io::EOF`, or call `finish` to free state associated with the parser.
  export fn newdecoder(in: io::handle) decoder;

  // Frees state associated with this `decoder`.
  export fn finish(dec: *decoder) void;

  // Converts an I/O error returned from a PEM decoder into a human-friendly
  // string.
  export fn strerror(err: io::error) const str;

  // Finds the next PEM boundary in the stream, ignoring any non-PEM data, and
  // returns the label and a `pemdecoder` from which the encoded data may be
  // read, or `io::EOF` if no further PEM boundaries are found. The user must
  // completely read the pemdecoder until it returns `io::EOF` before calling
  // `next` again.
  //
  // The label returned by this function is borrowed from the decoder state and
  // does not contain "-----BEGIN " or "-----".
  export fn next(dec: *decoder) ((str, pemdecoder) | io::EOF | io::error);

  // Creates a new PEM encoder stream. The stream has to be closed to write the
  // trailer.
  export fn newencoder(label: str, s: io::handle) (pemencoder | io::error);

}
