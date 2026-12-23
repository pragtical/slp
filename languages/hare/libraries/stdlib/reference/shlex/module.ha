use shlex;

// Import `shlex` to use these exported functions.
export namespace shlex {

  // Quotes a shell string and writes it to the provided I/O handle.
  export fn quote(sink: io::handle, s: str) (size | io::error);

  // Quotes a shell string and returns a new string. The caller must free the
  // return value.
  export fn quotestr(s: str) (str | nomem);

  // Returns a human-friendly string for `syntaxerr`.
  export fn strerror(err: syntaxerr) str;

  // Splits a string of arguments according to shell quoting. The result must be
  // freed using `strings::freeall` when the caller is done processing it.
  export fn split(in: const str) ([]str | syntaxerr | nomem);

}
