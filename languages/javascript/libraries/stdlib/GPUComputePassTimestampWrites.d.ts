/**
 * GPU compute pass timestamp writes interface. Members include `beginningOfPassWriteIndex`, `endOfPassWriteIndex` and `querySet`.
 */
declare class GPUComputePassTimestampWrites {

  /**
   * A number specifying the query index in `querySet` where the timestamp at the beginning of the render pass will be written. This is optional - if not defined, no timestamp will be written for the beginning of the pass.
   */
  beginningOfPassWriteIndex: GPUSize32;

  /**
   * A number specifying the query index in `querySet` where the timestamp at the end of the render pass will be written. This is optional - if not defined, no timestamp will be written for the end of the pass.
   */
  endOfPassWriteIndex: GPUSize32;

  /**
   * A `GPUQuerySet` object representing the query set that will store the timestamp values.
   */
  querySet: GPUQuerySet;
}
