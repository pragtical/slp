use unix::resolvconf;

// Import `unix::resolvconf` to use these exported functions.
export namespace resolvconf {

  // Converts an `error` into a human-friendly representation.
  export fn strerror(err: error) const str;

  // Reads /etc/resolv.conf (or the platform-specific equivalent path) and returns
  // the configuration therein. If the file does not exist, or is poorly
  // formatted, returns the default resolver configuration.
  export fn load() *config;

  // Reads an /etc/resolv.conf-formatted file from the provided I/O handle. Use
  // `next` to enumerate directives from the file and pass the return value to
  // `finish` to free resources associated with the reader.
  export fn read(in: io::handle) reader;

  // Frees resources associated with a `reader`.
  export fn finish(rd: *reader) void;

  // Reads the next `parameter` from a resolv.conf `reader`. The return value
  // is borrowed from the `reader`.
  export fn next(rd: *reader) (parameter | io::EOF | nomem | error);

}
