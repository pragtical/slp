/**
 * The **`ReadableByteStreamController`** interface of the Streams API represents a controller for a readable byte stream. It allows control of the state and internal queue of a ReadableStream with an underlying byte source, and enables efficient zero-copy transfer of data from the underlying source to a consumer when the stream's internal queue is empty.
 */
declare class ReadableByteStreamController {

  /**
   * The **`byobRequest`** read-only property of the ReadableByteStreamController interface returns the current BYOB request, or null if there are no pending requests.
   */
  byobRequest: ReadableStreamBYOBRequest | null;

  /**
   * The **`desiredSize`** read-only property of the ReadableByteStreamController interface returns the number of bytes required to fill the stream's internal queue to its "desired size".
   */
  desiredSize: number | null;

  /**
   * The **`close()`** method of the ReadableByteStreamController interface closes the associated stream.
   */
  close(): void;

  /**
   * The **`enqueue()`** method of the ReadableByteStreamController interface enqueues a given chunk on the associated readable byte stream (the chunk is transferred into the stream's internal queues).
   */
  enqueue(chunk: ArrayBufferView<ArrayBuffer>): void;

  /**
   * The **`error()`** method of the ReadableByteStreamController interface causes any future interactions with the associated stream to error with the specified reason.
   */
  error(e?: any): void;

  /**
   * Prototype shared by instances of `ReadableByteStreamController`. Use it to inspect the instance API.
   */
  static prototype: ReadableByteStreamController;

  /**
   * Construct an instance with `new ReadableByteStreamController()`.
   *
   * The **`ReadableByteStreamController`** interface of the Streams API represents a controller for a readable byte stream. It allows control of the state and internal queue of a ReadableStream with an underlying byte source, and enables efficient zero-copy transfer of data from the underlying source to a consumer when the stream's internal queue is empty.
   */
  constructor();
}
