use glob;

// Import `glob` to use these exported functions.
export namespace glob {

  // Converts a `failure` into a human-friendly string. The result is statically
  // allocated.
  export fn strerror(err: failure) str;

  // Returns a generator of pathnames matching a pattern. The result must be
  // freed using `finish`.
  export fn glob(pattern: str, flags: flag = flag::NONE) (generator | nomem);

  // Frees all memory allocated by the generator.
  export fn finish(gen: *generator) void;

  // Returns a generated pathname. The returned string is valid until `next`
  // is called again. If, during the search, a directory is encountered that
  // cannot be opened or read, a `failure` object is returned instead. If an
  // error is returned, the generator should be considered invalid and cannot be
  // used again, only freed using `finish`.
  export fn next(gen: *generator) (str | done | failure | nomem);

}
