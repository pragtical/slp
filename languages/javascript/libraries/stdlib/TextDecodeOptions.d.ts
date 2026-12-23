/**
 * Options for text decode. Pass to `TextDecoder.decode()`. Supported fields include `stream`.
 */
declare class TextDecodeOptions {

  /**
   * A boolean flag indicating whether additional data will follow in subsequent calls to `decode()`.
   */
  stream: boolean;
}
