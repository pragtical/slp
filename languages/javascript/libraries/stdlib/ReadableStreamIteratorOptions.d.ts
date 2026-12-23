/**
 * Options for readable stream iterator. Pass to `ReadableStream.values()`. Supported fields include `preventCancel`.
 */
declare class ReadableStreamIteratorOptions {

  /**
   * Asynchronously iterates over the chunks in the stream's internal queue.
   */
  preventCancel: boolean;
}
