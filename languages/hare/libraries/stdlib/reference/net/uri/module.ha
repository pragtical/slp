use net::uri;

// Import `net::uri` to use these exported functions.
export namespace uri {

  // Writes a formatted `uri` to an `io::handle`. Returns the number of bytes
  // written.
  export fn fmt(out: io::handle, u: *const uri) (size | io::error);

  // Formats a `uri` into a string. The result must be freed by the caller.
  export fn string(u: *const uri) (str | nomem);

  // Parses a URI string into `uri` structure. The return value must be freed
  // using `finish`.
  export fn parse(in: str) (uri | invalid | nomem);

  // Initializes a decoder for a query string. Use `query_next` to walk it. The
  // caller must call `query_finish` once they're done using it.
  export fn decodequery(q: const str) query_decoder;

  // Frees resources associated with the `query_decoder`.
  export fn query_finish(dec: *query_decoder) void;

  // Retrieves the next (key, value) pair from the query. The return value is
  // borrowed from the decoder and will be replaced on the next call, use
  // `strings::dup` to extend its lifetime.
  export fn query_next(dec: *query_decoder) ((str, str) | invalid | nomem | void);

  // Encodes (key, value) pairs into a URI query string. The result must be
  // freed by the caller.
  export fn encodequery(pairs: [](str, str)) (str | nomem);

  // Duplicates a `uri`.
  export fn dup(u: *uri) (uri | nomem);

  // Frees resources associated with a `uri`.
  export fn finish(u: *uri) void;

}
