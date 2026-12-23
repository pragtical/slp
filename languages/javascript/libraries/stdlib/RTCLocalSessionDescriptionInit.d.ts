/**
 * Options for rtc local session description. Pass to `RTCPeerConnection.setLocalDescription()`. Supported fields include `sdp` and `type`.
 */
declare class RTCLocalSessionDescriptionInit {

  /**
   * A string containing the SDP describing the session. If sdp is not provided, it defaults to an empty string. If `type` is `"rollback"`, `sdp` must be null or an empty string.
   */
  sdp: string;

  /**
   * A string indicating the type of the session description. If you don't explicitly provide a session description, the WebRTC runtime will try to handle it correctly. If the signaling state is one of `stable`, `have-local-offer`, or `have-remote-pranswer`, the WebRTC runtime automatically creates a new offer and sets that as the new local description.
   */
  type: RTCSdpType;
}
