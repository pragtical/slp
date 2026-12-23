/**
 * The **`RTCError`** interface describes an error which has occurred while handling WebRTC operations. It's based upon the standard DOMException interface that describes general DOM errors.
 */
declare class RTCError extends DOMException {

  /**
   * The RTCError interface's read-only **`errorDetail`** property is a string indicating the WebRTC-specific error code that occurred.
   */
  errorDetail: RTCErrorDetailType;

  /**
   * The RTCError read-only property **`receivedAlert`** specifies the fatal DTLS error which resulted in an alert being received from the remote peer.
   */
  receivedAlert: number | null;

  /**
   * The read-only **`sctpCauseCode`** property in an RTCError object provides the SCTP cause code explaining why the SCTP negotiation failed, if the RTCError represents an SCTP error.
   */
  sctpCauseCode: number | null;

  /**
   * The RTCError interface's read-only property **`sdpLineNumber`** specifies the line number within the SDP at which a syntax error occurred while parsing it.
   */
  sdpLineNumber: number | null;

  /**
   * The read-only **`sentAlert`** property in an RTCError object specifies the DTLS alert number occurred while sending data to the remote peer, if the error represents an outbound DTLS error.
   */
  sentAlert: number | null;

  /**
   * Prototype shared by instances of `RTCError`. Use it to inspect the instance API.
   */
  static prototype: RTCError;

  /**
   * Construct an instance with `new RTCError(init, message)`.
   *
   * The **`RTCError`** interface describes an error which has occurred while handling WebRTC operations. It's based upon the standard DOMException interface that describes general DOM errors.
   */
  constructor(init: RTCErrorInit, message?: string);
}
