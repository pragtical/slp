/**
 * Options for rtc rtcp. Supported fields include `cname` and `reducedSize`.
 */
declare class RTCRtcpParameters {

  /**
   * A read-only string giving the canonical name (CNAME) used by RTCP (e.g., in SDES messages).
   */
  cname: string;

  /**
   * A read-only boolean that is `True` if reduced size RTCP is configured (`5506`), and `False` if compound RTCP is specified (`3550`).
   */
  reducedSize: boolean;
}
