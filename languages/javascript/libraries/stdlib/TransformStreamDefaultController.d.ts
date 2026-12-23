/**
 * The **`TransformStreamDefaultController`** interface of the Streams API provides methods to manipulate the associated ReadableStream and WritableStream.
 */
declare class TransformStreamDefaultController {

  /**
   * The **`desiredSize`** read-only property of the TransformStreamDefaultController interface returns the desired size to fill the queue of the associated ReadableStream.
   */
  desiredSize: number | null;

  /**
   * The **`enqueue()`** method of the TransformStreamDefaultController interface enqueues the given chunk in the readable side of the stream.
   */
  enqueue(chunk?: O): void;

  /**
   * The **`error()`** method of the TransformStreamDefaultController interface errors both sides of the stream. Any further interactions with it will fail with the given error message, and any chunks in the queue will be discarded.
   */
  error(reason?: any): void;

  /**
   * The **`terminate()`** method of the TransformStreamDefaultController interface closes the readable side and errors the writable side of the stream.
   */
  terminate(): void;

  /**
   * Prototype shared by instances of `TransformStreamDefaultController`. Use it to inspect the instance API.
   */
  static prototype: TransformStreamDefaultController;

  /**
   * Construct an instance with `new TransformStreamDefaultController()`.
   *
   * The **`TransformStreamDefaultController`** interface of the Streams API provides methods to manipulate the associated ReadableStream and WritableStream.
   */
  constructor();
}
