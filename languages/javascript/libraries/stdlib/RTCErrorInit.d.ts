/**
 * Pass an options object to `new RTCError()`. Include `errorDetail`.
 */
declare class RTCErrorInit {

  /**
   * A string specifying the WebRTC-specific error code identifying the type of error that occurred.
   */
  errorDetail: RTCErrorDetailType;

  /**
   * Optional HTTP request status code for `RTCErrorInit`. Supply the field as `httpRequestStatusCode: number`.
   */
  httpRequestStatusCode: number;

  /**
   * A positive integer value indicating a fatal `DTLS` error that was received from the network.
   */
  receivedAlert: number;

  /**
   * An integer specifying the `SCTP` cause code that indicates the cause of the failed SCTP negotiation.
   */
  sctpCauseCode: number;

  /**
   * An integer identifying the `SDP` message line number at which a syntax error occurred.
   */
  sdpLineNumber: number;

  /**
   * A positive integer indicating a fatal DTLS error that was sent out by this device.
   */
  sentAlert: number;
}
