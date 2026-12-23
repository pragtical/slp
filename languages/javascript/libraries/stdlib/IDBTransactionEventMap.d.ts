/**
 * Idb transaction event map interface. Pass to `IDBTransaction.addEventListener()` and `IDBTransaction.removeEventListener()`.
 */
declare class IDBTransactionEventMap {

  /**
   * The `abort` event supplies a `Event` to a listener registered for this name.
   */
  abort: Event;

  /**
   * The `complete` event supplies a `Event` to a listener registered for this name.
   */
  complete: Event;

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;
}
