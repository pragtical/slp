/**
 * GPU buffer binding interface. Members include `buffer`, `offset` and `size`.
 */
declare class GPUBufferBinding {

  /**
   * Required buffer for `GPUBufferBinding`. Supply the field as `buffer: GPUBuffer`.
   */
  buffer: GPUBuffer;

  /**
   * A number representing the offset, in bytes, from the start of the buffer to the start of the range to be mapped. If `offset` is omitted, it defaults to 0.
   */
  offset: GPUSize64;

  /**
   * Optional size for `GPUBufferBinding`. Supply the field as `size: GPUSize64`.
   */
  size: GPUSize64;
}
