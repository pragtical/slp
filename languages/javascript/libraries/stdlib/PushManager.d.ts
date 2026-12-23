/**
 * The **`PushManager`** interface of the Push API provides a way to receive notifications from third-party servers as well as request URLs for push notifications. Available only in secure contexts.
 */
declare class PushManager {

  /**
   * The **`PushManager.getSubscription()`** method of the PushManager interface retrieves an existing push subscription.
   */
  getSubscription(): Promise<PushSubscription | null>;

  /**
   * The **`permissionState()`** method of the PushManager interface returns a Promise that resolves to a string indicating the permission state of the push manager. Possible values are 'prompt', 'denied', or 'granted'.
   */
  permissionState(options?: PushSubscriptionOptionsInit): Promise<PermissionState>;

  /**
   * The **`subscribe()`** method of the PushManager interface subscribes to a push service.
   */
  subscribe(options?: PushSubscriptionOptionsInit): Promise<PushSubscription>;

  /**
   * Prototype shared by instances of `PushManager`. Use it to inspect the instance API.
   */
  static prototype: PushManager;

  /**
   * Construct an instance with `new PushManager()`.
   *
   * The **`PushManager`** interface of the Push API provides a way to receive notifications from third-party servers as well as request URLs for push notifications. Available only in secure contexts.
   */
  constructor();

  /**
   * The **`supportedContentEncodings`** read-only static property of the PushManager interface returns an array of supported content codings that can be used to encrypt the payload of a push message.
   */
  static supportedContentEncodings: ReadonlyArray<string>;
}
