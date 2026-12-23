/**
 * The **`ReadableStreamBYOBRequest`** interface of the Streams API represents a "pull request" for data from an underlying source that will made as a zero-copy transfer to a consumer (bypassing the stream's internal queues).
 */
declare class ReadableStreamBYOBRequest {

  /**
   * The **`view`** getter property of the ReadableStreamBYOBRequest interface returns the current view.
   */
  view: ArrayBufferView<ArrayBuffer> | null;

  /**
   * The **`respond()`** method of the ReadableStreamBYOBRequest interface is used to signal to the associated readable byte stream that the specified number of bytes were written into the ReadableStreamBYOBRequest.view.
   */
  respond(bytesWritten: number): void;

  /**
   * The **`respondWithNewView()`** method of the ReadableStreamBYOBRequest interface specifies a new view that the consumer of the associated readable byte stream should write to instead of ReadableStreamBYOBRequest.view.
   */
  respondWithNewView(view: ArrayBufferView<ArrayBuffer>): void;

  /**
   * Prototype shared by instances of `ReadableStreamBYOBRequest`. Use it to inspect the instance API.
   */
  static prototype: ReadableStreamBYOBRequest;

  /**
   * Construct an instance with `new ReadableStreamBYOBRequest()`.
   *
   * The **`ReadableStreamBYOBRequest`** interface of the Streams API represents a "pull request" for data from an underlying source that will made as a zero-copy transfer to a consumer (bypassing the stream's internal queues).
   */
  constructor();
}
