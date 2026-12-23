/**
 * Message event target event map interface. Pass to `MessageEventTarget.addEventListener()` and `MessageEventTarget.removeEventListener()`.
 */
declare class MessageEventTargetEventMap {

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `messageerror` event supplies a `MessageEvent` to a listener registered for this name.
   */
  messageerror: MessageEvent;
}
