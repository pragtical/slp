/**
 * Options for rtc. Pass to `RTCPeerConnection.setConfiguration()`. Supported fields include `bundlePolicy`, `certificates`, `iceCandidatePoolSize` and `iceServers`.
 */
declare class RTCConfiguration {

  /**
   * Specifies how to handle negotiation of candidates when the remote peer is not compatible with the SDP BUNDLE standard. If the remote endpoint is BUNDLE-aware, all media tracks and data channels are bundled onto a single transport at the completion of negotiation, regardless of policy used, and any superfluous transports that were created initially are closed at that point.
   */
  bundlePolicy: RTCBundlePolicy;

  /**
   * An `Array` of objects of type `RTCCertificate` which are used by the connection for authentication. If this property isn't specified, a set of certificates is generated automatically for each `RTCPeerConnection` instance. Although only one certificate is used by a given connection, providing certificates for multiple algorithms may improve the odds of successfully connecting in some circumstances.
   */
  certificates: RTCCertificate[];

  /**
   * An integer from 0 to 255 that specifies how many sets of ICE candidates to gather in advance, before `RTCPeerConnection.setLocalDescription()` is called.
   */
  iceCandidatePoolSize: number;

  /**
   * Optional ice servers for `RTCConfiguration`. Pass to `RTCPeerConnection.setConfiguration()`.
   */
  iceServers: RTCIceServer[];

  /**
   * Optional ice transport policy for `RTCConfiguration`. Pass to `RTCPeerConnection.setConfiguration()`.
   */
  iceTransportPolicy: RTCIceTransportPolicy;

  /**
   * Optional rtcp mux policy for `RTCConfiguration`. Pass to `RTCPeerConnection.setConfiguration()`.
   */
  rtcpMuxPolicy: RTCRtcpMuxPolicy;
}
