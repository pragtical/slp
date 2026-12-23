/**
 * Extends `GlobalEventHandlersEventMap` with document event map behavior. Pass to `HTMLDocument.addEventListener()` and `HTMLDocument.removeEventListener()`.
 */
declare class DocumentEventMap extends GlobalEventHandlersEventMap {

  /**
   * The `DOMContentLoaded` event supplies a `Event` to a listener registered for this name.
   */
  DOMContentLoaded: Event;

  /**
   * The `fullscreenchange` event supplies a `Event` to a listener registered for this name.
   */
  fullscreenchange: Event;

  /**
   * The `fullscreenerror` event supplies a `Event` to a listener registered for this name.
   */
  fullscreenerror: Event;

  /**
   * The `pointerlockchange` event supplies a `Event` to a listener registered for this name.
   */
  pointerlockchange: Event;

  /**
   * The `pointerlockerror` event supplies a `Event` to a listener registered for this name.
   */
  pointerlockerror: Event;

  /**
   * The `readystatechange` event supplies a `Event` to a listener registered for this name.
   */
  readystatechange: Event;

  /**
   * The `visibilitychange` event supplies a `Event` to a listener registered for this name.
   */
  visibilitychange: Event;
}
