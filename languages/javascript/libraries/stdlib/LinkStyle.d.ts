/**
 * Link style interface. Members include `sheet`.
 */
declare class LinkStyle {

  /**
   * The `sheet` read-only property of the `HTMLLinkElement` interface contains the stylesheet associated with that element.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLLinkElement/sheet)
   */
  sheet: CSSStyleSheet | null;
}
