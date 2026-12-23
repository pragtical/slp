/**
 * Rtc stats interface. Members include `id`, `timestamp` and `type`.
 */
declare class RTCStats {

  /**
   * ID reported in `RTCStats`. Read it as `string`.
   */
  id: string;

  /**
   * A high resolution timestamp object (`DOMHighResTimeStamp`) object indicating the time at which the sample was taken.
   */
  timestamp: DOMHighResTimeStamp;

  /**
   * Type reported in `RTCStats`. Read it as `RTCStatsType`.
   */
  type: RTCStatsType;
}
