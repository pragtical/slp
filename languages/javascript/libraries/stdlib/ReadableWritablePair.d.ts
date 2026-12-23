/**
 * Readable writable pair interface. Pass to `ReadableStream.pipeThrough()`.
 */
declare class ReadableWritablePair {

  /**
   * Required readable for `ReadableWritablePair`. Pass to `ReadableStream.pipeThrough()`.
   */
  readable: ReadableStream<R>;

  /**
   * Provides a convenient, chainable way of piping this readable stream through a transform stream (or any other { writable, readable } pair). It simply pipes the stream into the writable side of the supplied pair, and returns the readable side for further use.
   */
  writable: WritableStream<W>;
}
