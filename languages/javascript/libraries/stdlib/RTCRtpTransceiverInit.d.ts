/**
 * Options for rtc rtp transceiver. Pass to `RTCPeerConnection.addTransceiver()`. Supported fields include `direction`, `sendEncodings` and `streams`.
 */
declare class RTCRtpTransceiverInit {

  /**
   * The `RTCRtpTransceiver` property `direction` is a string that indicates the transceiver's _preferred_ directionality.
   */
  direction: RTCRtpTransceiverDirection;

  /**
   * An array of encodings to allow when sending RTP media from the `RTCRtpSender`.
   */
  sendEncodings: RTCRtpEncodingParameters[];

  /**
   * A list of `MediaStream` objects to add to the transceiver's `RTCRtpReceiver`; when the remote peer's `RTCPeerConnection`'s `track` event occurs, these are the streams that will be specified by that event.
   */
  streams: MediaStream[];
}
