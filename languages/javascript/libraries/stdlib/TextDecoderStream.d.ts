/**
 * The **`TextDecoderStream`** interface of the Encoding API converts a stream of text in a binary encoding, such as UTF-8 etc., to a stream of strings. It is the streaming equivalent of TextDecoder. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
 */
declare class TextDecoderStream extends GenericTransformStream,TextDecoderCommon {

  /**
   * The **`readable`** read-only property of the TextDecoderStream interface returns a ReadableStream that emits decoded strings.
   */
  readable: ReadableStream<string>;

  /**
   * The **`writable`** read-only property of the TextDecoderStream interface returns a WritableStream that accepts binary data, in the form of ArrayBuffer, TypedArray, or DataView chunks (SharedArrayBuffer and its views are also allowed), to be decoded into strings.
   */
  writable: WritableStream<BufferSource>;

  /**
   * Prototype shared by instances of `TextDecoderStream`. Use it to inspect the instance API.
   */
  static prototype: TextDecoderStream;

  /**
   * Construct an instance with `new TextDecoderStream(label, options)`.
   *
   * The **`TextDecoderStream`** interface of the Encoding API converts a stream of text in a binary encoding, such as UTF-8 etc., to a stream of strings. It is the streaming equivalent of TextDecoder. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
   */
  constructor(label?: string, options?: TextDecoderOptions);
}
