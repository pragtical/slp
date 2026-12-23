/**
 * Options for readable stream byob reader read. Pass to `ReadableStreamBYOBReader.read()`. Supported fields include `min`.
 */
declare class ReadableStreamBYOBReaderReadOptions {

  /**
   * The minimum number of elements to read before the promise will fulfill while the stream is active.
   */
  min: number;
}
