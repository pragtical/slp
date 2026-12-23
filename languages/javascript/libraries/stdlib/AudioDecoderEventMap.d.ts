/**
 * Audio decoder event map interface. Pass to `AudioDecoder.addEventListener()` and `AudioDecoder.removeEventListener()`.
 */
declare class AudioDecoderEventMap {

  /**
   * The `dequeue` event supplies a `Event` to a listener registered for this name.
   */
  dequeue: Event;
}
