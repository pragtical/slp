/**
 * Extends `Array` with reg exp match array behavior. Pass to `string.match()`.
 */
declare class RegExpMatchArray extends Array {

  /**
   * Groups for `RegExpMatchArray`. Read the property as `{ [key: string]: string; }`.
   */
  groups: { [key: string]: string; };

  /**
   * Optional indices for `RegExpMatchArray`. Pass to `string.match()`.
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
