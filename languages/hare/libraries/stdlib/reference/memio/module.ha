use memio;

// Import `memio` to use these exported functions.
export namespace memio {

  // Appends zero or more strings to an `io::handle`. The output needn't be a
  // memio stream, but it's generally more efficient if it is. Returns the number
  // of bytes written, or an error.
  export fn concat(out: io::handle, strs: str...) (size | io::error);

  // Joins several strings together by a delimiter and writes them to a handle.
  // The output needn't be a memio stream, but it's generally more efficient if it
  // is. Returns the number of bytes written, or an error.
  export fn join(out: io::handle, delim: str, strs: str...) (size | io::error);

  // Appends zero or more strings to an `io::handle`, in reverse order. The
  // output needn't be a memio stream, but it's generally more efficient if it is.
  // Returns the number of bytes written, or an error.
  export fn rconcat(out: io::handle, strs: str...) (size | io::error);

  // Joins several strings together by a delimiter and writes them to a handle, in
  // reverse order. The output needn't be a memio stream, but it's generally more
  // efficient if it is. Returns the number of bytes written, or an error.
  export fn rjoin(out: io::handle, delim: str, strs: str...) (size | io::error);

  // Appends a rune to a stream.
  export fn appendrune(out: io::handle, r: rune) (size | io::error);

  // Creates a stream for a fixed, caller-supplied buffer. Seeking a stream will
  // cause subsequent writes to overwrite existing contents of the buffer.
  // Writes return an error if they would exceed the buffer's capacity. The
  // stream doesn't have to be closed.
  export fn fixed(in: []u8, flags: flag = flag::NONE) stream;

  // Creates an `io::stream` which dynamically allocates a buffer to store
  // writes into. Seeking the stream and reading will read the written data.
  // Calling `io::close` on this stream will free the buffer. If a stream's
  // data is referenced via `buffer`, the stream shouldn't be closed as
  // long as the data is used.
  export fn dynamic(flags: flag = flag::NONE) stream;

  // Like `dynamic`, but takes an existing slice as input. Writes will
  // overwrite the buffer and reads consume bytes from the initial buffer.
  // Ownership of the provided slice is transferred to the returned `stream`.
  // Calling `io::close` will free the buffer.
  export fn dynamic_from(in: []u8, flags: flag = flag::NONE) stream;

  // Returns a stream's buffer, up to the current cursor position.
  // `io::seek` to the end first in order to return the entire buffer.
  // The return value is borrowed from the input.
  export fn buffer(in: *stream) []u8;

  // Returns a stream's buffer, up to the current cursor position, as a string.
  // `io::seek` to the end first in order to return the entire buffer.
  // The return value is borrowed from the input.
  export fn string(in: *stream) (str | utf8::invalid);

  // A convenience function that sets the read-write cursor to zero, so that
  // the buffer can be overwritten and reused.
  export fn reset(in: *stream) void;

  // Reads data from a `dynamic` or `fixed` stream and returns a slice
  // borrowed from the internal buffer.
  export fn borrowedread(st: *stream, amt: size) ([]u8 | io::EOF);

}
