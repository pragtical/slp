/**
 * Options for rtc rtp codec. Include `payloadType`.
 */
declare class RTCRtpCodecParameters extends RTCRtpCodec {

  /**
   * The RTP payload type used to identify this codec.
   */
  payloadType: number;
}
