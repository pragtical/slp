/**
 * Extends `RTCStats` with rtc rtp stream stats behavior. Members include `codecId`, `kind`, `ssrc` and `transportId`.
 */
declare class RTCRtpStreamStats extends RTCStats {

  /**
   * Codec ID reported in `RTCRtpStreamStats`. Check whether the value is available before using it.
   */
  codecId: string;

  /**
   * Kind reported in `RTCRtpStreamStats`. Read it as `string`.
   */
  kind: string;

  /**
   * Ssrc reported in `RTCRtpStreamStats`. Read it as `number`.
   */
  ssrc: number;

  /**
   * Transport ID reported in `RTCRtpStreamStats`. Check whether the value is available before using it.
   */
  transportId: string;
}
