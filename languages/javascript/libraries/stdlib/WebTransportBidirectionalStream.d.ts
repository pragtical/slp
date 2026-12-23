/**
 * The **`WebTransportBidirectionalStream`** interface of the WebTransport API represents a bidirectional stream created by a server or a client that can be used for reliable transport. Provides access to a WebTransportReceiveStream for reading incoming data, and a WebTransportSendStream for writing outgoing data. Available only in secure contexts.
 */
declare class WebTransportBidirectionalStream {

  /**
   * The **`readable`** read-only property of the WebTransportBidirectionalStream interface returns a WebTransportReceiveStream instance that can be used to reliably read incoming data.
   */
  readable: ReadableStream;

  /**
   * The **`writable`** read-only property of the WebTransportBidirectionalStream interface returns a WebTransportSendStream instance that can be used to write outgoing data.
   */
  writable: WritableStream;

  /**
   * Prototype shared by instances of `WebTransportBidirectionalStream`. Use it to inspect the instance API.
   */
  static prototype: WebTransportBidirectionalStream;

  /**
   * Construct an instance with `new WebTransportBidirectionalStream()`.
   *
   * The **`WebTransportBidirectionalStream`** interface of the WebTransport API represents a bidirectional stream created by a server or a client that can be used for reliable transport. Provides access to a WebTransportReceiveStream for reading incoming data, and a WebTransportSendStream for writing outgoing data. Available only in secure contexts.
   */
  constructor();
}
