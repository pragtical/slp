/**
 * Lock manager snapshot interface. Returned by `LockManager.query()`.
 */
declare class LockManagerSnapshot {

  /**
   * Optional held for `LockManagerSnapshot`. Returned by `LockManager.query()`.
   */
  held: LockInfo[];

  /**
   * An array of `LockInfo` objects for pending lock requests.
   */
  pending: LockInfo[];
}
