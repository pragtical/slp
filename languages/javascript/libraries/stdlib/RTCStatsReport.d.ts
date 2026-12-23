/**
 * The **`RTCStatsReport`** interface of the WebRTC API provides a statistics report for a RTCPeerConnection, RTCRtpSender, or RTCRtpReceiver.
 */
declare class RTCStatsReport extends ReadonlyMap {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: any, key: string, parent: RTCStatsReport) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `RTCStatsReport`. Use it to inspect the instance API.
   */
  static prototype: RTCStatsReport;

  /**
   * Construct an instance with `new RTCStatsReport()`.
   *
   * The **`RTCStatsReport`** interface of the WebRTC API provides a statistics report for a RTCPeerConnection, RTCRtpSender, or RTCRtpReceiver.
   */
  constructor();
}
