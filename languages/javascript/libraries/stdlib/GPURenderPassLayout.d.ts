/**
 * Extends `GPUObjectDescriptorBase` with GPU render pass layout behavior. Members include `colorFormats`, `depthStencilFormat` and `sampleCount`.
 */
declare class GPURenderPassLayout extends GPUObjectDescriptorBase {

  /**
   * An array of enumerated values specifying the expected color formats for render targets. For possible values, see the `GPUTextureFormat` definition in the spec.
   */
  colorFormats: (GPUTextureFormat | null)[];

  /**
   * An enumerated value that specifies the expected depth-or-stencil format for render targets. For possible values, see the Depth-stencil formats section of the spec.
   */
  depthStencilFormat: GPUTextureFormat;

  /**
   * A number specifying the texture's sample count. To be valid, the value must be 1 or 4. If omitted, this defaults to 1. A value higher than 1 indicates a multi-sampled texture.
   */
  sampleCount: GPUSize32;
}
