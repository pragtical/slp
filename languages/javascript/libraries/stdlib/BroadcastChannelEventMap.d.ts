/**
 * Broadcast channel event map interface. Pass to `BroadcastChannel.addEventListener()` and `BroadcastChannel.removeEventListener()`.
 */
declare class BroadcastChannelEventMap {

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `messageerror` event supplies a `MessageEvent` to a listener registered for this name.
   */
  messageerror: MessageEvent;
}
