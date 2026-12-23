import ast.parser

/**
 * Parses raw Blade tokens and produces an Abstract Syntax Tree.
 *
 * @printable
 */
class Parser {

  /**
   * Import `ast.parser` and use `instance.Parser(tokens, path)`.
   * @param list[Token] tokens
   * @param string? path
   * @constructor
   */
  Parser(tokens, path) {}

  /**
   * Parses the raw source tokens passed into relevant class and
   * outputs a stream of AST objects that can be one of
   * Expr (expressions), Stmt (statements) or Decl (declarations).
   *
   * @returns ParseResult
   */
  parse() {}

}
