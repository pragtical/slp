/**
 * The **`ReadableStreamDefaultReader`** interface of the Streams API represents a default reader that can be used to read stream data supplied from a network (such as a fetch request).
 */
declare class ReadableStreamDefaultReader extends ReadableStreamGenericReader {

  /**
   * The **`read()`** method of the ReadableStreamDefaultReader interface returns a Promise providing access to the next chunk in the stream's internal queue.
   */
  read(): Promise<ReadableStreamReadResult<R>>;

  /**
   * The **`releaseLock()`** method of the ReadableStreamDefaultReader interface releases the reader's lock on the stream.
   */
  releaseLock(): void;

  /**
   * Prototype shared by instances of `ReadableStreamDefaultReader`. Use it to inspect the instance API.
   */
  static prototype: ReadableStreamDefaultReader;

  /**
   * Construct an instance with `new ReadableStreamDefaultReader(stream)`.
   *
   * The **`ReadableStreamDefaultReader`** interface of the Streams API represents a default reader that can be used to read stream data supplied from a network (such as a fetch request).
   */
  constructor(stream: ReadableStream<R>);
}
