/**
 * The **`URLPattern`** interface of the URL Pattern API matches URLs or parts of URLs against a pattern. The pattern can contain capturing groups that extract parts of the matched URL.
 */
declare class URLPattern {

  /**
   * The **`hasRegExpGroups`** read-only property of the URLPattern interface is a boolean indicating whether or not any of the URLPattern components contain regular expression capturing groups.
   */
  hasRegExpGroups: boolean;

  /**
   * The **`hash`** read-only property of the URLPattern interface is a string containing the pattern used to match the fragment part of a URL.
   */
  hash: string;

  /**
   * The **`hostname`** read-only property of the URLPattern interface is a string containing the pattern used to match the hostname part of a URL.
   */
  hostname: string;

  /**
   * The **`password`** read-only property of the URLPattern interface is a string containing the pattern used to match the password part of a URL.
   */
  password: string;

  /**
   * The **`pathname`** read-only property of the URLPattern interface is a string containing the pattern used to match the pathname part of a URL.
   */
  pathname: string;

  /**
   * The **`port`** read-only property of the URLPattern interface is a string containing the pattern used to match the port part of a URL.
   */
  port: string;

  /**
   * The **`protocol`** read-only property of the URLPattern interface is a string containing the pattern used to match the protocol part of a URL.
   */
  protocol: string;

  /**
   * The **`search`** read-only property of the URLPattern interface is a string containing the pattern used to match the search part of a URL.
   */
  search: string;

  /**
   * The **`username`** read-only property of the URLPattern interface is a string containing the pattern used to match the username part of a URL.
   */
  username: string;

  /**
   * The **`exec()`** method of the URLPattern interface takes a URL or object of URL parts, and returns either an object containing the results of matching the URL to the pattern, or null if the URL does not match the pattern.
   */
  exec(input?: URLPatternInput, baseURL?: string | URL): URLPatternResult | null;

  /**
   * The **`test()`** method of the URLPattern interface takes a URL string or object of URL parts, and returns a boolean indicating if the given input matches the current pattern.
   */
  test(input?: URLPatternInput, baseURL?: string | URL): boolean;

  /**
   * Prototype shared by instances of `URLPattern`. Use it to inspect the instance API.
   */
  static prototype: URLPattern;

  /**
   * Construct an instance with `new URLPattern(input, baseURL, options)`.
   *
   * The **`URLPattern`** interface of the URL Pattern API matches URLs or parts of URLs against a pattern. The pattern can contain capturing groups that extract parts of the matched URL.
   */
  constructor(input: URLPatternInput, baseURL: string | URL, options?: URLPatternOptions);

  /**
   * Construct an instance with `new URLPattern(input, options)`.
   *
   * The **`URLPattern`** interface of the URL Pattern API matches URLs or parts of URLs against a pattern. The pattern can contain capturing groups that extract parts of the matched URL.
   */
  constructor(input?: URLPatternInput, options?: URLPatternOptions);
}
