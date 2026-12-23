/**
 * The **`TextDecoder`** interface represents a decoder for a specific text encoding, such as UTF-8, ISO-8859-2, or GBK. A decoder takes an array of bytes as input and returns a JavaScript string.
 */
declare class TextDecoder extends TextDecoderCommon {

  /**
   * The **`TextDecoder.decode()`** method returns a string containing text decoded from the buffer passed as a parameter.
   */
  decode(input?: AllowSharedBufferSource, options?: TextDecodeOptions): string;

  /**
   * Prototype shared by instances of `TextDecoder`. Use it to inspect the instance API.
   */
  static prototype: TextDecoder;

  /**
   * Construct an instance with `new TextDecoder(label, options)`.
   *
   * The **`TextDecoder`** interface represents a decoder for a specific text encoding, such as UTF-8, ISO-8859-2, or GBK. A decoder takes an array of bytes as input and returns a JavaScript string.
   */
  constructor(label?: string, options?: TextDecoderOptions);
}
