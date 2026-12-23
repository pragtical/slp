/**
 * Pass an options object to `new RTCPeerConnectionIceEvent()`. Supported fields include `candidate`.
 */
declare class RTCPeerConnectionIceEventInit extends EventInit {

  /**
   * A `RTCIceCandidate` representing the ICE candidate being concerned by the event.
   */
  candidate: RTCIceCandidate | null;
}
