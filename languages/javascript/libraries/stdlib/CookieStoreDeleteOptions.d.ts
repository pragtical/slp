/**
 * Options for cookie store delete. Pass to `CookieStore.delete()`. Include `name`.
 */
declare class CookieStoreDeleteOptions {

  /**
   * A string with the domain of a cookie. Defaults to `null`.
   */
  domain: string | null;

  /**
   * A string with the name of a cookie.
   */
  name: string;

  /**
   * A boolean value that defaults to `false`. Setting it to `true` specifies that the cookie to delete will be a partitioned cookie. See Cookies Having Independent Partitioned State (CHIPS) for more information.
   */
  partitioned: boolean;

  /**
   * A string containing a path. Defaults to `/`.
   */
  path: string;
}
