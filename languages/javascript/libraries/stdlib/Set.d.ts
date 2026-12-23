/**
 * Set interface. Returned by `ReadonlySet.union()` and `ReadonlySet.intersection()`.
 */
declare class Set {

  /**
   * Appends a new element with a specified value to the end of the Set.
   */
  add(value: T): this;

  /**
   * Removes all elements from the Set.
   */
  clear(): void;

  /**
   * Removes a specified value from the Set.
   */
  delete(value: T): boolean;

  /**
   * Executes a provided function once per each value in the Set object, in insertion order.
   */
  forEach(callbackfn: (value: T, value2: T, set: Set<T>) => void, thisArg?: any): void;

  /**
   * Check membership without inserting a missing entry.
   */
  has(value: T): boolean;

  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  size: number;

  /**
   * Construct an instance with `new Set(values)`.
   */
  constructor(values?: readonly T[] | null);

  /**
   * Prototype providing shared instance members of `Set`. Changes can affect existing instances.
   */
  static prototype: Set<any>;

  /**
   * Returns an iterable of [v,v] pairs for every value `v` in the set.
   */
  entries(): SetIterator<[T, T]>;

  /**
   * Despite its name, returns an iterable of the values in the set.
   */
  keys(): SetIterator<T>;

  /**
   * Returns an iterable of values in the set.
   */
  values(): SetIterator<T>;

  /**
   * Construct an instance with `new Set(iterable)`.
   */
  constructor(iterable?: Iterable<T> | null);

  /**
   * Union on `Set`. Returns `Set<T | U>`.
   */
  union(other: ReadonlySetLike<U>): Set<T | U>;

  /**
   * Intersection on `Set`. Returns `Set<T & U>`.
   */
  intersection(other: ReadonlySetLike<U>): Set<T & U>;

  /**
   * Difference on `Set`. Returns `Set<T>`.
   */
  difference(other: ReadonlySetLike<U>): Set<T>;

  /**
   * Symmetric difference on `Set`. Returns `Set<T | U>`.
   */
  symmetricDifference(other: ReadonlySetLike<U>): Set<T | U>;

  /**
   * Is subset of on `Set`. Returns `boolean`.
   */
  isSubsetOf(other: ReadonlySetLike<unknown>): boolean;

  /**
   * Is superset of on `Set`. Returns `boolean`.
   */
  isSupersetOf(other: ReadonlySetLike<unknown>): boolean;

  /**
   * Is disjoint from on `Set`. Returns `boolean`.
   */
  isDisjointFrom(other: ReadonlySetLike<unknown>): boolean;
}
