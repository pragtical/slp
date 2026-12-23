/**
 * The **`PageTransitionEvent`** event object is available inside handler functions for the pageshow and pagehide events, fired when a document is being loaded or unloaded.
 */
declare class PageTransitionEvent extends Event {

  /**
   * The **`persisted`** read-only property indicates if a webpage is loading from a cache.
   */
  persisted: boolean;

  /**
   * Prototype shared by instances of `PageTransitionEvent`. Use it to inspect the instance API.
   */
  static prototype: PageTransitionEvent;

  /**
   * Construct an instance with `new PageTransitionEvent(type, eventInitDict)`.
   *
   * The **`PageTransitionEvent`** event object is available inside handler functions for the pageshow and pagehide events, fired when a document is being loaded or unloaded.
   */
  constructor(type: string, eventInitDict?: PageTransitionEventInit);
}
