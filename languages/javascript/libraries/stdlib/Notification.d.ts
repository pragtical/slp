/**
 * The **`Notification`** interface of the Notifications API is used to configure and display desktop notifications to the user.
 */
declare class Notification extends EventTarget {

  /**
   * The **`body`** read-only property of the Notification interface indicates the body string of the notification, as specified in the body option of the Notification() constructor.
   */
  body: string;

  /**
   * The **`data`** read-only property of the Notification interface returns a structured clone of the notification's data, as specified in the data option of the Notification() constructor.
   */
  data: any;

  /**
   * The **`dir`** read-only property of the Notification interface indicates the text direction of the notification, as specified in the dir option of the Notification() constructor.
   */
  dir: NotificationDirection;

  /**
   * The **`icon`** read-only property of the Notification interface contains the URL of an icon to be displayed as part of the notification, as specified in the icon option of the Notification() constructor.
   */
  icon: string;

  /**
   * The **`lang`** read-only property of the Notification interface indicates the language used in the notification, as specified in the lang option of the Notification() constructor.
   */
  lang: string;

  /**
   * Assign a callback for the `click` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Notification/click_event)
   */
  onclick: ((this: Notification, ev: Event) => any) | null;

  /**
   * Assign a callback for the `close` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Notification/close_event)
   */
  onclose: ((this: Notification, ev: Event) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Notification/error_event)
   */
  onerror: ((this: Notification, ev: Event) => any) | null;

  /**
   * Assign a callback for the `show` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Notification/show_event)
   */
  onshow: ((this: Notification, ev: Event) => any) | null;

  /**
   * The **`requireInteraction`** read-only property of the Notification interface returns a boolean value indicating that a notification should remain active until the user clicks or dismisses it, rather than closing automatically.
   */
  requireInteraction: boolean;

  /**
   * The **`silent`** read-only property of the Notification interface specifies whether the notification should be silent, i.e., no sounds or vibrations should be issued regardless of the device settings. This is controlled via the silent option of the Notification() constructor.
   */
  silent: boolean | null;

  /**
   * The **`tag`** read-only property of the Notification interface signifies an identifying tag for the notification, as specified in the tag option of the Notification() constructor.
   */
  tag: string;

  /**
   * The **`title`** read-only property of the Notification interface indicates the title of the notification, as specified in the title parameter of the Notification() constructor.
   */
  title: string;

  /**
   * The **`close()`** method of the Notification interface is used to close/remove a previously displayed notification.
   */
  close(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Notification, ev: NotificationEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Notification, ev: NotificationEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Notification`. Use it to inspect the instance API.
   */
  static prototype: Notification;

  /**
   * Construct an instance with `new Notification(title, options)`.
   *
   * The **`Notification`** interface of the Notifications API is used to configure and display desktop notifications to the user.
   */
  constructor(title: string, options?: NotificationOptions);

  /**
   * The **`permission`** read-only static property of the Notification interface indicates the current permission granted by the user for the current origin to display web notifications.
   */
  static permission: NotificationPermission;

  /**
   * The **`requestPermission()`** static method of the Notification interface requests permission from the user for the current origin to display notifications.
   */
  static requestPermission(deprecatedCallback?: NotificationPermissionCallback): Promise<NotificationPermission>;
}
