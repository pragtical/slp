import ast.exception

/**
 * Exception raised for errors during parsing.
 */
class ParseException < Exception {

  /**
   * Import `ast.exception` and use `instance.ParseException(message, token)`.
   * @param string message
   * @param Token token
   * @constructor
   */
  ParseException(message, token) {}

}
