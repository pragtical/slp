/**
 * Extends `RTCRtpStreamStats` with rtc sent rtp stream stats behavior. Members include `bytesSent` and `packetsSent`.
 */
declare class RTCSentRtpStreamStats extends RTCRtpStreamStats {

  /**
   * Bytes sent reported in `RTCSentRtpStreamStats`. Check whether the value is available before using it.
   */
  bytesSent: number;

  /**
   * A non-negative integer indicating the number of packets sent on the connection, including those that are known to have been lost.
   */
  packetsSent: number;
}
