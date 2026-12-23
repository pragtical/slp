use bufio;

// Import `bufio` to use these exported functions.
export namespace bufio {

  // Creates a new `scanner` which will allocate and maintain a read buffer for
  // efficient reading of a handle. The scanner will read ahead only up to maxread
  // bytes, which defaults to `types::SIZE_MAX` if no limit is required. The
  // user must free resources associated with the scanner using `finish` after
  // use.
  //
  // Reads from the scanner will return `errors::overflow` if maxread is
  // reached.
  export fn newscanner(src: io::handle, maxread: size = types::SIZE_MAX, opts: scan_options = scan_options::DEFAULT) scanner;

  // Creates a new `scanner` using a user-provided buffer. The scanner will
  // return `errors::overflow` if the buffer length is reached, but will not
  // perform any allocations. The user should not call `finish` after use unless
  // they wish to free the underlying buffer through bufio.
  export fn newscanner_buf(src: io::handle, buffer: []u8, opts: scan_options = scan_options::DEFAULT) scanner;

  // Frees resources associated with a `scanner`. Does not close the underlying
  // I/O handle.
  export fn finish(scan: *scanner) void;

  // Reads one byte from a `scanner`.
  export fn scan_byte(scan: *scanner) (u8 | io::EOF | io::error);

  // Reads the next token from a `scanner`, delimited by delim. The delimiter is
  // read from the source handle but not included in the returned slice. The
  // return value is borrowed from the internal scanner buffer, which is
  // invalidated during subsequent operations which use this scanner.
  export fn scan_bytes(scan: *scanner, delim: (u8 | []u8)) ([]u8 | io::EOF | io::error);

  // Reads one rune from a `scanner`.
  export fn scan_rune(scan: *scanner) (rune | io::EOF | io::error | utf8::invalid);

  // Scans a string of text from a `scanner` up to some delimiter. The delimiter
  // is read from the source handle but not included in the returned string. The
  // return value is borrowed from the internal scanner buffer, which is
  // invalidated during subsequent operations which use this scanner.
  export fn scan_string(scan: *scanner, delim: str) (const str | io::EOF | io::error | utf8::invalid);

  // Scans the next line of text from a `scanner`. The return value is borrowed
  // from the internal scanner buffer, which is invalidated during subsequent
  // operations which use this scanner.
  export fn scan_line(scan: *scanner) (const str | io::EOF | io::error | utf8::invalid);

  // Returns the internal scanner buffer, which contains all bytes read ahead by
  // the scanner up to this point.
  export fn scan_buffer(scan: *scanner) []u8;

  // Reads a single byte from an `io::handle`.
  export fn read_byte(h: io::handle) (u8 | io::EOF | io::error);

  // Reads a slice of bytes until the delimiter. Delimiter is not included but
  // it is read from the handle. The return value must be freed by the caller.
  export fn read_tok(h: io::handle, delim: u8...) ([]u8 | io::EOF | io::error);

  // Reads a slice of bytes until a newline character (\n, 0x0A). Newline itself
  // is not included but it is read from the handle. The return value must be
  // freed by the caller.
  export fn read_line(h: io::handle) ([]u8 | io::EOF | io::error);

  // Reads a rune from a UTF-8 stream.
  export fn read_rune(h: io::handle) (rune | utf8::invalid | io::EOF | io::error);

  // Creates a stream which buffers reads and writes for the underlying stream.
  // This is generally used to improve performance of small reads/writes for
  // sources where I/O operations are costly, such as if they invoke a syscall or
  // take place over the network.
  //
  // The caller should supply one or both of a read and write buffer as a slice of
  // the desired buffer, or empty slices if read or write functionality is
  // disabled. The same buffer may not be used for both reads and writes.
  //
  // let rbuf: [os::BUFSZ]u8 = @undefined;
  // let wbuf: [os::BUFSZ]u8 = @undefined;
  // let buffered = bufio::init(source, rbuf, wbuf);
  export fn init(src: io::handle, rbuf: []u8, wbuf: []u8, flags: flag = flag::NONE) stream;

  // Flushes pending writes to the underlying stream.
  export fn flush(s: io::handle) (void | io::error);

  // Sets the list of bytes which will cause the stream to flush when written. By
  // default, the stream will flush when a newline (\n) is written.
  export fn setflush(s: io::handle, b: []u8) void;

  // "Unreads" a slice of bytes, such that the next call to "read" will return
  // these bytes before reading any new data from the underlying source. The
  // unread data must fit into the read buffer's available space. The amount of
  // data which can be unread before the user makes any reads from a buffered
  // stream is equal to the length of the read buffer, and otherwise it is equal
  // to the length of the return value of the last call to `io::read` using this
  // buffered stream. Attempting to unread more data than can fit into the read
  // buffer will abort the program.
  export fn unread(s: io::handle, buf: []u8) void;

  // Unreads a rune; see `unread`.
  export fn unreadrune(s: io::handle, rn: rune) void;

  // Returns true if an `io::handle` is a `stream`.
  export fn isbuffered(in: io::handle) bool;

}
