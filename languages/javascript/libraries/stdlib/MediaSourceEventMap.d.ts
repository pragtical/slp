/**
 * Media source event map interface. Pass to `MediaSource.addEventListener()` and `MediaSource.removeEventListener()`.
 */
declare class MediaSourceEventMap {

  /**
   * The `sourceclose` event supplies a `Event` to a listener registered for this name.
   */
  sourceclose: Event;

  /**
   * The `sourceended` event supplies a `Event` to a listener registered for this name.
   */
  sourceended: Event;

  /**
   * The `sourceopen` event supplies a `Event` to a listener registered for this name.
   */
  sourceopen: Event;
}
