/**
 * The **`CompressionStream`** interface of the Compression Streams API compresses a stream of data. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
 */
declare class CompressionStream extends GenericTransformStream {

  /**
   * The **`readable`** read-only property of the CompressionStream interface returns a ReadableStream that emits compressed data as Uint8Array chunks.
   */
  readable: ReadableStream<Uint8Array<ArrayBuffer>>;

  /**
   * The **`writable`** read-only property of the CompressionStream interface returns a WritableStream that accepts uncompressed data to be compressed, in the form of ArrayBuffer, TypedArray, or DataView chunks.
   */
  writable: WritableStream<BufferSource>;

  /**
   * Prototype shared by instances of `CompressionStream`. Use it to inspect the instance API.
   */
  static prototype: CompressionStream;

  /**
   * Construct an instance with `new CompressionStream(format)`.
   *
   * The **`CompressionStream`** interface of the Compression Streams API compresses a stream of data. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
   */
  constructor(format: CompressionFormat);
}
