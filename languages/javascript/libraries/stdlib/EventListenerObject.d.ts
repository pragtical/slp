/**
 * Event listener object interface. Members include `handleEvent`.
 */
declare class EventListenerObject {

  /**
   * Handle event on `EventListenerObject`. Invoke on an existing instance.
   */
  handleEvent(object: Event): void;
}
