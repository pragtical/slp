/**
 * The **`IDBDatabase`** interface of the IndexedDB API provides a connection to a database; you can use an IDBDatabase object to open a transaction on your database then create, manipulate, and delete objects (data) in that database. The interface provides the only way to get and manage versions of the database.
 */
declare class IDBDatabase extends EventTarget {

  /**
   * The **`name`** read-only property of the IDBDatabase interface is a string that contains the name of the connected database.
   */
  name: string;

  /**
   * The **`objectStoreNames`** read-only property of the IDBDatabase interface is a DOMStringList containing a list of the names of the object stores currently in the connected database.
   */
  objectStoreNames: DOMStringList;

  /**
   * Assign a callback for the `abort` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBTransaction/abort_event)
   */
  onabort: ((this: IDBDatabase, ev: Event) => any) | null;

  /**
   * Assign a callback for the `close` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBDatabase/close_event)
   */
  onclose: ((this: IDBDatabase, ev: Event) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onerror: ((this: IDBDatabase, ev: Event) => any) | null;

  /**
   * Assign a callback for the `versionchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBDatabase/versionchange_event)
   */
  onversionchange: ((this: IDBDatabase, ev: IDBVersionChangeEvent) => any) | null;

  /**
   * The **`version`** property of the IDBDatabase interface is a 64-bit integer that contains the version of the connected database. When a database is first created, this attribute is an empty string.
   */
  version: number;

  /**
   * The **`close()`** method of the IDBDatabase interface returns immediately and closes the connection in a separate thread.
   */
  close(): void;

  /**
   * The **`createObjectStore()`** method of the IDBDatabase interface creates and returns a new IDBObjectStore.
   */
  createObjectStore(name: string, options?: IDBObjectStoreParameters): IDBObjectStore;

  /**
   * The **`deleteObjectStore()`** method of the IDBDatabase interface destroys the object store with the given name in the connected database, along with any indexes that reference it.
   */
  deleteObjectStore(name: string): void;

  /**
   * The **`transaction`** method of the IDBDatabase interface immediately returns a transaction object (IDBTransaction) containing the IDBTransaction.objectStore method, which you can use to access your object store.
   */
  transaction(storeNames: string | string[], mode?: IDBTransactionMode, options?: IDBTransactionOptions): IDBTransaction;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: IDBDatabase, ev: IDBDatabaseEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: IDBDatabase, ev: IDBDatabaseEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * The **`transaction`** method of the IDBDatabase interface immediately returns a transaction object (IDBTransaction) containing the IDBTransaction.objectStore method, which you can use to access your object store.
   */
  transaction(storeNames: string | Iterable<string>, mode?: IDBTransactionMode, options?: IDBTransactionOptions): IDBTransaction;

  /**
   * Prototype shared by instances of `IDBDatabase`. Use it to inspect the instance API.
   */
  static prototype: IDBDatabase;

  /**
   * Construct an instance with `new IDBDatabase()`.
   *
   * The **`IDBDatabase`** interface of the IndexedDB API provides a connection to a database; you can use an IDBDatabase object to open a transaction on your database then create, manipulate, and delete objects (data) in that database. The interface provides the only way to get and manage versions of the database.
   */
  constructor();
}
