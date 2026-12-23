/**
 * The **`GPUPipelineLayout`** interface of the WebGPU API defines the GPUBindGroupLayouts used by a pipeline. GPUBindGroups used with the pipeline during command encoding must have compatible GPUBindGroupLayouts. Available only in secure contexts.
 */
declare class GPUPipelineLayout extends GPUObjectBase {

  /**
   * Prototype shared by instances of `GPUPipelineLayout`. Use it to inspect the instance API.
   */
  static prototype: GPUPipelineLayout;

  /**
   * Construct an instance with `new GPUPipelineLayout()`.
   *
   * The **`GPUPipelineLayout`** interface of the WebGPU API defines the GPUBindGroupLayouts used by a pipeline. GPUBindGroups used with the pipeline during command encoding must have compatible GPUBindGroupLayouts. Available only in secure contexts.
   */
  constructor();
}
