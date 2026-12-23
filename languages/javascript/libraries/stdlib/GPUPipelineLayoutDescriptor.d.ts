/**
 * Options for GPU pipeline layout. Pass to `GPUDevice.createPipelineLayout()`. Include `bindGroupLayouts`.
 */
declare class GPUPipelineLayoutDescriptor extends GPUObjectDescriptorBase {

  /**
   * Required bind group layouts for `GPUPipelineLayoutDescriptor`. Pass to `GPUDevice.createPipelineLayout()`.
   */
  bindGroupLayouts: (GPUBindGroupLayout | null)[];
}
