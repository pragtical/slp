import ast

/**
 * Parses a given source code and outputs Blade AST objects.
 *
 * @param string source
 * @param string? path
 * @returns [[ast.ParseResult]]
 */
def parse(source, path) {}

/**
 * Parses the given file and outputs Blade AST objects.
 *
 * @param {file|string} source
 * @returns [[ast.ParseResult]]
 */
def parse_file(source) {}

/**
 * Parses the give source code and outputs a JSON representation of
 * it's AST structure.
 *
 * @param string source
 * @param string? path
 * @returns string
 */
def json(source, path) {}
