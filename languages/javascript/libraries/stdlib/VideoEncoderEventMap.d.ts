/**
 * Video encoder event map interface. Pass to `VideoEncoder.addEventListener()` and `VideoEncoder.removeEventListener()`.
 */
declare class VideoEncoderEventMap {

  /**
   * The `dequeue` event supplies a `Event` to a listener registered for this name.
   */
  dequeue: Event;
}
