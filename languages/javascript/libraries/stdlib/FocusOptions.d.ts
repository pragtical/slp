/**
 * Options for focus. Pass to `HTMLOrSVGElement.focus()`. Supported fields include `focusVisible` and `preventScroll`.
 */
declare class FocusOptions {

  /**
   * A boolean value that should be set to `true` to force, or `false` to prevent visible indication that the element is focused.
   */
  focusVisible: boolean;

  /**
   * Optional prevent scroll for `FocusOptions`. Pass to `HTMLOrSVGElement.focus()`.
   */
  preventScroll: boolean;
}
