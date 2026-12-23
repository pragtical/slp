/**
 * Element event map interface. Pass to `Element.addEventListener()` and `Element.removeEventListener()`.
 */
declare class ElementEventMap {

  /**
   * The `fullscreenchange` event supplies a `Event` to a listener registered for this name.
   */
  fullscreenchange: Event;

  /**
   * The `fullscreenerror` event supplies a `Event` to a listener registered for this name.
   */
  fullscreenerror: Event;
}
