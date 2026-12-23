/**
 * Rtc rtp capabilities interface. Members include `codecs` and `headerExtensions`.
 */
declare class RTCRtpCapabilities {

  /**
   * An array of objects, each providing the parameters for one of the transceiver's supported media codecs, ordered by preference.
   */
  codecs: RTCRtpCodec[];

  /**
   * An array of zero or more RTP header extensions, each identifying an extension supported by the sender.
   */
  headerExtensions: RTCRtpHeaderExtensionCapability[];
}
