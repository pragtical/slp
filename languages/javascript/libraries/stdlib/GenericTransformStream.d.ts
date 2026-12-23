/**
 * Generic transform stream interface. Members include `readable` and `writable`.
 */
declare class GenericTransformStream {

  /**
   * The `readable` read-only property of the `CompressionStream` interface returns a `ReadableStream` that emits compressed data as `Uint8Array` chunks.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CompressionStream/readable)
   */
  readable: ReadableStream;

  /**
   * The `writable` read-only property of the `CompressionStream` interface returns a `WritableStream` that accepts uncompressed data to be compressed, in the form of `ArrayBuffer`, `TypedArray`, or `DataView` chunks.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CompressionStream/writable)
   */
  writable: WritableStream;
}
