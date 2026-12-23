/**
 * The **`TextEncoderStream`** interface of the Encoding API converts a stream of strings into bytes in the UTF-8 encoding. It is the streaming equivalent of TextEncoder. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
 */
declare class TextEncoderStream extends GenericTransformStream,TextEncoderCommon {

  /**
   * The **`readable`** read-only property of the TextEncoderStream interface returns a ReadableStream that emits encoded binary data as Uint8Array chunks.
   */
  readable: ReadableStream<Uint8Array<ArrayBuffer>>;

  /**
   * The **`writable`** read-only property of the TextEncoderStream interface returns a WritableStream that accepts strings to be encoded into binary data.
   */
  writable: WritableStream<string>;

  /**
   * Prototype shared by instances of `TextEncoderStream`. Use it to inspect the instance API.
   */
  static prototype: TextEncoderStream;

  /**
   * Construct an instance with `new TextEncoderStream()`.
   *
   * The **`TextEncoderStream`** interface of the Encoding API converts a stream of strings into bytes in the UTF-8 encoding. It is the streaming equivalent of TextEncoder. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
   */
  constructor();
}
