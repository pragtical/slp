/**
 * Extends `IDBRequestEventMap` with idb open db request event map behavior. Pass to `IDBOpenDBRequest.addEventListener()` and `IDBOpenDBRequest.removeEventListener()`.
 */
declare class IDBOpenDBRequestEventMap extends IDBRequestEventMap {

  /**
   * The `blocked` event supplies a `IDBVersionChangeEvent` to a listener registered for this name.
   */
  blocked: IDBVersionChangeEvent;

  /**
   * The `upgradeneeded` event supplies a `IDBVersionChangeEvent` to a listener registered for this name.
   */
  upgradeneeded: IDBVersionChangeEvent;
}
