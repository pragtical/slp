/**
 * The **`ReadableStream`** interface of the Streams API represents a readable stream of byte data. The Fetch API offers a concrete instance of a ReadableStream through the body property of a Response object.
 */
declare class ReadableStream {

  /**
   * The **`locked`** read-only property of the ReadableStream interface returns whether or not the readable stream is locked to a reader.
   */
  locked: boolean;

  /**
   * The **`cancel()`** method of the ReadableStream interface returns a Promise that resolves when the stream is canceled.
   */
  cancel(reason?: any): Promise<void>;

  /**
   * The **`getReader()`** method of the ReadableStream interface creates a reader and locks the stream to it. While the stream is locked, no other reader can be acquired until this one is released.
   */
  getReader(options: { mode: "byob" }): ReadableStreamBYOBReader;

  /**
   * The `getReader()` method of the `ReadableStream` interface creates a reader and locks the stream to it. While the stream is locked, no other reader can be acquired until this one is released.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/ReadableStream/getReader)
   */
  getReader(): ReadableStreamDefaultReader<R>;

  /**
   * The `getReader()` method of the `ReadableStream` interface creates a reader and locks the stream to it. While the stream is locked, no other reader can be acquired until this one is released.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/ReadableStream/getReader)
   */
  getReader(options?: ReadableStreamGetReaderOptions): ReadableStreamReader<R>;

  /**
   * The **`pipeThrough()`** method of the ReadableStream interface provides a chainable way of piping the current stream through a transform stream or any other writable/readable pair.
   */
  pipeThrough(transform: ReadableWritablePair<T, R>, options?: StreamPipeOptions): ReadableStream<T>;

  /**
   * The **`pipeTo()`** method of the ReadableStream interface pipes the current ReadableStream to a given WritableStream and returns a Promise that fulfills when the piping process completes successfully, or rejects if any errors were encountered.
   */
  pipeTo(destination: WritableStream<R>, options?: StreamPipeOptions): Promise<void>;

  /**
   * The **`tee()`** method of the ReadableStream interface tees the current readable stream, returning a two-element array containing the two resulting branches as new ReadableStream instances.
   */
  tee(): [ReadableStream<R>, ReadableStream<R>];

  /**
   * Values on `ReadableStream`. Returns `ReadableStreamAsyncIterator<R>`.
   */
  values(options?: ReadableStreamIteratorOptions): ReadableStreamAsyncIterator<R>;

  /**
   * Prototype shared by instances of `ReadableStream`. Use it to inspect the instance API.
   */
  static prototype: ReadableStream;

  /**
   * Construct an instance with `new ReadableStream(underlyingSource, strategy)`.
   *
   * The **`ReadableStream`** interface of the Streams API represents a readable stream of byte data. The Fetch API offers a concrete instance of a ReadableStream through the body property of a Response object.
   */
  constructor(underlyingSource: UnderlyingByteSource, strategy?: { highWaterMark?: number });

  /**
   * Construct an instance with `new ReadableStream(underlyingSource, strategy)`.
   *
   * The **`ReadableStream`** interface of the Streams API represents a readable stream of byte data. The Fetch API offers a concrete instance of a ReadableStream through the body property of a Response object.
   */
  constructor(underlyingSource: UnderlyingDefaultSource<R>, strategy?: QueuingStrategy<R>);

  /**
   * Construct an instance with `new ReadableStream(underlyingSource, strategy)`.
   *
   * The **`ReadableStream`** interface of the Streams API represents a readable stream of byte data. The Fetch API offers a concrete instance of a ReadableStream through the body property of a Response object.
   */
  constructor(underlyingSource?: UnderlyingSource<R>, strategy?: QueuingStrategy<R>);
}
