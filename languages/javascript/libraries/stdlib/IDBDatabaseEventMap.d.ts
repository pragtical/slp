/**
 * Idb database event map interface. Pass to `IDBDatabase.addEventListener()` and `IDBDatabase.removeEventListener()`.
 */
declare class IDBDatabaseEventMap {

  /**
   * The `abort` event supplies a `Event` to a listener registered for this name.
   */
  abort: Event;

  /**
   * The `close` event supplies a `Event` to a listener registered for this name.
   */
  close: Event;

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;

  /**
   * The `versionchange` event supplies a `IDBVersionChangeEvent` to a listener registered for this name.
   */
  versionchange: IDBVersionChangeEvent;
}
