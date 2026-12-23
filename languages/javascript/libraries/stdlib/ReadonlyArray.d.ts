/**
 * Readonly array interface. Pass to `SubtleCrypto.generateKey()` and `SubtleCrypto.importKey()`.
 */
declare class ReadonlyArray {

  /**
   * Returns the value of the first element in the array where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: T, index: number, obj: readonly T[]) => value is S, thisArg?: any): S | undefined;

  /**
   * Returns the value of the first element in the array where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: T, index: number, obj: readonly T[]) => unknown, thisArg?: any): T | undefined;

  /**
   * Returns the index of the first element in the array where predicate is true, and -1 otherwise.
   */
  findIndex(predicate: (value: T, index: number, obj: readonly T[]) => unknown, thisArg?: any): number;

  /**
   * Returns a string representation of an array. The elements are converted to string using their toLocaleString methods.
   */
  toLocaleString(locales: string | string[], options?: Intl.NumberFormatOptions & Intl.DateTimeFormatOptions): string;

  /**
   * Returns an iterable of key, value pairs for every entry in the array
   */
  entries(): ArrayIterator<[number, T]>;

  /**
   * Returns an iterable of keys in the array
   */
  keys(): ArrayIterator<number>;

  /**
   * Returns an iterable of values in the array
   */
  values(): ArrayIterator<T>;

  /**
   * Determines whether an array includes a certain element, returning true or false as appropriate.
   */
  includes(searchElement: T, fromIndex?: number): boolean;

  /**
   * Calls a defined callback function on each element of an array. Then, flattens the result into a new array. This is identical to a map followed by flat with depth 1.
   */
  flatMap(callback: (this: This, value: T, index: number, array: T[]) => U | ReadonlyArray<U>, thisArg?: This): U[];

  /**
   * Returns a new array with all sub-array elements concatenated into it recursively up to the specified depth.
   */
  flat(this: A, depth?: D): FlatArray<A, D>[];

  /**
   * Returns the item located at the specified index.
   */
  at(index: number): T | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: (value: T, index: number, array: readonly T[]) => value is S, thisArg?: any): S | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: (value: T, index: number, array: readonly T[]) => unknown, thisArg?: any): T | undefined;

  /**
   * Returns the index of the last element in the array where predicate is true, and -1 otherwise.
   */
  findLastIndex(predicate: (value: T, index: number, array: readonly T[]) => unknown, thisArg?: any): number;

  /**
   * Copies the array and returns the copied array with all of its elements reversed.
   */
  toReversed(): T[];

  /**
   * Copies and sorts the array.
   */
  toSorted(compareFn?: (a: T, b: T) => number): T[];

  /**
   * Copies an array and removes elements while, if necessary, inserting new elements in their place, returning the remaining elements.
   */
  toSpliced(start: number, deleteCount: number, ...items: T[]): T[];

  /**
   * Copies an array and removes elements while returning the remaining elements.
   */
  toSpliced(start: number, deleteCount?: number): T[];

  /**
   * Copies an array, then overwrites the value at the provided index with the given value. If the index is negative, then it replaces from the end of the array
   */
  with(index: number, value: T): T[];

  /**
   * Gets the length of the array. This is a number one higher than the highest element defined in an array.
   */
  length: number;

  /**
   * Returns a string representation of an array.
   */
  toString(): string;

  /**
   * Returns a string representation of an array. The elements are converted to string using their toLocaleString methods.
   */
  toLocaleString(): string;

  /**
   * Combines two or more arrays.
   */
  concat(...items: ConcatArray<T>[]): T[];

  /**
   * Combines two or more arrays.
   */
  concat(...items: (T | ConcatArray<T>)[]): T[];

  /**
   * Adds all the elements of an array separated by the specified separator string.
   */
  join(separator?: string): string;

  /**
   * Returns a section of an array.
   */
  slice(start?: number, end?: number): T[];

  /**
   * Returns the index of the first occurrence of a value in an array.
   */
  indexOf(searchElement: T, fromIndex?: number): number;

  /**
   * Returns the index of the last occurrence of a specified value in an array.
   */
  lastIndexOf(searchElement: T, fromIndex?: number): number;

  /**
   * Determines whether all the members of an array satisfy the specified test.
   */
  every(predicate: (value: T, index: number, array: readonly T[]) => value is S, thisArg?: any): this is readonly S[];

  /**
   * Determines whether all the members of an array satisfy the specified test.
   */
  every(predicate: (value: T, index: number, array: readonly T[]) => unknown, thisArg?: any): boolean;

  /**
   * Determines whether the specified callback function returns true for any element of an array.
   */
  some(predicate: (value: T, index: number, array: readonly T[]) => unknown, thisArg?: any): boolean;

  /**
   * Performs the specified action for each element in an array.
   */
  forEach(callbackfn: (value: T, index: number, array: readonly T[]) => void, thisArg?: any): void;

  /**
   * Calls a defined callback function on each element of an array, and returns an array that contains the results.
   */
  map(callbackfn: (value: T, index: number, array: readonly T[]) => U, thisArg?: any): U[];

  /**
   * Returns the elements of an array that meet the condition specified in a callback function.
   */
  filter(predicate: (value: T, index: number, array: readonly T[]) => value is S, thisArg?: any): S[];

  /**
   * Returns the elements of an array that meet the condition specified in a callback function.
   */
  filter(predicate: (value: T, index: number, array: readonly T[]) => unknown, thisArg?: any): T[];

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: readonly T[]) => T): T;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: readonly T[]) => T, initialValue: T): T;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: U, currentValue: T, currentIndex: number, array: readonly T[]) => U, initialValue: U): U;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: readonly T[]) => T): T;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: readonly T[]) => T, initialValue: T): T;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: U, currentValue: T, currentIndex: number, array: readonly T[]) => U, initialValue: U): U;
}
