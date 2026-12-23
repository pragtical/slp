/**
 * Rtc ice server interface. Members include `credential`, `urls` and `username`.
 */
declare class RTCIceServer {

  /**
   * The credential to use when logging into the server. This is only used if the object represents a TURN server.
   */
  credential: string;

  /**
   * Required urls for `RTCIceServer`. Supply the field as `urls: string | string[]`.
   */
  urls: string | string[];

  /**
   * Optional username for `RTCIceServer`. Supply the field as `username: string`.
   */
  username: string;
}
