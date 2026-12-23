/**
 * Symbol interface. Pass to `string.match()` and `string.replace()`.
 */
declare class Symbol {

  /**
   * A method that returns the default iterator for an object. Called by the semantics of the for-of statement.
   */
  static iterator: unique symbol;

  /**
   * A reference to the prototype.
   */
  static prototype: Symbol;

  /**
   * Returns a Symbol object from the global symbol registry matching the given key if found. Otherwise, returns a new symbol with this key.
   */
  static for(key: string): symbol;

  /**
   * Returns a key from the global symbol registry matching the given Symbol if found. Otherwise, returns a undefined.
   */
  static keyFor(sym: symbol): string | undefined;

  /**
   * A method that determines if a constructor object recognizes an object as one of the constructor’s instances. Called by the semantics of the instanceof operator.
   */
  static hasInstance: unique symbol;

  /**
   * A Boolean value that if true indicates that an object should flatten to its array elements by Array.prototype.concat.
   */
  static isConcatSpreadable: unique symbol;

  /**
   * A regular expression method that matches the regular expression against a string. Called by the String.prototype.match method.
   */
  static match: unique symbol;

  /**
   * A regular expression method that replaces matched substrings of a string. Called by the String.prototype.replace method.
   */
  static replace: unique symbol;

  /**
   * A regular expression method that returns the index within a string that matches the regular expression. Called by the String.prototype.search method.
   */
  static search: unique symbol;

  /**
   * A function valued property that is the constructor function that is used to create derived objects.
   */
  static species: unique symbol;

  /**
   * A regular expression method that splits a string at the indices that match the regular expression. Called by the String.prototype.split method.
   */
  static split: unique symbol;

  /**
   * A method that converts an object to a corresponding primitive value. Called by the ToPrimitive abstract operation.
   */
  static toPrimitive: unique symbol;

  /**
   * A String value that is used in the creation of the default string description of an object. Called by the built-in method Object.prototype.toString.
   */
  static toStringTag: unique symbol;

  /**
   * An Object whose truthy properties are properties that are excluded from the 'with' environment bindings of the associated objects.
   */
  static unscopables: unique symbol;

  /**
   * A method that returns the default async iterator for an object. Called by the semantics of the for-await-of statement.
   */
  static asyncIterator: unique symbol;

  /**
   * Expose the [[Description]] internal slot of a symbol directly.
   */
  description: string | undefined;

  /**
   * A regular expression method that matches the regular expression against a string. Called by the String.prototype.matchAll method.
   */
  static matchAll: unique symbol;

  /**
   * Returns a string representation of an object.
   */
  toString(): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): symbol;
}
