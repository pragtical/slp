/**
 * Options for readable stream get reader. Pass to `ReadableStream.getReader()`. Supported fields include `mode`.
 */
declare class ReadableStreamGetReaderOptions {

  /**
   * Creates a ReadableStreamBYOBReader and locks the stream to the new reader.
   */
  mode: ReadableStreamReaderMode;
}
