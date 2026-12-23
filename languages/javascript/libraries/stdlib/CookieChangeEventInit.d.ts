/**
 * Pass an options object to `new CookieChangeEvent()`. Supported fields include `changed` and `deleted`.
 */
declare class CookieChangeEventInit extends EventInit {

  /**
   * An array containing the changed cookies.
   */
  changed: CookieList;

  /**
   * An array containing the deleted cookies.
   */
  deleted: CookieList;
}
