/**
 * Readonly map interface. Members include `forEach`, `get`, `has` and `size`.
 */
declare class ReadonlyMap {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: V, key: K, map: ReadonlyMap<K, V>) => void, thisArg?: any): void;

  /**
   * Get on `ReadonlyMap`. Returns `V | undefined`.
   */
  get(key: K): V | undefined;

  /**
   * Has on `ReadonlyMap`. Returns `boolean`.
   */
  has(key: K): boolean;

  /**
   * Required size for `ReadonlyMap`. Supply the field as `size: number`.
   */
  size: number;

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
}
