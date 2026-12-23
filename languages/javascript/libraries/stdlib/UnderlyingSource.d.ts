/**
 * Underlying source interface. Members include `autoAllocateChunkSize`, `cancel`, `pull` and `start`.
 */
declare class UnderlyingSource {

  /**
   * For byte streams, the developer can set the `autoAllocateChunkSize` with a positive integer value to turn on the stream's auto-allocation feature.
   */
  autoAllocateChunkSize: number;

  /**
   * Optional cancel for `UnderlyingSource`. Supply the field as `cancel: UnderlyingSourceCancelCallback`.
   */
  cancel: UnderlyingSourceCancelCallback;

  /**
   * Optional pull for `UnderlyingSource`. Supply the field as `pull: UnderlyingSourcePullCallback<R>`.
   */
  pull: UnderlyingSourcePullCallback<R>;

  /**
   * Optional start for `UnderlyingSource`. Supply the field as `start: UnderlyingSourceStartCallback<R>`.
   */
  start: UnderlyingSourceStartCallback<R>;

  /**
   * Optional type for `UnderlyingSource`. Supply the field as `type: ReadableStreamType`.
   */
  type: ReadableStreamType;
}
