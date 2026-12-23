/**
 * Extends `RTCRtpStreamStats` with rtc received rtp stream stats behavior. Members include `jitter`, `packetsLost` and `packetsReceived`.
 */
declare class RTCReceivedRtpStreamStats extends RTCRtpStreamStats {

  /**
   * Jitter reported in `RTCReceivedRtpStreamStats`. Check whether the value is available before using it.
   */
  jitter: number;

  /**
   * A non-negative integer indicating the number of packets lost on the connection.
   */
  packetsLost: number;

  /**
   * A non-negative integer indicating the total number of packets received on the connection, including packets that were not processable.
   */
  packetsReceived: number;
}
