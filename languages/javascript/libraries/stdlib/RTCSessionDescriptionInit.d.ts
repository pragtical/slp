/**
 * Pass an options object to `new RTCSessionDescription()`. Pass to `RTCPeerConnection.setRemoteDescription()`. Include `type`.
 */
declare class RTCSessionDescriptionInit {

  /**
   * Set the initial `sdp` value for `RTCSessionDescription`. The property `RTCSessionDescription.sdp` is a read-only string containing the `SDP` which describes the session.
   */
  sdp: string;

  /**
   * Set the initial `type` value for `RTCSessionDescription`. The property `RTCSessionDescription.type` is a read-only string value which describes the description's type.
   */
  type: RTCSdpType;
}
