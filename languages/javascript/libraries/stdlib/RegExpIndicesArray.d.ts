/**
 * Extends `Array` with reg exp indices array behavior. Members include `groups`.
 */
declare class RegExpIndicesArray extends Array {

  /**
   * Groups for `RegExpIndicesArray`. Read the property as `{ [key: string]: [number, number]; }`.
   */
  groups: { [key: string]: [number, number]; };
}
