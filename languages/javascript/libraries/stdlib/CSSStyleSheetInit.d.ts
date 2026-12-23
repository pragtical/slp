/**
 * Pass an options object to `new CSSStyleSheet()`. Supported fields include `baseURL`, `disabled` and `media`.
 */
declare class CSSStyleSheetInit {

  /**
   * A string containing the `baseURL` used to resolve relative URLs in the stylesheet.
   */
  baseURL: string;

  /**
   * A `Boolean` indicating whether the stylesheet is disabled. False by default.
   */
  disabled: boolean;

  /**
   * A `MediaList` containing a list of media rules, or a string containing a single rule.
   */
  media: MediaList | string;
}
