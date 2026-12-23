/**
 * The **`CookieStore`** interface of the Cookie Store API provides methods for getting and setting cookies asynchronously from either a page or a service worker. Available only in secure contexts.
 */
declare class CookieStore extends EventTarget {

  /**
   * Assign a callback for the `change` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CookieStore/change_event)
   */
  onchange: ((this: CookieStore, ev: CookieChangeEvent) => any) | null;

  /**
   * The **`delete()`** method of the CookieStore interface deletes a cookie that matches the given name or options object. The method expires the cookie by changing its date to one in the past.
   */
  delete(name: string): Promise<void>;

  /**
   * The `delete()` method of the `CookieStore` interface deletes a cookie that matches the given `name` or `options` object. The method expires the cookie by changing its date to one in the past.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CookieStore/delete)
   */
  delete(options: CookieStoreDeleteOptions): Promise<void>;

  /**
   * The **`get()`** method of the CookieStore interface returns a Promise that resolves to a single cookie matching the given name or options object. The method will return the first cookie that matches.
   */
  get(name: string): Promise<CookieListItem | null>;

  /**
   * The `get()` method of the `CookieStore` interface returns a `Promise` that resolves to a single cookie matching the given `name` or `options` object. The method will return the first cookie that matches.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CookieStore/get)
   */
  get(options?: CookieStoreGetOptions): Promise<CookieListItem | null>;

  /**
   * The **`getAll()`** method of the CookieStore interface returns a Promise that resolves as an array of cookies that match the name or options passed to it. Passing no parameters will return all cookies for the current context.
   */
  getAll(name: string): Promise<CookieList>;

  /**
   * The `getAll()` method of the `CookieStore` interface returns a `Promise` that resolves as an array of cookies that match the `name` or `options` passed to it. Passing no parameters will return all cookies for the current context.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CookieStore/getAll)
   */
  getAll(options?: CookieStoreGetOptions): Promise<CookieList>;

  /**
   * The **`set()`** method of the CookieStore interface sets a cookie with the given name and value or options object.
   */
  set(name: string, value: string): Promise<void>;

  /**
   * The `set()` method of the `CookieStore` interface sets a cookie with the given `name` and `value` or `options` object.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CookieStore/set)
   */
  set(options: CookieInit): Promise<void>;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: CookieStore, ev: CookieStoreEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: CookieStore, ev: CookieStoreEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `CookieStore`. Use it to inspect the instance API.
   */
  static prototype: CookieStore;

  /**
   * Construct an instance with `new CookieStore()`.
   *
   * The **`CookieStore`** interface of the Cookie Store API provides methods for getting and setting cookies asynchronously from either a page or a service worker. Available only in secure contexts.
   */
  constructor();
}
