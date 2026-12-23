/**
 * Options for notification. Pass to `ServiceWorkerRegistration.showNotification()`. Supported fields include `badge`, `body`, `data` and `dir`.
 */
declare class NotificationOptions {

  /**
   * A string containing the URL of a small icon representing the web application itself.
   */
  badge: string;

  /**
   * A string representing the body text of the notification, which is displayed below the title.
   */
  body: string;

  /**
   * Arbitrary data that you want associated with the notification.
   */
  data: any;

  /**
   * The direction in which to display the notification.
   */
  dir: NotificationDirection;

  /**
   * A string containing the URL of a small image that reinforces the notification — for example, an app logo or a photo of the message sender.
   */
  icon: string;

  /**
   * The notification's language, as specified using a string representing a `BCP 47 language tag`.
   */
  lang: string;

  /**
   * Indicates that a notification should remain active until the user clicks or dismisses it, rather than closing automatically.
   */
  requireInteraction: boolean;

  /**
   * A boolean value specifying whether the notification should be silent, i.e., no sounds or vibrations should be issued regardless of the device settings.
   */
  silent: boolean | null;

  /**
   * A string representing an identifying tag for the notification.
   */
  tag: string;
}
