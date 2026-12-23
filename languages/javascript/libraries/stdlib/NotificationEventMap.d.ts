/**
 * Notification event map interface. Pass to `Notification.addEventListener()` and `Notification.removeEventListener()`.
 */
declare class NotificationEventMap {

  /**
   * The `click` event supplies a `Event` to a listener registered for this name.
   */
  click: Event;

  /**
   * The `close` event supplies a `Event` to a listener registered for this name.
   */
  close: Event;

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;

  /**
   * The `show` event supplies a `Event` to a listener registered for this name.
   */
  show: Event;
}
