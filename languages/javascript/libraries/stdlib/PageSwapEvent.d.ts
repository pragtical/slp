/**
 * The **`PageSwapEvent`** event object is made available inside handler functions for the pageswap event.
 */
declare class PageSwapEvent extends Event {

  /**
   * The **`activation`** read-only property of the PageSwapEvent interface contains a NavigationActivation object containing the navigation type and current and destination document history entries for a same-origin navigation.
   */
  activation: NavigationActivation | null;

  /**
   * The **`viewTransition`** read-only property of the PageRevealEvent interface contains a ViewTransition object representing the active view transition for the cross-document navigation.
   */
  viewTransition: ViewTransition | null;

  /**
   * Prototype shared by instances of `PageSwapEvent`. Use it to inspect the instance API.
   */
  static prototype: PageSwapEvent;

  /**
   * Construct an instance with `new PageSwapEvent(type, eventInitDict)`.
   *
   * The **`PageSwapEvent`** event object is made available inside handler functions for the pageswap event.
   */
  constructor(type: string, eventInitDict?: PageSwapEventInit);
}
