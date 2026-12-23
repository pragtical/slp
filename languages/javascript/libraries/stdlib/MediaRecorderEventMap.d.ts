/**
 * Media recorder event map interface. Pass to `MediaRecorder.addEventListener()` and `MediaRecorder.removeEventListener()`.
 */
declare class MediaRecorderEventMap {

  /**
   * The `dataavailable` event supplies a `BlobEvent` to a listener registered for this name.
   */
  dataavailable: BlobEvent;

  /**
   * The `error` event supplies a `ErrorEvent` to a listener registered for this name.
   */
  error: ErrorEvent;

  /**
   * The `pause` event supplies a `Event` to a listener registered for this name.
   */
  pause: Event;

  /**
   * The `resume` event supplies a `Event` to a listener registered for this name.
   */
  resume: Event;

  /**
   * The `start` event supplies a `Event` to a listener registered for this name.
   */
  start: Event;

  /**
   * The `stop` event supplies a `Event` to a listener registered for this name.
   */
  stop: Event;
}
