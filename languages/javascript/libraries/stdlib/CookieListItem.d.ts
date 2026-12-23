/**
 * Cookie list item interface. Returned by `CookieStore.get()`.
 */
declare class CookieListItem {

  /**
   * Optional name for `CookieListItem`. Returned by `CookieStore.get()`.
   */
  name: string;

  /**
   * A string with the value of the cookie.
   */
  value: string;
}
