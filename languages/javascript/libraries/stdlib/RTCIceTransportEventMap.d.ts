/**
 * Rtc ice transport event map interface. Pass to `RTCIceTransport.addEventListener()` and `RTCIceTransport.removeEventListener()`.
 */
declare class RTCIceTransportEventMap {

  /**
   * The `gatheringstatechange` event supplies a `Event` to a listener registered for this name.
   */
  gatheringstatechange: Event;

  /**
   * The `selectedcandidatepairchange` event supplies a `Event` to a listener registered for this name.
   */
  selectedcandidatepairchange: Event;

  /**
   * The `statechange` event supplies a `Event` to a listener registered for this name.
   */
  statechange: Event;
}
