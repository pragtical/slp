use hare::lex;

// Import `hare::lex` to use these exported functions.
export namespace lex {

  // Returns a human-friendly string for a given error. The result is statically
  // allocated.
  export fn strerror(err: error) const str;

  // Initializes a new lexer for the given `bufio::scanner`. The path is
  // borrowed and must remain valid for the lifetime of the lexer. The user must
  // free resources associated with the lexer using `finish` after use.
  export fn init(in: *bufio::scanner, path: str, flags: flag = flag::NONE) lexer;

  // Frees resources associated with a `lexer`
  export fn finish(lex: *lexer) void;

  // Saves the state of a `lexer`, to be restored later with `restore`. The
  // underlying I/O source must be seekable.
  export fn save(lex: *lexer) (restore_point | io::error);

  // Restores a lexer to a state previously recorded with `save`.
  export fn restore(lex: *lexer, rp: *restore_point) (void | io::error);

  // Registers an annotation callback with this lexer for the given identifier.
  // The id is borrowed for the lifetime of the lexer. Unregistered annotations
  // are silently discarded by the lexer.
  export fn register_annotation(lex: *lexer, id: []str, cb: *annotatefn, user: nullable *opaque) void;

  // Returns, and resets, the current value of the comment buffer.
  //
  // The empty string is returned if the buffer is unset or if `flag::COMMENTS`
  // was not enabled for this lexer.
  export fn comment(lex: *lexer) str;

  // Returns the next token from the lexer.
  export fn lex(lex: *lexer) (token | error);

  // Unlex a single token. The next call to `lex` will return this token. Only one
  // unlex is supported at a time; you must call `lex` before calling `unlex`
  // again.
  export fn unlex(lex: *lexer, tok: token) void;

  // The lexer's current location.
  export fn mkloc(lex: *lexer) location;

  // The location of the previous rune.
  export fn prevloc(lex: *lexer) location;

  // Builds a lexer syntax error from a location and a reason string.
  export fn syntaxerr(loc: location, why: str) error;

  // Converts a token to its string representation.
  export fn tokstr(tok: token) const str;

}
