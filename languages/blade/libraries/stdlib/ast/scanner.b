import ast.scanner

/**
 * Blade source code scanner.
 *
 * @printable
 */
class Scanner {

  /**
   * Reports if an error was encountered in the scaner.
   *
   * @type bool
   * @readonly
   */
  var has_error

  /**
   * The string to being scanned.
   *
   * @type string
   * @readonly
   */
  var source

  /**
   * Import `ast.scanner` and use `instance.Scanner(source, file)`.
   * @param string source
   * @constructor
   */
  Scanner(source, file) {}

  /**
   * Scans the source and returns a list of tokens.
   *
   * @returns list[Token]
   */
  scan() {}

}
