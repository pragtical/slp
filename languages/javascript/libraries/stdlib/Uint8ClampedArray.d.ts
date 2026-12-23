/**
 * A typed array of 8-bit unsigned integer (clamped) values. The contents are initialized to 0. If the requested number of bytes could not be allocated an exception is raised.
 */
declare class Uint8ClampedArray {

  /**
   * Converts a number to a string by using the current locale.
   */
  toLocaleString(locales: string | string[], options?: Intl.NumberFormatOptions): string;

  /**
   * Returns an array of key, value pairs for every entry in the array
   */
  entries(): ArrayIterator<[number, number]>;

  /**
   * Returns an list of keys in the array
   */
  keys(): ArrayIterator<number>;

  /**
   * Returns an list of values in the array
   */
  values(): ArrayIterator<number>;

  /**
   * Construct an instance with `new Uint8ClampedArray(elements)`.
   */
  constructor(elements: Iterable<number>);

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(elements: Iterable<number>): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(elements: Iterable<T>, mapfn?: (v: T, k: number) => number, thisArg?: any): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Determines whether an array includes a certain element, returning true or false as appropriate.
   */
  includes(searchElement: number, fromIndex?: number): boolean;

  /**
   * Construct an instance with `new Uint8ClampedArray()`.
   */
  constructor();

  /**
   * Returns the item located at the specified index.
   */
  at(index: number): number | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: ( value: number, index: number, array: this, ) => value is S, thisArg?: any): S | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: ( value: number, index: number, array: this, ) => unknown, thisArg?: any): number | undefined;

  /**
   * Returns the index of the last element in the array where predicate is true, and -1 otherwise.
   */
  findLastIndex(predicate: ( value: number, index: number, array: this, ) => unknown, thisArg?: any): number;

  /**
   * Copies the array and returns the copy with the elements in reverse order.
   */
  toReversed(): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Copies and sorts the array.
   */
  toSorted(compareFn?: (a: number, b: number) => number): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Copies the array and inserts the given number at the provided index.
   */
  with(index: number, value: number): Uint8ClampedArray<ArrayBuffer>;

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
   * Determines whether all the members of an array satisfy the specified test.
   */
  every(predicate: (value: number, index: number, array: this) => unknown, thisArg?: any): boolean;

  /**
   * Changes all array elements from `start` to `end` index to a static `value` and returns the modified array
   */
  fill(value: number, start?: number, end?: number): this;

  /**
   * Returns the elements of an array that meet the condition specified in a callback function.
   */
  filter(predicate: (value: number, index: number, array: this) => any, thisArg?: any): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Returns the value of the first element in the array where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: number, index: number, obj: this) => boolean, thisArg?: any): number | undefined;

  /**
   * Returns the index of the first element in the array where predicate is true, and -1 otherwise.
   */
  findIndex(predicate: (value: number, index: number, obj: this) => boolean, thisArg?: any): number;

  /**
   * Performs the specified action for each element in an array.
   */
  forEach(callbackfn: (value: number, index: number, array: this) => void, thisArg?: any): void;

  /**
   * Returns the index of the first occurrence of a value in an array, or -1 if it is not present.
   */
  indexOf(searchElement: number, fromIndex?: number): number;

  /**
   * Adds all the elements of an array separated by the specified separator string.
   */
  join(separator?: string): string;

  /**
   * Returns the index of the last occurrence of a value in an array, or -1 if it is not present.
   */
  lastIndexOf(searchElement: number, fromIndex?: number): number;

  /**
   * The length of the array.
   */
  length: number;

  /**
   * Calls a defined callback function on each element of an array, and returns an array that contains the results.
   */
  map(callbackfn: (value: number, index: number, array: this) => number, thisArg?: any): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: number, currentValue: number, currentIndex: number, array: this) => number): number;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: number, currentValue: number, currentIndex: number, array: this) => number, initialValue: number): number;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: U, currentValue: number, currentIndex: number, array: this) => U, initialValue: U): U;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: number, currentValue: number, currentIndex: number, array: this) => number): number;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: number, currentValue: number, currentIndex: number, array: this) => number, initialValue: number): number;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: U, currentValue: number, currentIndex: number, array: this) => U, initialValue: U): U;

  /**
   * Reverses the elements in an Array.
   */
  reverse(): this;

  /**
   * Sets a value or an array of values.
   */
  set(array: ArrayLike<number>, offset?: number): void;

  /**
   * Returns a section of an array.
   */
  slice(start?: number, end?: number): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Determines whether the specified callback function returns true for any element of an array.
   */
  some(predicate: (value: number, index: number, array: this) => unknown, thisArg?: any): boolean;

  /**
   * Sorts an array.
   */
  sort(compareFn?: (a: number, b: number) => number): this;

  /**
   * Gets a new Uint8ClampedArray view of the ArrayBuffer store for this array, referencing the elements at begin, inclusive, up to end, exclusive.
   */
  subarray(begin?: number, end?: number): Uint8ClampedArray<TArrayBuffer>;

  /**
   * Converts a number to a string by using the current locale.
   */
  toLocaleString(): string;

  /**
   * Returns a string representation of an array.
   */
  toString(): string;

  /**
   * Returns the primitive value of the specified object.
   */
  valueOf(): this;

  /**
   * Prototype providing shared instance members of `Uint8ClampedArray`. Changes can affect existing instances.
   */
  static prototype: Uint8ClampedArray<ArrayBufferLike>;

  /**
   * Construct an instance with `new Uint8ClampedArray(length)`.
   *
   * A typed array of 8-bit unsigned integer (clamped) values. The contents are initialized to 0. If the requested number of bytes could not be allocated an exception is raised.
   */
  constructor(length: number);

  /**
   * Construct an instance with `new Uint8ClampedArray(array)`.
   *
   * A typed array of 8-bit unsigned integer (clamped) values. The contents are initialized to 0. If the requested number of bytes could not be allocated an exception is raised.
   */
  constructor(array: ArrayLike<number>);

  /**
   * Construct an instance with `new Uint8ClampedArray(buffer, byteOffset, length)`.
   *
   * A typed array of 8-bit unsigned integer (clamped) values. The contents are initialized to 0. If the requested number of bytes could not be allocated an exception is raised.
   */
  constructor(buffer: TArrayBuffer, byteOffset?: number, length?: number);

  /**
   * Construct an instance with `new Uint8ClampedArray(buffer, byteOffset, length)`.
   *
   * A typed array of 8-bit unsigned integer (clamped) values. The contents are initialized to 0. If the requested number of bytes could not be allocated an exception is raised.
   */
  constructor(buffer: ArrayBuffer, byteOffset?: number, length?: number);

  /**
   * Construct an instance with `new Uint8ClampedArray(array)`.
   *
   * A typed array of 8-bit unsigned integer (clamped) values. The contents are initialized to 0. If the requested number of bytes could not be allocated an exception is raised.
   */
  constructor(array: ArrayLike<number> | ArrayBuffer);

  /**
   * The size in bytes of each element in the array.
   */
  static BYTES_PER_ELEMENT: number;

  /**
   * Returns a new array from a set of elements.
   */
  static of(...items: number[]): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(arrayLike: ArrayLike<number>): Uint8ClampedArray<ArrayBuffer>;

  /**
   * Creates an array from an array-like or iterable object.
   */
  static from(arrayLike: ArrayLike<T>, mapfn: (v: T, k: number) => number, thisArg?: any): Uint8ClampedArray<ArrayBuffer>;
}
