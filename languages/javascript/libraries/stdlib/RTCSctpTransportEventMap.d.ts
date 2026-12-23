/**
 * Rtc sctp transport event map interface. Pass to `RTCSctpTransport.addEventListener()` and `RTCSctpTransport.removeEventListener()`.
 */
declare class RTCSctpTransportEventMap {

  /**
   * The `statechange` event supplies a `Event` to a listener registered for this name.
   */
  statechange: Event;
}
