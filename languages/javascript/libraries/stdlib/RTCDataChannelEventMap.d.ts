/**
 * Rtc data channel event map interface. Pass to `RTCDataChannel.addEventListener()` and `RTCDataChannel.removeEventListener()`.
 */
declare class RTCDataChannelEventMap {

  /**
   * The `bufferedamountlow` event supplies a `Event` to a listener registered for this name.
   */
  bufferedamountlow: Event;

  /**
   * The `close` event supplies a `Event` to a listener registered for this name.
   */
  close: Event;

  /**
   * The `closing` event supplies a `Event` to a listener registered for this name.
   */
  closing: Event;

  /**
   * The `error` event supplies a `RTCErrorEvent` to a listener registered for this name.
   */
  error: RTCErrorEvent;

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `open` event supplies a `Event` to a listener registered for this name.
   */
  open: Event;
}
