/**
 * Weak map interface. Members include `delete`, `get`, `has` and `set`.
 */
declare class WeakMap {

  /**
   * Removes the specified element from the WeakMap.
   */
  delete(key: K): boolean;

  /**
   * Retrieve a value by key. Supply a fallback when missing keys are expected.
   */
  get(key: K): V | undefined;

  /**
   * Check membership without inserting a missing entry.
   */
  has(key: K): boolean;

  /**
   * Adds a new element with a specified key and value.
   */
  set(key: K, value: V): this;

  /**
   * Construct an instance with `new WeakMap(entries)`.
   */
  constructor(entries?: readonly (readonly [K, V])[] | null);

  /**
   * Prototype providing shared instance members of `WeakMap`. Changes can affect existing instances.
   */
  static prototype: WeakMap<WeakKey, any>;

  /**
   * Construct an instance with `new WeakMap(iterable)`.
   */
  constructor(iterable?: Iterable<readonly [K, V]> | null);
}
