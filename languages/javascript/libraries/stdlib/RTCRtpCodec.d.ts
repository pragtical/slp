/**
 * Rtc rtp codec interface. Pass to `RTCRtpTransceiver.setCodecPreferences()`.
 */
declare class RTCRtpCodec {

  /**
   * A positive integer indicating the number of channels supported by the codec.
   */
  channels: number;

  /**
   * A positive integer specifying the codec's clock rate in Hertz (Hz).
   */
  clockRate: number;

  /**
   * A string indicating the codec's MIME media type and subtype, specified as a string of the form `"type/subtype"`.
   */
  mimeType: string;

  /**
   * A string giving the format specific parameters field from the `a=fmtp` line in the `SDP` which corresponds to the codec, if the field is present.
   */
  sdpFmtpLine: string;
}
