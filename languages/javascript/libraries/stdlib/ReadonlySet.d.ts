/**
 * Readonly set interface. Members include `forEach`, `has`, `size` and `entries`.
 */
declare class ReadonlySet {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: T, value2: T, set: ReadonlySet<T>) => void, thisArg?: any): void;

  /**
   * Has on `ReadonlySet`. Returns `boolean`.
   */
  has(value: T): boolean;

  /**
   * Required size for `ReadonlySet`. Supply the field as `size: number`.
   */
  size: number;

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
   * Union on `ReadonlySet`. Returns `Set<T | U>`.
   */
  union(other: ReadonlySetLike<U>): Set<T | U>;

  /**
   * Intersection on `ReadonlySet`. Returns `Set<T & U>`.
   */
  intersection(other: ReadonlySetLike<U>): Set<T & U>;

  /**
   * Difference on `ReadonlySet`. Returns `Set<T>`.
   */
  difference(other: ReadonlySetLike<U>): Set<T>;

  /**
   * Symmetric difference on `ReadonlySet`. Returns `Set<T | U>`.
   */
  symmetricDifference(other: ReadonlySetLike<U>): Set<T | U>;

  /**
   * Is subset of on `ReadonlySet`. Returns `boolean`.
   */
  isSubsetOf(other: ReadonlySetLike<unknown>): boolean;

  /**
   * Is superset of on `ReadonlySet`. Returns `boolean`.
   */
  isSupersetOf(other: ReadonlySetLike<unknown>): boolean;

  /**
   * Is disjoint from on `ReadonlySet`. Returns `boolean`.
   */
  isDisjointFrom(other: ReadonlySetLike<unknown>): boolean;
}
