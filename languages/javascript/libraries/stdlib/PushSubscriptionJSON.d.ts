/**
 * Push subscription JSON interface. Returned by `PushSubscription.toJSON()`.
 */
declare class PushSubscriptionJSON {

  /**
   * The `endpoint` read-only property of the `PushSubscription` interface returns a string containing the endpoint associated with the push subscription.
   */
  endpoint: string;

  /**
   * The `expirationTime` read-only property of the `PushSubscription` interface returns a `DOMHighResTimeStamp` of the subscription expiration time associated with the push subscription, if there is one, or `null` otherwise.
   */
  expirationTime: EpochTimeStamp | null;

  /**
   * Optional keys for `PushSubscriptionJSON`. Returned by `PushSubscription.toJSON()`.
   */
  keys: Record<string, string>;
}
