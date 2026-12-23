/**
 * Options for cookie store get. Pass to `CookieStoreManager.subscribe()` and `CookieStoreManager.unsubscribe()`. Supported fields include `name` and `url`.
 */
declare class CookieStoreGetOptions {

  /**
   * A string containing the name of the cookie.
   */
  name: string;

  /**
   * A string with the URL of a cookie.
   */
  url: string;
}
