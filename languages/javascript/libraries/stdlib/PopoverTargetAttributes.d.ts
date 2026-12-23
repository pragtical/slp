/**
 * Popover target attributes interface. Members include `popoverTargetAction` and `popoverTargetElement`.
 */
declare class PopoverTargetAttributes {

  /**
   * The `popoverTargetAction` property of the `HTMLButtonElement` interface gets and sets the action to be performed (`"hide"`, `"show"`, or `"toggle"`) on a popover element being controlled by a button.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLButtonElement/popoverTargetAction)
   */
  popoverTargetAction: string;

  /**
   * The `popoverTargetElement` property of the `HTMLButtonElement` interface gets and sets the popover element to control via a button.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLButtonElement/popoverTargetElement)
   */
  popoverTargetElement: Element | null;
}
