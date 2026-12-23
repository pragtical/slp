/**
 * The **`PushSubscriptionOptions`** interface of the Push API represents the options associated with a push subscription. Available only in secure contexts.
 */
declare class PushSubscriptionOptions {

  /**
   * The **`applicationServerKey`** read-only property of the PushSubscriptionOptions interface contains the public key used by the push server.
   */
  applicationServerKey: ArrayBuffer | null;

  /**
   * The **`userVisibleOnly`** read-only property of the PushSubscriptionOptions interface indicates if the returned push subscription will only be used for messages whose effect is made visible to the user.
   */
  userVisibleOnly: boolean;

  /**
   * Prototype shared by instances of `PushSubscriptionOptions`. Use it to inspect the instance API.
   */
  static prototype: PushSubscriptionOptions;

  /**
   * Construct an instance with `new PushSubscriptionOptions()`.
   *
   * The **`PushSubscriptionOptions`** interface of the Push API represents the options associated with a push subscription. Available only in secure contexts.
   */
  constructor();
}
