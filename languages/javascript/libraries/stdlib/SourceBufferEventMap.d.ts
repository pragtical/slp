/**
 * Source buffer event map interface. Pass to `SourceBuffer.addEventListener()` and `SourceBuffer.removeEventListener()`.
 */
declare class SourceBufferEventMap {

  /**
   * The `abort` event supplies a `Event` to a listener registered for this name.
   */
  abort: Event;

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;

  /**
   * The `update` event supplies a `Event` to a listener registered for this name.
   */
  update: Event;

  /**
   * The `updateend` event supplies a `Event` to a listener registered for this name.
   */
  updateend: Event;

  /**
   * The `updatestart` event supplies a `Event` to a listener registered for this name.
   */
  updatestart: Event;
}
