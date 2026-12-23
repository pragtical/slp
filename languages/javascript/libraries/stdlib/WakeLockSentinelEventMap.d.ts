/**
 * Wake lock sentinel event map interface. Pass to `WakeLockSentinel.addEventListener()` and `WakeLockSentinel.removeEventListener()`.
 */
declare class WakeLockSentinelEventMap {

  /**
   * The `release` event supplies a `Event` to a listener registered for this name.
   */
  release: Event;
}
