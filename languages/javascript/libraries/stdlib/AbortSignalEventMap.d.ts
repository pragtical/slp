/**
 * Abort signal event map interface. Pass to `AbortSignal.addEventListener()` and `AbortSignal.removeEventListener()`.
 */
declare class AbortSignalEventMap {

  /**
   * The `abort` event supplies a `Event` to a listener registered for this name.
   */
  abort: Event;
}
