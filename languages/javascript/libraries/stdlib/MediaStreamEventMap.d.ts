/**
 * Media stream event map interface. Pass to `MediaStream.addEventListener()` and `MediaStream.removeEventListener()`.
 */
declare class MediaStreamEventMap {

  /**
   * The `addtrack` event supplies a `MediaStreamTrackEvent` to a listener registered for this name.
   */
  addtrack: MediaStreamTrackEvent;

  /**
   * The `removetrack` event supplies a `MediaStreamTrackEvent` to a listener registered for this name.
   */
  removetrack: MediaStreamTrackEvent;
}
