/**
 * Options for push subscription options. Pass to `PushManager.permissionState()` and `PushManager.subscribe()`. Supported fields include `applicationServerKey` and `userVisibleOnly`.
 */
declare class PushSubscriptionOptionsInit {

  /**
   * Set the initial `applicationServerKey` value for `PushSubscription`. The `applicationServerKey` read-only property of the `PushSubscriptionOptions` interface contains the public key used by the push server.
   */
  applicationServerKey: BufferSource | string | null;

  /**
   * Set the initial `userVisibleOnly` value for `PushSubscription`. The `userVisibleOnly` read-only property of the `PushSubscriptionOptions` interface indicates if the returned push subscription will only be used for messages whose effect is made visible to the user.
   */
  userVisibleOnly: boolean;
}
