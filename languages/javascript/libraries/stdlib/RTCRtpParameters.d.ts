/**
 * Options for rtc rtp. Include `codecs`, `headerExtensions` and `rtcp`.
 */
declare class RTCRtpParameters {

  /**
   * An array of objects, each providing the parameters for one of the transceiver's supported media codecs, ordered by preference.
   */
  codecs: RTCRtpCodecParameters[];

  /**
   * An array of zero or more RTP header extensions, each identifying an extension supported by the sender.
   */
  headerExtensions: RTCRtpHeaderExtensionParameters[];

  /**
   * Required rtcp for `RTCRtpParameters`. Supply the field as `rtcp: RTCRtcpParameters`.
   */
  rtcp: RTCRtcpParameters;
}
