import ast.interface

/**
 * Represents the result of an ast parse operation.
 *
 * @printable
 * @serializable
 * @iterable
 */
class ParseResult {

  /**
   * Import `ast.interface` and use `instance.ParseResult(path)`.
   * @param string path
   * @constructor
   */
  ParseResult(path) {}

  /**
   * Adds a new item to the parse result
   *
   * @param Expr|Decl|Defn|Stmt item
   */
  append(item) {}

  /**
   * Returns the length of items in the parsed result.
   *
   * @returns number
   */
  length() {}

  /**
   * Returns the item at the given ParseResult index or throws exception if out of range.
   *
   * @param int index
   * @returns Expr|Decl|Defn|Stmt
   */
  get(index) {}

  /**
   * Returns the items in the ParseResult as a list object.
   *
   * @returns list[Expr|Decl|Defn|Stmt]
   */
  to_list() {}

}
