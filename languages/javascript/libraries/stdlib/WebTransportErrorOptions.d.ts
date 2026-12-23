/**
 * Options for web transport error. Supported fields include `source` and `streamErrorCode`.
 */
declare class WebTransportErrorOptions {

  /**
   * Set the initial `source` value for `WebTransportError`. The `source` read-only property of the `WebTransportError` interface returns an enumerated value indicating the source of the error.
   */
  source: WebTransportErrorSource;

  /**
   * A number in the range 0-255 indicating the application protocol error code for this error.
   */
  streamErrorCode: number | null;
}
