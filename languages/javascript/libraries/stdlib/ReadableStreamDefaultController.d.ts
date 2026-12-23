/**
 * The **`ReadableStreamDefaultController`** interface of the Streams API represents a controller allowing control of a ReadableStream's state and internal queue. Default controllers are for streams that are not byte streams.
 */
declare class ReadableStreamDefaultController {

  /**
   * The **`desiredSize`** read-only property of the ReadableStreamDefaultController interface returns the desired size required to fill the stream's internal queue.
   */
  desiredSize: number | null;

  /**
   * The **`close()`** method of the ReadableStreamDefaultController interface closes the associated stream.
   */
  close(): void;

  /**
   * The **`enqueue()`** method of the ReadableStreamDefaultController interface enqueues a given chunk in the associated stream.
   */
  enqueue(chunk: R): void;

  /**
   * The **`error()`** method of the ReadableStreamDefaultController interface causes any future interactions with the associated stream to error.
   */
  error(e?: any): void;

  /**
   * Prototype shared by instances of `ReadableStreamDefaultController`. Use it to inspect the instance API.
   */
  static prototype: ReadableStreamDefaultController;

  /**
   * Construct an instance with `new ReadableStreamDefaultController()`.
   *
   * The **`ReadableStreamDefaultController`** interface of the Streams API represents a controller allowing control of a ReadableStream's state and internal queue. Default controllers are for streams that are not byte streams.
   */
  constructor();
}
