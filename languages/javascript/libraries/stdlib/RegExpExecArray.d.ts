/**
 * Extends `Array` with reg exp exec array behavior. Returned by `RegExp.exec()` and `string.matchAll()`.
 */
declare class RegExpExecArray extends Array {

  /**
   * Groups for `RegExpExecArray`. Read the property as `{ [key: string]: string; }`.
   */
  groups: { [key: string]: string; };

  /**
   * Optional indices for `RegExpExecArray`. Returned by `RegExp.exec()` and `string.matchAll()`.
   */
  indices: RegExpIndicesArray;

  /**
   * The index of the search at which the result was found.
   */
  index: number;

  /**
   * A copy of the search string.
   */
  input: string;
}
