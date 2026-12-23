use net::dns;

// Import `net::dns` to use these exported functions.
export namespace dns {

  // Decodes a DNS message, heap allocating the resources necessary to represent
  // it in Hare's type system. The caller must use `message_free` to free the
  // return value.
  export fn decode(buf: []u8) (*message | format | nomem);

  // Encodes a DNS message, returning its size, or an error.
  export fn encode(buf: []u8, msg: *message) (size | error);

  // Converts an error into a human-friendly string. The result may be statically
  // allocated.
  export fn strerror(err: error) const str;

  // Performs a DNS query using the provided list of DNS servers. The caller must
  // free the return value with `message_free`.
  //
  // If no DNS servers are provided, the system default servers (if any) are used.
  export fn query(query: *message, servers: ip::addr...) (*message | error | nomem);

  // Converts a human-readable domain name (e.g. "example.org") into a DNS-ready
  // name slice (e.g. ["example", "org"]). The slice returned must be freed by the
  // caller, but the members of the slice themselves are borrowed from the input.
  export fn parse_domain(in: str) ([]str | nomem);

  // Converts a DNS name slice (e.g. ["example", "org"]) into a human-readable
  // domain name (e.g. "example.org"). The return value must be freed by the
  // caller.
  export fn unparse_domain(in: []str) (str | nomem);

  // Frees a `message` and the resources associated with it.
  export fn message_free(msg: *message) void;

}
