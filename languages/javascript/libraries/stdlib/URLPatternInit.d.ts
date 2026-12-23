/**
 * Pass an options object to `new URLPattern()`. Supported fields include `baseURL`, `hash`, `hostname` and `password`.
 */
declare class URLPatternInit {

  /**
   * A string that provides an absolute URL from which undefined less-specific URL-parts may be inherited
   */
  baseURL: string;

  /**
   * A pattern that matches a URL hash.
   */
  hash: string;

  /**
   * A pattern that matches a URL hostname.
   */
  hostname: string;

  /**
   * A pattern that matches a URL password.
   */
  password: string;

  /**
   * A pattern that matches a URL pathname.
   */
  pathname: string;

  /**
   * A pattern that matches a URL port.
   */
  port: string;

  /**
   * A pattern that matches a URL protocol, such as `http`, `https`, or `"http{s}?"` (to match both https and http).
   */
  protocol: string;

  /**
   * A pattern that matches a URL search.
   */
  search: string;

  /**
   * A pattern that matches a URL username.
   */
  username: string;
}
