/**
 * The **`IDBRequest`** interface of the IndexedDB API provides access to results of asynchronous requests to databases and database objects using event handler attributes. Each reading and writing operation on a database is done using a request.
 */
declare class IDBRequest extends EventTarget {

  /**
   * The **`error`** read-only property of the IDBRequest interface returns the error in the event of an unsuccessful request.
   */
  error: DOMException | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBRequest/error_event)
   */
  onerror: ((this: IDBRequest<T>, ev: Event) => any) | null;

  /**
   * Assign a callback for the `success` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBRequest/success_event)
   */
  onsuccess: ((this: IDBRequest<T>, ev: Event) => any) | null;

  /**
   * The **`readyState`** read-only property of the IDBRequest interface returns the state of the request.
   */
  readyState: IDBRequestReadyState;

  /**
   * The **`result`** read-only property of the IDBRequest interface returns the result of the request.
   */
  result: T;

  /**
   * The **`source`** read-only property of the IDBRequest interface returns the source of the request, such as an Index or an object store. If no source exists (such as when calling IDBFactory.open), it returns null.
   */
  source: IDBObjectStore | IDBIndex | IDBCursor;

  /**
   * The **`transaction`** read-only property of the IDBRequest interface returns the transaction for the request, that is, the transaction the request is being made inside.
   */
  transaction: IDBTransaction | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: IDBRequest<T>, ev: IDBRequestEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: IDBRequest<T>, ev: IDBRequestEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `IDBRequest`. Use it to inspect the instance API.
   */
  static prototype: IDBRequest;

  /**
   * Construct an instance with `new IDBRequest()`.
   *
   * The **`IDBRequest`** interface of the IndexedDB API provides access to results of asynchronous requests to databases and database objects using event handler attributes. Each reading and writing operation on a database is done using a request.
   */
  constructor();
}
