/**
 * A typed array of 64-bit unsigned integer values. The contents are initialized to 0. If the requested number of bytes could not be allocated, an exception is raised.
 */
declare class BigUint64Array {

  /**
   * The size in bytes of each element in the array.
   */
  BYTES_PER_ELEMENT: number;

  /**
   * The ArrayBuffer instance referenced by the array.
   */
  buffer: TArrayBuffer;

  /**
   * The length in bytes of the array.
   */
  byteLength: number;

  /**
   * The offset in bytes of the array.
   */
  byteOffset: number;

  /**
   * Returns the this object after copying a section of the array identified by start and end to the same array starting at position target
   */
  copyWithin(target: number, start: number, end?: number): this;

  /**
   * Yields index, value pairs for every entry in the array.
   */
  entries(): ArrayIterator<[number, bigint]>;

  /**
   * Determines whether all the members of an array satisfy the specified test.
   */
  every(predicate: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => boolean, thisArg?: any): boolean;

  /**
   * Changes all array elements from `start` to `end` index to a static `value` and returns the modified array
   */
  fill(value: bigint, start?: number, end?: number): this;

  /**
   * Returns the elements of an array that meet the condition specified in a callback function.
   */
  filter(predicate: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => any, thisArg?: any): BigUint64Array<ArrayBuffer>;

  /**
   * Returns the value of the first element in the array where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => boolean, thisArg?: any): bigint | undefined;

  /**
   * Returns the index of the first element in the array where predicate is true, and -1 otherwise.
   */
  findIndex(predicate: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => boolean, thisArg?: any): number;

  /**
   * Performs the specified action for each element in an array.
   */
  forEach(callbackfn: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => void, thisArg?: any): void;

  /**
   * Determines whether an array includes a certain element, returning true or false as appropriate.
   */
  includes(searchElement: bigint, fromIndex?: number): boolean;

  /**
   * Returns the index of the first occurrence of a value in an array, or -1 if it is not present.
   */
  indexOf(searchElement: bigint, fromIndex?: number): number;

  /**
   * Adds all the elements of an array separated by the specified separator string.
   */
  join(separator?: string): string;

  /**
   * Yields each index in the array.
   */
  keys(): ArrayIterator<number>;

  /**
   * Returns the index of the last occurrence of a value in an array, or -1 if it is not present.
   */
  lastIndexOf(searchElement: bigint, fromIndex?: number): number;

  /**
   * The length of the array.
   */
  length: number;

  /**
   * Calls a defined callback function on each element of an array, and returns an array that contains the results.
   */
  map(callbackfn: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => bigint, thisArg?: any): BigUint64Array<ArrayBuffer>;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: bigint, currentValue: bigint, currentIndex: number, array: BigUint64Array<TArrayBuffer>) => bigint): bigint;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: U, currentValue: bigint, currentIndex: number, array: BigUint64Array<TArrayBuffer>) => U, initialValue: U): U;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: bigint, currentValue: bigint, currentIndex: number, array: BigUint64Array<TArrayBuffer>) => bigint): bigint;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: U, currentValue: bigint, currentIndex: number, array: BigUint64Array<TArrayBuffer>) => U, initialValue: U): U;

  /**
   * Reverses the elements in the array.
   */
  reverse(): this;

  /**
   * Sets a value or an array of values.
   */
  set(array: ArrayLike<bigint>, offset?: number): void;

  /**
   * Returns a section of an array.
   */
  slice(start?: number, end?: number): BigUint64Array<ArrayBuffer>;

  /**
   * Determines whether the specified callback function returns true for any element of an array.
   */
  some(predicate: (value: bigint, index: number, array: BigUint64Array<TArrayBuffer>) => boolean, thisArg?: any): boolean;

  /**
   * Sorts the array.
   */
  sort(compareFn?: (a: bigint, b: bigint) => number | bigint): this;

  /**
   * Gets a new BigUint64Array view of the ArrayBuffer store for this array, referencing the elements at begin, inclusive, up to end, exclusive.
   */
  subarray(begin?: number, end?: number): BigUint64Array<TArrayBuffer>;

  /**
   * Converts the array to a string by using the current locale.
   */
  toLocaleString(locales?: string | string[], options?: Intl.NumberFormatOptions): string;

  /**
   * Returns a string representation of the array.
   */
  toString(): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): BigUint64Array<TArrayBuffer>;

  /**
   * Yields each value in the array.
   */
  values(): ArrayIterator<bigint>;

  /**
   * Prototype providing shared instance members of `BigUint64Array`. Changes can affect existing instances.
   */
  static prototype: BigUint64Array<ArrayBufferLike>;

  /**
   * Construct an instance with `new BigUint64Array(length)`.
   *
   * A typed array of 64-bit unsigned integer values. The contents are initialized to 0. If the requested number of bytes could not be allocated, an exception is raised.
   */
  constructor(length?: number);

  /**
   * Construct an instance with `new BigUint64Array(array)`.
   *
   * A typed array of 64-bit unsigned integer values. The contents are initialized to 0. If the requested number of bytes could not be allocated, an exception is raised.
   */
  constructor(array: ArrayLike<bigint> | Iterable<bigint>);

  /**
   * Construct an instance with `new BigUint64Array(buffer, byteOffset, length)`.
   *
   * A typed array of 64-bit unsigned integer values. The contents are initialized to 0. If the requested number of bytes could not be allocated, an exception is raised.
   */
  constructor(buffer: TArrayBuffer, byteOffset?: number, length?: number);

  /**
   * Construct an instance with `new BigUint64Array(buffer, byteOffset, length)`.
   *
   * A typed array of 64-bit unsigned integer values. The contents are initialized to 0. If the requested number of bytes could not be allocated, an exception is raised.
   */
  constructor(buffer: ArrayBuffer, byteOffset?: number, length?: number);

  /**
   * Construct an instance with `new BigUint64Array(array)`.
   *
   * A typed array of 64-bit unsigned integer values. The contents are initialized to 0. If the requested number of bytes could not be allocated, an exception is raised.
   */
  constructor(array: ArrayLike<bigint> | ArrayBuffer);

  /**
   * The size in bytes of each element in the array.
   */
  static BYTES_PER_ELEMENT: number;

  /**
   * Returns a new array from a set of elements.
   */
  static of(...items: bigint[]): BigUint64Array<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(arrayLike: ArrayLike<bigint>): BigUint64Array<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(arrayLike: ArrayLike<U>, mapfn: (v: U, k: number) => bigint, thisArg?: any): BigUint64Array<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(elements: Iterable<bigint>): BigUint64Array<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(elements: Iterable<T>, mapfn?: (v: T, k: number) => bigint, thisArg?: any): BigUint64Array<ArrayBuffer>;

  /**
   * Returns the item located at the specified index.
   */
  at(index: number): bigint | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: ( value: bigint, index: number, array: this, ) => value is S, thisArg?: any): S | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: ( value: bigint, index: number, array: this, ) => unknown, thisArg?: any): bigint | undefined;

  /**
   * Returns the index of the last element in the array where predicate is true, and -1 otherwise.
   */
  findLastIndex(predicate: ( value: bigint, index: number, array: this, ) => unknown, thisArg?: any): number;

  /**
   * Copies the array and returns the copy with the elements in reverse order.
   */
  toReversed(): BigUint64Array<ArrayBuffer>;

  /**
   * Copies and sorts the array.
   */
  toSorted(compareFn?: (a: bigint, b: bigint) => number): BigUint64Array<ArrayBuffer>;

  /**
   * Copies the array and inserts the given bigint at the provided index.
   */
  with(index: number, value: bigint): BigUint64Array<ArrayBuffer>;
}
