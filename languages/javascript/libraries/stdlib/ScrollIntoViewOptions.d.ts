/**
 * Options for scroll into view. Pass to `Element.scrollIntoView()`. Supported fields include `block` and `inline`.
 */
declare class ScrollIntoViewOptions extends ScrollOptions {

  /**
   * Optional block for `ScrollIntoViewOptions`. Pass to `Element.scrollIntoView()`.
   */
  block: ScrollLogicalPosition;

  /**
   * Optional inline for `ScrollIntoViewOptions`. Pass to `Element.scrollIntoView()`.
   */
  inline: ScrollLogicalPosition;
}
