/**
 * GPU pipeline base interface. Members include `getBindGroupLayout`.
 */
declare class GPUPipelineBase {

  /**
   * The `getBindGroupLayout()` method of the `GPUComputePipeline` interface returns the pipeline's `GPUBindGroupLayout` object with the given index (i.e., included in the originating `GPUDevice.createComputePipeline()` or `GPUDevice.createComputePipelineAsync()` call's pipeline layout).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUComputePipeline/getBindGroupLayout)
   */
  getBindGroupLayout(index: number): GPUBindGroupLayout;
}
