/**
 * Store values by key. Check membership first when an absent key needs different handling
 * from a stored empty value.
 */
declare class Map {

  /**
   * Removes all elements from the Map.
   */
  clear(): void;

  /**
   * Delete on `Map`. Returns `boolean`.
   */
  delete(key: K): boolean;

  /**
   * Executes a provided function once per each key/value pair in the Map, in insertion order.
   */
  forEach(callbackfn: (value: V, key: K, map: Map<K, V>) => void, thisArg?: any): void;

  /**
   * Returns a specified element from the Map object. If the value that is associated to the provided key is an object, then you will get a reference to that object and any change made to that object will effectively modify it inside the Map.
   */
  get(key: K): V | undefined;

  /**
   * Check membership without inserting a missing entry.
   */
  has(key: K): boolean;

  /**
   * Adds a new element with a specified key and value to the Map. If an element with the same key already exists, the element will be updated.
   */
  set(key: K, value: V): this;

  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  size: number;

  /**
   * Construct an instance with `new Map()`.
   */
  constructor();

  /**
   * Construct an instance with `new Map(entries)`.
   */
  constructor(entries?: readonly (readonly [K, V])[] | null);

  /**
   * Prototype providing shared instance members of `Map`. Changes can affect existing instances.
   */
  static prototype: Map<any, any>;

  /**
   * Returns an iterable of key, value pairs for every entry in the map.
   */
  entries(): MapIterator<[K, V]>;

  /**
   * Returns an iterable of keys in the map
   */
  keys(): MapIterator<K>;

  /**
   * Returns an iterable of values in the map
   */
  values(): MapIterator<V>;

  /**
   * Construct an instance with `new Map(iterable)`.
   */
  constructor(iterable?: Iterable<readonly [K, V]> | null);

  /**
   * Groups members of an iterable according to the return value of the passed callback.
   */
  static groupBy(items: Iterable<T>, keySelector: (item: T, index: number) => K): Map<K, T[]>;
}
