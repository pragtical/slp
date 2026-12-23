/**
 * Concat array interface. Pass to `Array.concat()` and `ReadonlyArray.concat()`.
 */
declare class ConcatArray {

  /**
   * Required length for `ConcatArray`. Pass to `Array.concat()` and `ReadonlyArray.concat()`.
   */
  length: number;

  /**
   * Adds all the elements of an array into a string, separated by the specified separator string.
   */
  join(separator?: string): string;

  /**
   * Returns a copy of a section of an array. For both start and end, a negative index can be used to indicate an offset from the end of the array. For example, -2 refers to the second to last element of the array.
   */
  slice(start?: number, end?: number): T[];
}
