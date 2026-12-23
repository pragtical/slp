/**
 * Options for cookie. Pass to `CookieStore.set()`. Include `name` and `value`.
 */
declare class CookieInit {

  /**
   * A string containing the domain of the cookie. Defaults to `null`.
   */
  domain: string | null;

  /**
   * A timestamp, given as `Unix time` in milliseconds, containing the expiration date of the cookie. Defaults to `null`.
   */
  expires: DOMHighResTimeStamp | null;

  /**
   * A string with the name of a cookie.
   */
  name: string;

  /**
   * A boolean value that defaults to `false`. If set to `true`, the set cookie will be a partitioned cookie. See Cookies Having Independent Partitioned State (CHIPS) for more information.
   */
  partitioned: boolean;

  /**
   * A string containing the path of the cookie. Defaults to `/`.
   */
  path: string;

  /**
   * One of the following `SameSite` values: `"strict"`, `"lax"`, or `"none"`.
   */
  sameSite: CookieSameSite;

  /**
   * A string with the value of the cookie.
   */
  value: string;
}
