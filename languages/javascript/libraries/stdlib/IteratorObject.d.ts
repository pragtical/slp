/**
 * Describes an {@link Iterator} produced by the runtime that inherits from the intrinsic `Iterator.prototype`.
 */
declare class IteratorObject extends Iterator {

  /**
   * Creates an iterator whose values are the result of applying the callback to the values from this iterator.
   */
  map(callbackfn: (value: T, index: number) => U): IteratorObject<U, undefined, unknown>;

  /**
   * Creates an iterator whose values are those from this iterator for which the provided predicate returns true.
   */
  filter(predicate: (value: T, index: number) => value is S): IteratorObject<S, undefined, unknown>;

  /**
   * Creates an iterator whose values are those from this iterator for which the provided predicate returns true.
   */
  filter(predicate: (value: T, index: number) => unknown): IteratorObject<T, undefined, unknown>;

  /**
   * Creates an iterator whose values are the values from this iterator, stopping once the provided limit is reached.
   */
  take(limit: number): IteratorObject<T, undefined, unknown>;

  /**
   * Creates an iterator whose values are the values from this iterator after skipping the provided count.
   */
  drop(count: number): IteratorObject<T, undefined, unknown>;

  /**
   * Creates an iterator whose values are the result of applying the callback to the values from this iterator and then flattening the resulting iterators or iterables.
   */
  flatMap(callback: (value: T, index: number) => Iterator<U, unknown, undefined> | Iterable<U, unknown, undefined>): IteratorObject<U, undefined, unknown>;

  /**
   * Calls the specified callback function for all the elements in this iterator. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: T, currentValue: T, currentIndex: number) => T): T;

  /**
   * Fold values from left to right. Providing an initial value also defines the result for an empty iterator.
   */
  reduce(callbackfn: (previousValue: T, currentValue: T, currentIndex: number) => T, initialValue: T): T;

  /**
   * Calls the specified callback function for all the elements in this iterator. The return value of the callback function is the accumulated result, and is provided as an argument in the next call to the callback function.
   */
  reduce(callbackfn: (previousValue: U, currentValue: T, currentIndex: number) => U, initialValue: U): U;

  /**
   * Creates a new array from the values yielded by this iterator.
   */
  toArray(): T[];

  /**
   * Performs the specified action for each element in the iterator.
   */
  forEach(callbackfn: (value: T, index: number) => void): void;

  /**
   * Determines whether the specified callback function returns true for any element of this iterator.
   */
  some(predicate: (value: T, index: number) => unknown): boolean;

  /**
   * Determines whether all the members of this iterator satisfy the specified test.
   */
  every(predicate: (value: T, index: number) => unknown): boolean;

  /**
   * Returns the value of the first element in this iterator where predicate is true, and undefined otherwise.
   */
  find(predicate: (value: T, index: number) => value is S): S | undefined;

  /**
   * Consume values until the predicate succeeds. Return the matching value or undefined if the iterator is exhausted.
   */
  find(predicate: (value: T, index: number) => unknown): T | undefined;
}
