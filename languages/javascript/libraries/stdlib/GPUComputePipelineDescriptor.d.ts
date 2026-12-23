/**
 * Options for GPU compute pipeline. Pass to `GPUDevice.createComputePipeline()` and `GPUDevice.createComputePipelineAsync()`. Include `compute`.
 */
declare class GPUComputePipelineDescriptor extends GPUPipelineDescriptorBase {

  /**
   * Required compute for `GPUComputePipelineDescriptor`. Pass to `GPUDevice.createComputePipeline()` and `GPUDevice.createComputePipelineAsync()`.
   */
  compute: GPUProgrammableStage;
}
