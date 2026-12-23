/**
 * The **`WebTransportError`** interface of the WebTransport API represents an error related to the API, which can arise from server errors, network connection problems, or client-initiated abort operations (for example, arising from a WritableStream.abort() call). Available only in secure contexts.
 */
declare class WebTransportError extends DOMException {

  /**
   * The **`source`** read-only property of the WebTransportError interface returns an enumerated value indicating the source of the error.
   */
  source: WebTransportErrorSource;

  /**
   * The **`streamErrorCode`** read-only property of the WebTransportError interface returns a number in the range 0-255 indicating the application protocol error code for this error, or null if one is not available.
   */
  streamErrorCode: number | null;

  /**
   * Prototype shared by instances of `WebTransportError`. Use it to inspect the instance API.
   */
  static prototype: WebTransportError;

  /**
   * Construct an instance with `new WebTransportError(message, options)`.
   *
   * The **`WebTransportError`** interface of the WebTransport API represents an error related to the API, which can arise from server errors, network connection problems, or client-initiated abort operations (for example, arising from a WritableStream.abort() call). Available only in secure contexts.
   */
  constructor(message?: string, options?: WebTransportErrorOptions);
}
