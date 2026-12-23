/**
 * Readonly set like interface. Pass to `Set.union()` and `Set.intersection()`.
 */
declare class ReadonlySetLike {

  /**
   * Despite its name, returns an iterator of the values in the set-like.
   */
  keys(): Iterator<T>;

  /**
   * Has on `ReadonlySetLike`. Returns `boolean`.
   */
  has(value: T): boolean;

  /**
   * Required size for `ReadonlySetLike`. Pass to `Set.union()` and `Set.intersection()`.
   */
  size: number;
}
