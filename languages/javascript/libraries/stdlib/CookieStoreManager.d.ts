/**
 * The **`CookieStoreManager`** interface of the Cookie Store API allows service workers to subscribe to cookie change events. Call subscribe() on a particular service worker registration to receive change events. Available only in secure contexts.
 */
declare class CookieStoreManager {

  /**
   * The **`getSubscriptions()`** method of the CookieStoreManager interface returns a list of all the cookie change subscriptions for this ServiceWorkerRegistration.
   */
  getSubscriptions(): Promise<CookieStoreGetOptions[]>;

  /**
   * The **`subscribe()`** method of the CookieStoreManager interface subscribes a ServiceWorkerRegistration to cookie change events.
   */
  subscribe(subscriptions: CookieStoreGetOptions[]): Promise<void>;

  /**
   * The **`unsubscribe()`** method of the CookieStoreManager interface stops the ServiceWorkerRegistration from receiving previously subscribed events.
   */
  unsubscribe(subscriptions: CookieStoreGetOptions[]): Promise<void>;

  /**
   * The **`subscribe()`** method of the CookieStoreManager interface subscribes a ServiceWorkerRegistration to cookie change events.
   */
  subscribe(subscriptions: Iterable<CookieStoreGetOptions>): Promise<void>;

  /**
   * The **`unsubscribe()`** method of the CookieStoreManager interface stops the ServiceWorkerRegistration from receiving previously subscribed events.
   */
  unsubscribe(subscriptions: Iterable<CookieStoreGetOptions>): Promise<void>;

  /**
   * Prototype shared by instances of `CookieStoreManager`. Use it to inspect the instance API.
   */
  static prototype: CookieStoreManager;

  /**
   * Construct an instance with `new CookieStoreManager()`.
   *
   * The **`CookieStoreManager`** interface of the Cookie Store API allows service workers to subscribe to cookie change events. Call subscribe() on a particular service worker registration to receive change events. Available only in secure contexts.
   */
  constructor();
}
