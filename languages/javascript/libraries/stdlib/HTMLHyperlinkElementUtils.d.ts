/**
 * HTML hyperlink element utils interface. Members include `hash`, `host`, `hostname` and `href`.
 */
declare class HTMLHyperlinkElementUtils {

  /**
   * Returns the hyperlink's URL's fragment (includes leading "#" if non-empty).
   */
  hash: string;

  /**
   * Returns the hyperlink's URL's host and port (if different from the default port for the scheme).
   */
  host: string;

  /**
   * Returns the hyperlink's URL's host.
   */
  hostname: string;

  /**
   * Returns the hyperlink's URL.
   */
  href: string;

  /**
   * To string on `HTMLHyperlinkElementUtils`. Returns `string`.
   */
  toString(): string;

  /**
   * Returns the hyperlink's URL's origin.
   */
  origin: string;

  /**
   * Returns the hyperlink's URL's password.
   */
  password: string;

  /**
   * Returns the hyperlink's URL's path.
   */
  pathname: string;

  /**
   * Returns the hyperlink's URL's port.
   */
  port: string;

  /**
   * Returns the hyperlink's URL's scheme.
   */
  protocol: string;

  /**
   * Returns the hyperlink's URL's query (includes leading "?" if non-empty).
   */
  search: string;

  /**
   * Returns the hyperlink's URL's username.
   */
  username: string;
}
