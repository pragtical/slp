/**
 * Visual viewport event map interface. Pass to `VisualViewport.addEventListener()` and `VisualViewport.removeEventListener()`.
 */
declare class VisualViewportEventMap {

  /**
   * The `resize` event supplies a `Event` to a listener registered for this name.
   */
  resize: Event;

  /**
   * The `scroll` event supplies a `Event` to a listener registered for this name.
   */
  scroll: Event;
}
