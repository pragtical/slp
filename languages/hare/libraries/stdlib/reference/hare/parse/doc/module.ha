use hare::parse::doc;

// Import `hare::parse::doc` to use these exported functions.
export namespace doc {

  // Parses a haredoc document from a `bufio::scanner`. 'start' is the location
  // of the top-left corner of the document, for accurate locations in error
  // messages (e.g. declaration documentation starts at col=3; READMEs start at
  // col=1).
  export fn parse(sc: *bufio::scanner, start: lex::location) (doc | lex::error);

  // Frees resources associated with a `doc`.
  export fn freeall(doc: doc) void;

}
