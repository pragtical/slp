/**
 * Cookie store event map interface. Pass to `CookieStore.addEventListener()` and `CookieStore.removeEventListener()`.
 */
declare class CookieStoreEventMap {

  /**
   * The `change` event supplies a `CookieChangeEvent` to a listener registered for this name.
   */
  change: CookieChangeEvent;
}
