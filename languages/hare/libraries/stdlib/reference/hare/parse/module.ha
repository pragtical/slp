use hare::parse;

// Import `hare::parse` to use these exported functions.
export namespace parse {

  // Parses a command-line definition
  export fn define(lexer: *lex::lexer) (ast::decl_const | error);

  // Parses a declaration.
  export fn decl(lexer: *lex::lexer) (ast::decl | error);

  // Parses the declarations for a sub-unit.
  export fn decls(lexer: *lex::lexer) ([]ast::decl | error);

  // Parses an initializer.
  export fn initializer(lexer: *lex::lexer) (ast::expr | error);

  // Parses an expression.
  export fn expr(lexer: *lex::lexer) (ast::expr | error);

  // Parses a single identifier, possibly with a trailing ::, i.e. 'foo::bar::'.
  // Returns the identifier and whether there's a trailing ::.
  export fn ident_trailing(lexer: *lex::lexer) ((ast::ident, bool) | error);

  // Parses a single identifier, i.e. 'foo::bar::baz'.
  export fn ident(lexer: *lex::lexer) (ast::ident | error);

  // A convenience function which parses an identifier from a string, so the
  // caller needn't provide a lexer instance.
  export fn identstr(in: str) (ast::ident | error);

  // Parses the import list for a sub-unit
  export fn imports(lexer: *lex::lexer) ([]ast::import | error);

  // Convert an error into a human-friendly string. The result may be statically
  // allocated.
  export fn strerror(err: error) const str;

  // Requires the next token to have a matching ltok. Returns that token, or an
  // error.
  export fn want(lexer: *lex::lexer, want: lex::ltok...) (lex::token | error);

  // Looks for a matching ltok from the lexer, and if not present, unlexes the
  // token and returns void. If found, the token is consumed from the lexer and is
  // returned.
  export fn try(lexer: *lex::lexer, want: lex::ltok...) (lex::token | error | void);

  // Looks for a matching ltok from the lexer, unlexes the token, and returns
  // it; or void if it was not an ltok.
  export fn peek(lexer: *lex::lexer, want: lex::ltok...) (lex::token | error | void);

  // Returns a syntax error if cond is false and void otherwise
  export fn synassert(loc: lex::location, cond: bool, msg: str) (void | error);

  // Parses a type, e.g. '[]int'.
  export fn _type(lexer: *lex::lexer) (ast::_type | error);

  // Parses an entire subunit (i.e. one Hare source file).
  export fn subunit(lexer: *lex::lexer) (ast::subunit | error);

}
