/**
 * Web transport close info interface. Pass to `WebTransport.close()`.
 */
declare class WebTransportCloseInfo {

  /**
   * A number representing the error code for the error.
   */
  closeCode: number;

  /**
   * A string representing the reason for closing the `WebTransport`.
   */
  reason: string;
}
