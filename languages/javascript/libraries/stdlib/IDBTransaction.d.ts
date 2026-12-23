/**
 * The **`IDBTransaction`** interface of the IndexedDB API provides a static, asynchronous transaction on a database using event handler attributes. All reading and writing of data is done within transactions. You use IDBDatabase to start transactions, IDBTransaction to set the mode of the transaction (e.g., is it readonly or readwrite), and you access an IDBObjectStore to make a request. You can also use an IDBTransaction object to abort transactions.
 */
declare class IDBTransaction extends EventTarget {

  /**
   * The **`db`** read-only property of the IDBTransaction interface returns the database connection with which this transaction is associated.
   */
  db: IDBDatabase;

  /**
   * The **`durability`** read-only property of the IDBTransaction interface returns the durability hint the transaction was created with. This is a hint to the user agent of whether to prioritize performance or durability when committing the transaction.
   */
  durability: IDBTransactionDurability;

  /**
   * The **`IDBTransaction.error`** property of the IDBTransaction interface returns the type of error when there is an unsuccessful transaction.
   */
  error: DOMException | null;

  /**
   * The **`mode`** read-only property of the IDBTransaction interface returns the current mode for accessing the data in the object stores in the scope of the transaction (i.e., is the mode to be read-only, or do you want to write to the object stores?) The default value is readonly.
   */
  mode: IDBTransactionMode;

  /**
   * The **`objectStoreNames`** read-only property of the IDBTransaction interface returns a DOMStringList of names of IDBObjectStore objects.
   */
  objectStoreNames: DOMStringList;

  /**
   * Assign a callback for the `abort` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBTransaction/abort_event)
   */
  onabort: ((this: IDBTransaction, ev: Event) => any) | null;

  /**
   * Assign a callback for the `complete` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBTransaction/complete_event)
   */
  oncomplete: ((this: IDBTransaction, ev: Event) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/IDBTransaction/error_event)
   */
  onerror: ((this: IDBTransaction, ev: Event) => any) | null;

  /**
   * The **`abort()`** method of the IDBTransaction interface rolls back all the changes to objects in the database associated with this transaction.
   */
  abort(): void;

  /**
   * The **`commit()`** method of the IDBTransaction interface commits the transaction if it is called on an active transaction.
   */
  commit(): void;

  /**
   * The **`objectStore()`** method of the IDBTransaction interface returns an object store that has already been added to the scope of this transaction.
   */
  objectStore(name: string): IDBObjectStore;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: IDBTransaction, ev: IDBTransactionEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: IDBTransaction, ev: IDBTransactionEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `IDBTransaction`. Use it to inspect the instance API.
   */
  static prototype: IDBTransaction;

  /**
   * Construct an instance with `new IDBTransaction()`.
   *
   * The **`IDBTransaction`** interface of the IndexedDB API provides a static, asynchronous transaction on a database using event handler attributes. All reading and writing of data is done within transactions. You use IDBDatabase to start transactions, IDBTransaction to set the mode of the transaction (e.g., is it readonly or readwrite), and you access an IDBObjectStore to make a request. You can also use an IDBTransaction object to abort transactions.
   */
  constructor();
}
