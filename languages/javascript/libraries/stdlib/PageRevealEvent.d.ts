/**
 * The **`PageRevealEvent`** event object is made available inside handler functions for the pagereveal event.
 */
declare class PageRevealEvent extends Event {

  /**
   * The **`viewTransition`** read-only property of the PageRevealEvent interface contains a ViewTransition object representing the active view transition for the cross-document navigation.
   */
  viewTransition: ViewTransition | null;

  /**
   * Prototype shared by instances of `PageRevealEvent`. Use it to inspect the instance API.
   */
  static prototype: PageRevealEvent;

  /**
   * Construct an instance with `new PageRevealEvent(type, eventInitDict)`.
   *
   * The **`PageRevealEvent`** event object is made available inside handler functions for the pagereveal event.
   */
  constructor(type: string, eventInitDict?: PageRevealEventInit);
}
