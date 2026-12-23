/**
 * The **`WakeLock`** interface of the Screen Wake Lock API can be used to request a lock that prevents device screens from dimming or locking when an application needs to keep running. Available only in secure contexts.
 */
declare class WakeLock {

  /**
   * The **`request()`** method of the WakeLock interface returns a Promise that fulfills with a WakeLockSentinel object if the system screen wake lock is granted.
   */
  request(type?: WakeLockType): Promise<WakeLockSentinel>;

  /**
   * Prototype shared by instances of `WakeLock`. Use it to inspect the instance API.
   */
  static prototype: WakeLock;

  /**
   * Construct an instance with `new WakeLock()`.
   *
   * The **`WakeLock`** interface of the Screen Wake Lock API can be used to request a lock that prevents device screens from dimming or locking when an application needs to keep running. Available only in secure contexts.
   */
  constructor();
}
