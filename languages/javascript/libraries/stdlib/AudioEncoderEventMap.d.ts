/**
 * Audio encoder event map interface. Pass to `AudioEncoder.addEventListener()` and `AudioEncoder.removeEventListener()`.
 */
declare class AudioEncoderEventMap {

  /**
   * The `dequeue` event supplies a `Event` to a listener registered for this name.
   */
  dequeue: Event;
}
