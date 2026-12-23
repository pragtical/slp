/**
 * Options for rtc rtp send. Pass to `RTCRtpSender.setParameters()`. Include `encodings` and `transactionId`.
 */
declare class RTCRtpSendParameters extends RTCRtpParameters {

  /**
   * Optional degradation preference for `RTCRtpSendParameters`. Pass to `RTCRtpSender.setParameters()`.
   */
  degradationPreference: RTCDegradationPreference;

  /**
   * An array of objects, each specifying the parameters for a single codec that could be used to encode the track's media.
   */
  encodings: RTCRtpEncodingParameters[];

  /**
   * A string containing a unique ID.
   */
  transactionId: string;
}
