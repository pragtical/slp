/**
 * Weak set interface. Members include `add`, `delete`, `has` and `prototype`.
 */
declare class WeakSet {

  /**
   * Appends a new value to the end of the WeakSet.
   */
  add(value: T): this;

  /**
   * Removes the specified element from the WeakSet.
   */
  delete(value: T): boolean;

  /**
   * Check membership without inserting a missing entry.
   */
  has(value: T): boolean;

  /**
   * Construct an instance with `new WeakSet(values)`.
   */
  constructor(values?: readonly T[] | null);

  /**
   * Prototype providing shared instance members of `WeakSet`. Changes can affect existing instances.
   */
  static prototype: WeakSet<WeakKey>;

  /**
   * Construct an instance with `new WeakSet(iterable)`.
   */
  constructor(iterable: Iterable<T>);
}
