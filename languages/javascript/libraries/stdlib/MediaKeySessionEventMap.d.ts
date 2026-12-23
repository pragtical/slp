/**
 * Media key session event map interface. Pass to `MediaKeySession.addEventListener()` and `MediaKeySession.removeEventListener()`.
 */
declare class MediaKeySessionEventMap {

  /**
   * The `keystatuseschange` event supplies a `Event` to a listener registered for this name.
   */
  keystatuseschange: Event;

  /**
   * The `message` event supplies a `MediaKeyMessageEvent` to a listener registered for this name.
   */
  message: MediaKeyMessageEvent;
}
