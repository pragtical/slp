/**
 * Indexed collection of elements. Check the length before accessing the first or last
 * element.
 */
declare class Array {

  /**
   * Returns the value of the first element in the array where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: T, index: number, obj: T[]) => value is S, thisArg?: any): S | undefined;

  /**
   * Returns the value of the first element in the array where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: T, index: number, obj: T[]) => unknown, thisArg?: any): T | undefined;

  /**
   * Returns the index of the first element in the array where predicate is true, and -1 otherwise.
   */
  findIndex(predicate: (value: T, index: number, obj: T[]) => unknown, thisArg?: any): number;

  /**
   * Changes all array elements from `start` to `end` index to a static `value` and returns the modified array
   */
  fill(value: T, start?: number, end?: number): this;

  /**
   * Returns the this object after copying a section of the array identified by start and end to the same array starting at position target
   */
  copyWithin(target: number, start: number, end?: number): this;

  /**
   * Returns a string representation of an array. The elements are converted to string using their toLocaleString methods.
   */
  toLocaleString(locales: string | string[], options?: Intl.NumberFormatOptions & Intl.DateTimeFormatOptions): string;

  /**
   * Creates an array from an array-like object.
   */
  static from(arrayLike: ArrayLike<T>): T[];

  /**
   * Creates an array from an iterable object.
   */
  static from(arrayLike: ArrayLike<T>, mapfn: (v: T, k: number) => U, thisArg?: any): U[];

  /**
   * Returns a new array from a set of elements.
   */
  static of(...items: T[]): T[];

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
   * Creates an array from an iterable object.
   */
  static from(iterable: Iterable<T> | ArrayLike<T>): T[];

  /**
   * Creates an array from an iterable object.
   */
  static from(iterable: Iterable<T> | ArrayLike<T>, mapfn: (v: T, k: number) => U, thisArg?: any): U[];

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
  findLast(predicate: (value: T, index: number, array: T[]) => value is S, thisArg?: any): S | undefined;

  /**
   * Returns the value of the last element in the array where predicate is true, and undefined otherwise.
   */
  findLast(predicate: (value: T, index: number, array: T[]) => unknown, thisArg?: any): T | undefined;

  /**
   * Returns the index of the last element in the array where predicate is true, and -1 otherwise.
   */
  findLastIndex(predicate: (value: T, index: number, array: T[]) => unknown, thisArg?: any): number;

  /**
   * Returns a copy of an array with its elements reversed.
   */
  toReversed(): T[];

  /**
   * Returns a copy of an array with its elements sorted.
   */
  toSorted(compareFn?: (a: T, b: T) => number): T[];

  /**
   * Copies an array and removes elements and, if necessary, inserts new elements in their place. Returns the copied array.
   */
  toSpliced(start: number, deleteCount: number, ...items: T[]): T[];

  /**
   * Copies an array and removes elements while returning the remaining elements.
   */
  toSpliced(start: number, deleteCount?: number): T[];

  /**
   * Copies an array, then overwrites the value at the provided index with the given value. If the index is negative, then it replaces from the end of the array.
   */
  with(index: number, value: T): T[];

  /**
   * Gets or sets the length of the array. This is a number one higher than the highest index in the array.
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
   * Removes the last element from an array and returns it. If the array is empty, undefined is returned and the array is not modified.
   */
  pop(): T | undefined;

  /**
   * Appends new elements to the end of an array, and returns the new length of the array.
   */
  push(...items: T[]): number;

  /**
   * Combines two or more arrays. This method returns a new array without modifying any existing arrays.
   */
  concat(...items: ConcatArray<T>[]): T[];

  /**
   * Combines two or more arrays. This method returns a new array without modifying any existing arrays.
   */
  concat(...items: (T | ConcatArray<T>)[]): T[];

  /**
   * Adds all the elements of an array into a string, separated by the specified separator string.
   */
  join(separator?: string): string;

  /**
   * Reverses the elements in an array in place. This method mutates the array and returns a reference to the same array.
   */
  reverse(): T[];

  /**
   * Removes the first element from an array and returns it. If the array is empty, undefined is returned and the array is not modified.
   */
  shift(): T | undefined;

  /**
   * Returns a copy of a section of an array. For both start and end, a negative index can be used to indicate an offset from the end of the array. For example, -2 refers to the second to last element of the array.
   */
  slice(start?: number, end?: number): T[];

  /**
   * Sorts an array in place. This method mutates the array and returns a reference to the same array.
   */
  sort(compareFn?: (a: T, b: T) => number): this;

  /**
   * Removes elements from an array and, if necessary, inserts new elements in their place, returning the deleted elements.
   */
  splice(start: number, deleteCount?: number): T[];

  /**
   * Removes elements from an array and, if necessary, inserts new elements in their place, returning the deleted elements.
   */
  splice(start: number, deleteCount: number, ...items: T[]): T[];

  /**
   * Inserts new elements at the start of an array, and returns the new length of the array.
   */
  unshift(...items: T[]): number;

  /**
   * Returns the index of the first occurrence of a value in an array, or -1 if it is not present.
   */
  indexOf(searchElement: T, fromIndex?: number): number;

  /**
   * Returns the index of the last occurrence of a specified value in an array, or -1 if it is not present.
   */
  lastIndexOf(searchElement: T, fromIndex?: number): number;

  /**
   * Determines whether all the members of an array satisfy the specified test.
   */
  every(predicate: (value: T, index: number, array: T[]) => value is S, thisArg?: any): this is S[];

  /**
   * Determines whether all the members of an array satisfy the specified test.
   */
  every(predicate: (value: T, index: number, array: T[]) => unknown, thisArg?: any): boolean;

  /**
   * Determines whether the specified callback function returns true for any element of an array.
   */
  some(predicate: (value: T, index: number, array: T[]) => unknown, thisArg?: any): boolean;

  /**
   * Performs the specified action for each element in an array.
   */
  forEach(callbackfn: (value: T, index: number, array: T[]) => void, thisArg?: any): void;

  /**
   * Calls a defined callback function on each element of an array, and returns an array that contains the results.
   */
  map(callbackfn: (value: T, index: number, array: T[]) => U, thisArg?: any): U[];

  /**
   * Returns the elements of an array that meet the condition specified in a callback function.
   */
  filter(predicate: (value: T, index: number, array: T[]) => value is S, thisArg?: any): S[];

  /**
   * Returns the elements of an array that meet the condition specified in a callback function.
   */
  filter(predicate: (value: T, index: number, array: T[]) => unknown, thisArg?: any): T[];

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: T[]) => T): T;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: T[]) => T, initialValue: T): T;

  /**
   * Calls the specified callback function for all the elements in an array. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: U, currentValue: T, currentIndex: number, array: T[]) => U, initialValue: U): U;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: T[]) => T): T;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: T, currentValue: T, currentIndex: number, array: T[]) => T, initialValue: T): T;

  /**
   * Calls the specified callback function for all the elements in an array, in descending order. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduceRight(callbackfn: (previousValue: U, currentValue: T, currentIndex: number, array: T[]) => U, initialValue: U): U;

  /**
   * Construct an instance with `new Array(arrayLength)`.
   */
  constructor(arrayLength?: number);

  /**
   * Construct an instance with `new Array(arrayLength)`.
   */
  constructor(arrayLength: number);

  /**
   * Construct an instance with `new Array(items)`.
   */
  constructor(...items: T[]);

  /**
   * Is array on `Array`. Returns `arg is any[]`.
   */
  static isArray(arg: any): arg is any[];

  /**
   * Prototype providing shared instance members of `Array`. Changes can affect existing instances.
   */
  static prototype: any[];
}
