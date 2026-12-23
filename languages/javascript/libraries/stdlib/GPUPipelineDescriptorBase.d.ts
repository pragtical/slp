/**
 * Extends `GPUObjectDescriptorBase` with GPU pipeline descriptor base behavior. Members include `layout`.
 */
declare class GPUPipelineDescriptorBase extends GPUObjectDescriptorBase {

  /**
   * Required layout for `GPUPipelineDescriptorBase`. Supply the field as `layout: GPUPipelineLayout | GPUAutoLayoutMode`.
   */
  layout: GPUPipelineLayout | GPUAutoLayoutMode;
}
