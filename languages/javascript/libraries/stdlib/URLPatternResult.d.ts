/**
 * URL pattern result interface. Returned by `URLPattern.exec()`.
 */
declare class URLPatternResult {

  /**
   * Hash reported in `URLPatternResult`. Read it as `URLPatternComponentResult`.
   */
  hash: URLPatternComponentResult;

  /**
   * A pattern that matches a URL hostname.
   */
  hostname: URLPatternComponentResult;

  /**
   * An array containing the inputs passed to the `exec()` function.
   */
  inputs: URLPatternInput[];

  /**
   * A pattern that matches a URL password.
   */
  password: URLPatternComponentResult;

  /**
   * A pattern that matches a URL pathname.
   */
  pathname: URLPatternComponentResult;

  /**
   * Port reported in `URLPatternResult`. Read it as `URLPatternComponentResult`.
   */
  port: URLPatternComponentResult;

  /**
   * A pattern that matches a URL protocol, such as `http`, `https`, or `"http{s}?"` (to match both https and http).
   */
  protocol: URLPatternComponentResult;

  /**
   * A pattern that matches a URL search.
   */
  search: URLPatternComponentResult;

  /**
   * A pattern that matches a URL username.
   */
  username: URLPatternComponentResult;
}
