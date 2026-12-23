/**
 * Web socket event map interface. Pass to `WebSocket.addEventListener()` and `WebSocket.removeEventListener()`.
 */
declare class WebSocketEventMap {

  /**
   * The `close` event supplies a `CloseEvent` to a listener registered for this name.
   */
  close: CloseEvent;

  /**
   * The `error` event supplies a `Event` to a listener registered for this name.
   */
  error: Event;

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `open` event supplies a `Event` to a listener registered for this name.
   */
  open: Event;
}
