/**
 * Event source event map interface. Pass to `EventSource.addEventListener()` and `EventSource.removeEventListener()`.
 */
declare class EventSourceEventMap {

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `open` event supplies a `Event` to a listener registered for this name.
   */
  open: Event;
}
