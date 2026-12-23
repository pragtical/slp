/**
 * The **`WebTransport`** interface of the WebTransport API provides functionality to enable a user agent to connect to an HTTP/3 server, initiate reliable and unreliable transport in either or both directions, and close the connection once it is no longer needed. Available only in secure contexts.
 */
declare class WebTransport {

  /**
   * The **`closed`** read-only property of the WebTransport interface returns a promise that resolves when the transport is closed.
   */
  closed: Promise<WebTransportCloseInfo>;

  /**
   * The **`datagrams`** read-only property of the WebTransport interface returns a WebTransportDatagramDuplexStream instance that can be used to send and receive datagrams — unreliable data transmission.
   */
  datagrams: WebTransportDatagramDuplexStream;

  /**
   * The **`incomingBidirectionalStreams`** read-only property of the WebTransport interface represents one or more bidirectional streams opened by the server. Returns a ReadableStream of WebTransportBidirectionalStream objects. Each one can be used to reliably read data from the server and write data back to it.
   */
  incomingBidirectionalStreams: ReadableStream;

  /**
   * The **`incomingUnidirectionalStreams`** read-only property of the WebTransport interface represents one or more unidirectional streams opened by the server. Returns a ReadableStream of WebTransportReceiveStream objects. Each one can be used to reliably read data from the server.
   */
  incomingUnidirectionalStreams: ReadableStream;

  /**
   * The **`ready`** read-only property of the WebTransport interface returns a promise that resolves when the transport is ready to use.
   */
  ready: Promise<void>;

  /**
   * The **`close()`** method of the WebTransport interface closes an ongoing WebTransport session.
   */
  close(closeInfo?: WebTransportCloseInfo): void;

  /**
   * The **`createBidirectionalStream()`** method of the WebTransport interface asynchronously opens and returns a bidirectional stream.
   */
  createBidirectionalStream(options?: WebTransportSendStreamOptions): Promise<WebTransportBidirectionalStream>;

  /**
   * The **`createUnidirectionalStream()`** method of the WebTransport interface asynchronously opens a unidirectional stream.
   */
  createUnidirectionalStream(options?: WebTransportSendStreamOptions): Promise<WritableStream>;

  /**
   * Prototype shared by instances of `WebTransport`. Use it to inspect the instance API.
   */
  static prototype: WebTransport;

  /**
   * Construct an instance with `new WebTransport(url, options)`.
   *
   * The **`WebTransport`** interface of the WebTransport API provides functionality to enable a user agent to connect to an HTTP/3 server, initiate reliable and unreliable transport in either or both directions, and close the connection once it is no longer needed. Available only in secure contexts.
   */
  constructor(url: string | URL, options?: WebTransportOptions);
}
