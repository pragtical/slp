/**
 * Extends `MessageEventTargetEventMap` with message port event map behavior. Pass to `MessagePort.addEventListener()` and `MessagePort.removeEventListener()`.
 */
declare class MessagePortEventMap extends MessageEventTargetEventMap {

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `messageerror` event supplies a `MessageEvent` to a listener registered for this name.
   */
  messageerror: MessageEvent;
}
