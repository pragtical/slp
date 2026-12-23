/**
 * The **`DecompressionStream`** interface of the Compression Streams API decompresses a stream of data. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
 */
declare class DecompressionStream extends GenericTransformStream {

  /**
   * The **`readable`** read-only property of the DecompressionStream interface returns a ReadableStream that emits decompressed data as Uint8Array chunks.
   */
  readable: ReadableStream<Uint8Array<ArrayBuffer>>;

  /**
   * The **`writable`** read-only property of the DecompressionStream interface returns a WritableStream that accepts compressed data to be decompressed, in the form of ArrayBuffer, TypedArray, or DataView chunks.
   */
  writable: WritableStream<BufferSource>;

  /**
   * Prototype shared by instances of `DecompressionStream`. Use it to inspect the instance API.
   */
  static prototype: DecompressionStream;

  /**
   * Construct an instance with `new DecompressionStream(format)`.
   *
   * The **`DecompressionStream`** interface of the Compression Streams API decompresses a stream of data. It implements the same shape as a TransformStream, allowing it to be used in ReadableStream.pipeThrough() and similar methods.
   */
  constructor(format: CompressionFormat);
}
