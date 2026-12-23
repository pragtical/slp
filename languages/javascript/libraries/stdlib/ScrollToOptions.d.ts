/**
 * Options for scroll to. Pass to `scroll()` and `scrollBy()`. Supported fields include `left` and `top`.
 */
declare class ScrollToOptions extends ScrollOptions {

  /**
   * Specifies the number of pixels along the X axis to scroll the window or element.
   */
  left: number;

  /**
   * Specifies the number of pixels along the Y axis to scroll the window or element.
   */
  top: number;
}
