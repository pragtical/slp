/**
 * The **`TextEncoder`** interface enables you to encode a JavaScript string using UTF-8.
 */
declare class TextEncoder extends TextEncoderCommon {

  /**
   * The **`TextEncoder.encode()`** method takes a string as input, and returns a Uint8Array containing the string encoded using UTF-8.
   */
  encode(input?: string): Uint8Array<ArrayBuffer>;

  /**
   * The **`TextEncoder.encodeInto()`** method takes a string to encode and a destination Uint8Array to put resulting UTF-8 encoded text into, and returns an object indicating the progress of the encoding. This is potentially more performant than the encode() method — especially when the target buffer is a view into a Wasm heap.
   */
  encodeInto(source: string, destination: Uint8Array<ArrayBufferLike>): TextEncoderEncodeIntoResult;

  /**
   * Prototype shared by instances of `TextEncoder`. Use it to inspect the instance API.
   */
  static prototype: TextEncoder;

  /**
   * Construct an instance with `new TextEncoder()`.
   *
   * The **`TextEncoder`** interface enables you to encode a JavaScript string using UTF-8.
   */
  constructor();
}
