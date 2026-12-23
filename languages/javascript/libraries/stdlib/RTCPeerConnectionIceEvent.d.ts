/**
 * The **`RTCPeerConnectionIceEvent`** interface represents events that occur in relation to ICE candidates with the target, usually an RTCPeerConnection.
 */
declare class RTCPeerConnectionIceEvent extends Event {

  /**
   * The read-only **`candidate`** property of the RTCPeerConnectionIceEvent interface returns the RTCIceCandidate associated with the event.
   */
  candidate: RTCIceCandidate | null;

  /**
   * Prototype shared by instances of `RTCPeerConnectionIceEvent`. Use it to inspect the instance API.
   */
  static prototype: RTCPeerConnectionIceEvent;

  /**
   * Construct an instance with `new RTCPeerConnectionIceEvent(type, eventInitDict)`.
   *
   * The **`RTCPeerConnectionIceEvent`** interface represents events that occur in relation to ICE candidates with the target, usually an RTCPeerConnection.
   */
  constructor(type: string, eventInitDict?: RTCPeerConnectionIceEventInit);
}
