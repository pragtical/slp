use unix::hosts;

// Import `unix::hosts` to use these exported functions.
export namespace hosts {

  // Converts an `error` to a human-friendly representation.
  export fn strerror(err: error) const str;

  // Read from an /etc/hosts-formatted file. Call `next` to enumerate entries
  // and `finish` to free state associated with the `reader`.
  export fn read(in: io::handle) reader;

  // Frees resources associated with a `reader`.
  export fn finish(rd: *reader) void;

  // Returns the next host line as a `host` type. The host value is borrowed
  // from the `reader`; see `host_dup` to extend its lifetime.
  export fn next(rd: *reader) (host | done | nomem | error);

  // Looks up a slice of addresses from /etc/hosts. The caller must free the
  // return value.
  export fn lookup(name: const str) ([]ip::addr | nomem | error);

  // Duplicates a `host` value.
  export fn host_dup(src: *host) (host | nomem);

  // Frees resources associated with a `host`.
  export fn host_finish(host: *host) void;

}
