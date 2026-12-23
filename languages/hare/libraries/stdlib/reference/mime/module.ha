use mime;

// Import `mime` to use these exported functions.
export namespace mime {

  // Frees a `mimetype` and all resources associated with it.
  export fn mimetype_free(m: *mimetype) void;

  // Registers a Media Type and its extensions in the internal MIME database. This
  // function is designed to be used by @init functions for modules which
  // implement new Media Types. The input is expected to be statically allocated
  // and is never freed.
  export fn register(mime: *mimetype...) (void | nomem);

  // Looks up a Media Type based on the mime type string, returning null if
  // unknown. The return value is borrowed from the global database.
  export fn lookup_mime(mime: str) const nullable *mimetype;

  // Looks up a Media Type based on a file extension, with or without the leading
  // '.' character, returning null if unknown. The return value is borrowed from
  // the global database.
  export fn lookup_ext(ext: str) const nullable *mimetype;

  // Returns a human-friendly string for `syntax`.
  export fn strerror(err: syntax) str;

  // Parses a Media Type, returning a tuple of the content type (e.g.
  // "text/plain") and a parameter parser object, or `syntax` if the input
  // cannot be parsed.
  //
  // To enumerate the Media Type parameter list, pass the type_params object into
  // `next_param`. If you do not need the parameter list, you can safely discard
  // the object. Note that any format errors following the ";" token will not
  // cause `syntax` to be returned unless `next_param` is used to enumerate
  // all of the parameters.
  export fn parse(in: str) ((str, type_params) | syntax);

  // Returns the next parameter as a (key, value) tuple from a `type_params`
  // object that was prepared via `parse`, done if there are no remaining
  // parameters, and `syntax` if a syntax error was encountered.
  export fn next_param(in: *type_params) ((str, str) | done | syntax);

}
