/**
 * Readable stream generic reader interface. Members include `closed` and `cancel`.
 */
declare class ReadableStreamGenericReader {

  /**
   * The `closed` read-only property of the `ReadableStreamBYOBReader` interface returns a `Promise` that fulfills when the stream closes, or rejects if the stream throws an error or the reader's lock is released.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ReadableStreamBYOBReader/closed)
   */
  closed: Promise<void>;

  /**
   * The `cancel()` method of the `ReadableStreamBYOBReader` interface returns a `Promise` that resolves when the stream is canceled. Calling this method signals a loss of interest in the stream by a consumer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/ReadableStreamBYOBReader/cancel)
   */
  cancel(reason?: any): Promise<void>;
}
