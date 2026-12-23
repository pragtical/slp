/**
 * Rtc dtls transport event map interface. Pass to `RTCDtlsTransport.addEventListener()` and `RTCDtlsTransport.removeEventListener()`.
 */
declare class RTCDtlsTransportEventMap {

  /**
   * The `error` event supplies a `RTCErrorEvent` to a listener registered for this name.
   */
  error: RTCErrorEvent;

  /**
   * The `statechange` event supplies a `Event` to a listener registered for this name.
   */
  statechange: Event;
}
