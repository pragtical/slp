/**
 * Options for text decoder. Supported fields include `fatal` and `ignoreBOM`.
 */
declare class TextDecoderOptions {

  /**
   * A boolean value indicating if the `TextDecoder.decode()` method must throw a `TypeError` when decoding invalid data.
   */
  fatal: boolean;

  /**
   * A boolean value indicating whether the byte order mark will be included in the output or skipped over.
   */
  ignoreBOM: boolean;
}
