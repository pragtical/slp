/**
 * Underlying byte source interface. Members include `autoAllocateChunkSize`, `cancel`, `pull` and `start`.
 */
declare class UnderlyingByteSource {

  /**
   * For byte streams, the developer can set the `autoAllocateChunkSize` with a positive integer value to turn on the stream's auto-allocation feature.
   */
  autoAllocateChunkSize: number;

  /**
   * Optional cancel for `UnderlyingByteSource`. Supply the field as `cancel: UnderlyingSourceCancelCallback`.
   */
  cancel: UnderlyingSourceCancelCallback;

  /**
   * Optional pull for `UnderlyingByteSource`. Supply the field as `pull: (controller: ReadableByteStreamController) => void | PromiseLike<void>`.
   */
  pull: (controller: ReadableByteStreamController) => void | PromiseLike<void>;

  /**
   * Optional start for `UnderlyingByteSource`. Supply the field as `start: (controller: ReadableByteStreamController) => any`.
   */
  start: (controller: ReadableByteStreamController) => any;

  /**
   * Required type for `UnderlyingByteSource`. Supply the field as `type: "bytes"`.
   */
  type: "bytes";
}
