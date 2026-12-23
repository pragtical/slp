/**
 * Idb request event map interface. Pass to `IDBRequest.addEventListener()` and `IDBRequest.removeEventListener()`.
 */
declare class IDBRequestEventMap {

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;

  /**
   * The `success` event supplies a `Event` to a listener registered for this name.
   */
  success: Event;
}
