/**
 * GPU blend component interface. Members include `dstFactor`, `operation` and `srcFactor`.
 */
declare class GPUBlendComponent {

  /**
   * Optional destination factor for `GPUBlendComponent`. Supply the field as `dstFactor: GPUBlendFactor`.
   */
  dstFactor: GPUBlendFactor;

  /**
   * Optional operation for `GPUBlendComponent`. Supply the field as `operation: GPUBlendOperation`.
   */
  operation: GPUBlendOperation;

  /**
   * Optional source factor for `GPUBlendComponent`. Supply the field as `srcFactor: GPUBlendFactor`.
   */
  srcFactor: GPUBlendFactor;
}
