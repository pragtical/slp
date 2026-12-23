/**
 * The **`PushSubscription`** interface of the Push API provides a subscription's URL endpoint along with the public key and secrets that should be used for encrypting push messages to this subscription. This information must be passed to the application server, using any desired application-specific method. Available only in secure contexts.
 */
declare class PushSubscription {

  /**
   * The **`endpoint`** read-only property of the PushSubscription interface returns a string containing the endpoint associated with the push subscription.
   */
  endpoint: string;

  /**
   * The **`expirationTime`** read-only property of the PushSubscription interface returns a DOMHighResTimeStamp of the subscription expiration time associated with the push subscription, if there is one, or null otherwise.
   */
  expirationTime: EpochTimeStamp | null;

  /**
   * The **`options`** read-only property of the PushSubscription interface is an object containing the options used to create the subscription.
   */
  options: PushSubscriptionOptions;

  /**
   * The **`getKey()`** method of the PushSubscription interface returns an ArrayBuffer representing a client public key, which can then be sent to a server and used in encrypting push message data.
   */
  getKey(name: PushEncryptionKeyName): ArrayBuffer | null;

  /**
   * The **`toJSON()`** method of the PushSubscription interface is a standard serializer: it returns a JSON representation of the subscription properties, providing a useful shortcut.
   */
  toJSON(): PushSubscriptionJSON;

  /**
   * The **`unsubscribe()`** method of the PushSubscription interface returns a Promise that resolves to a boolean value when the current subscription is successfully unsubscribed.
   */
  unsubscribe(): Promise<boolean>;

  /**
   * Prototype shared by instances of `PushSubscription`. Use it to inspect the instance API.
   */
  static prototype: PushSubscription;

  /**
   * Construct an instance with `new PushSubscription()`.
   *
   * The **`PushSubscription`** interface of the Push API provides a subscription's URL endpoint along with the public key and secrets that should be used for encrypting push messages to this subscription. This information must be passed to the application server, using any desired application-specific method. Available only in secure contexts.
   */
  constructor();
}
