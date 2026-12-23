/**
 * Offscreen canvas event map interface. Pass to `OffscreenCanvas.addEventListener()` and `OffscreenCanvas.removeEventListener()`.
 */
declare class OffscreenCanvasEventMap {

  /**
   * The `contextlost` event supplies a `Event` to a listener registered for this name.
   */
  contextlost: Event;

  /**
   * The `contextrestored` event supplies a `Event` to a listener registered for this name.
   */
  contextrestored: Event;
}
