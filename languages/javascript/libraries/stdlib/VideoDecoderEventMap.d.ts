/**
 * Video decoder event map interface. Pass to `VideoDecoder.addEventListener()` and `VideoDecoder.removeEventListener()`.
 */
declare class VideoDecoderEventMap {

  /**
   * The `dequeue` event supplies a `Event` to a listener registered for this name.
   */
  dequeue: Event;
}
