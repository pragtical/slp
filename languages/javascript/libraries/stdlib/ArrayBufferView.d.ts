/**
 * Array buffer view interface. Pass to `ReadableByteStreamController.enqueue()` and `WebGL2RenderingContextBase.compressedTexImage3D()`.
 */
declare class ArrayBufferView {

  /**
   * The ArrayBuffer instance referenced by the array.
   */
  buffer: TArrayBuffer;

  /**
   * The length in bytes of the array.
   */
  byteLength: number;

  /**
   * The offset in bytes of the array.
   */
  byteOffset: number;
}
